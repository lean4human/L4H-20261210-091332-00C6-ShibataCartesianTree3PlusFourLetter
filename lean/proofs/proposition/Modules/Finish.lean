import Bridge
import Split

namespace Transfer
open ShibataQuaternaryCartesian

def convert : Shape → TreeCode.Shape
  | .empty => .empty
  | .node a b => .node (convert a) (convert b)

theorem realizes (x : TreeCode.Word) (i n fuel : Nat) (fit : n ≤ fuel) :
    let t := convert (shapeWithFuel fuel (letters x i n))
    t.size = n ∧ TreeCode.Realizes x i t := by
  induction fuel generalizing i n with
  | zero =>
    obtain rfl : n = 0 := by omega
    exact ⟨rfl, trivial⟩
  | succ fuel ih =>
    cases n with
    | zero =>
      simp [letters, factor, shapeWithFuel, convert, TreeCode.Shape.size, TreeCode.Realizes]
    | succ n =>
      let r := (locate x i n).2
      have spec : TreeCode.LeftmostMin x i (n+1) r := (least x i n).2
      have small := spec.1
      have takeEq : (letters x i (n+1)).take r = letters x i r :=
        takePart (fun j => (x j).castSucc) i (n+1) r (by omega)
      have dropEq : (letters x i (n+1)).drop (r+1) =
          letters x (i+r+1) (n-r) := by
        rw [Nat.add_assoc]
        have eq := suffix (fun j => (x j).castSucc) i (n+1) (r+1)
        rw [show n+1-(r+1) = n-r by omega] at eq
        exact eq
      have root : shapeWithFuel (fuel+1) (letters x i (n+1)) =
          Shape.node (shapeWithFuel fuel (letters x i r))
            (shapeWithFuel fuel (letters x (i+r+1) (n-r))) := by
        rw [← takeEq, ← dropEq, first, shapeWithFuel]
        rfl
      obtain ⟨ls, hl⟩ := ih i r (by omega)
      obtain ⟨rs, hr⟩ := ih (i+r+1) (n-r) (by omega)
      simp only [root, convert, TreeCode.Shape.size, TreeCode.Realizes, ls, rs,
        show r + 1 + (n-r) = n+1 by omega]
      exact ⟨trivial, spec, hl, hr⟩

theorem fromFactor (x : TreeCode.Word) (i n : Nat) :
    let t := convert (shape (letters x i n))
    t.size = n ∧ TreeCode.Realizes x i t := by
  rw [compatible, show (letters x i n).length = n by simp [letters, factor]]
  exact realizes x i n n le_rfl

theorem result : wishpool_target_prop := by
  let x := TreeCode.encode TreeCode.ternarySource
  refine ⟨fun j => (x j).castSucc, ?_⟩
  intro i h large eq
  change shape (letters x i h) = shape (letters x (i+h) h) at eq
  obtain ⟨sz, ha⟩ := fromFactor x i h
  have hb := (fromFactor x (i+h) h).2
  rw [← eq] at hb
  have matched := TreeCode.records_of_shape x _ i (i+h) ha hb
  rw [sz] at matched
  exact TreeCode.avoids_matching_records TreeCode.ternary_source_squarefree i h large matched
end Transfer
