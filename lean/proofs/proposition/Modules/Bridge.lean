import Target
import TreeCode
namespace Transfer
open ShibataQuaternaryCartesian
/-- The minimum letter and its leftmost index in a nonempty list. -/
def leftmostMinimum :
    Fin 4 → List (Fin 4) → Fin 4 × Nat
  | headLetter, [] => (headLetter, 0)
  | headLetter, nextLetter :: rest =>
      let (letter, index) := leftmostMinimum nextLetter rest
      if headLetter ≤ letter then (headLetter, 0) else (letter, index + 1)

/-- The initial fuel is the factor length and decreases at each split. -/
def shapeWithFuel :
    Nat → List (Fin 4) → ShibataQuaternaryCartesian.Shape
  | 0, _ => ShibataQuaternaryCartesian.Shape.empty
  | Nat.succ _, [] => ShibataQuaternaryCartesian.Shape.empty
  | Nat.succ fuel, headLetter :: rest =>
      let letters := headLetter :: rest
      let root := (leftmostMinimum headLetter rest).2
      ShibataQuaternaryCartesian.Shape.node
        (shapeWithFuel fuel (letters.take root))
        (shapeWithFuel fuel (letters.drop (root + 1)))


theorem compatible (l : List (Fin 4)) : shape l = shapeWithFuel l.length l := by
  unfold shape
  rfl'

def letters (x : TreeCode.Word) (i n : Nat) := factor (fun j => (x j).castSucc) i n

theorem first (x : TreeCode.Word) (i n : Nat) :
    letters x i (n+1) = (x i).castSucc :: letters x (i+1) n := by
  simp only [letters, factor, List.ofFn_succ, Fin.val_zero, Nat.add_zero, Fin.val_succ]
  congr 1
  apply congrArg List.ofFn
  funext k
  rw [show i + (k.val + 1) = i + 1 + k.val by omega]

def locate (x : TreeCode.Word) (i n : Nat) :=
  leftmostMinimum (x i).castSucc (letters x (i+1) n)

theorem step (x : TreeCode.Word) (i n : Nat) :
    locate x i (n+1) =
      if (x i).castSucc ≤ (locate x (i+1) n).1 then ((x i).castSucc,0)
      else ((locate x (i+1) n).1, (locate x (i+1) n).2 + 1) := by
  unfold locate
  rw [first, leftmostMinimum]

theorem least (x : TreeCode.Word) (i n : Nat) :
    (locate x i n).1.val = (x (i + (locate x i n).2)).val ∧
    TreeCode.LeftmostMin x i (n+1) (locate x i n).2 := by
  induction n generalizing i with
  | zero =>
    have e : locate x i 0 = ((x i).castSucc, 0) := by
      simp [locate, letters, factor, leftmostMinimum]
    simp [e, TreeCode.LeftmostMin]
  | succ n ih =>
    obtain ⟨value, bound, h⟩ := ih (i+1)
    rw [step]
    split
    · next le =>
        simp only [Fin.le_def, Fin.val_castSucc] at le
        refine ⟨rfl, Nat.zero_lt_succ _, ?_⟩
        intro k hk
        cases k with
        | zero => simp
        | succ k =>
          have b := (h k (by omega)).1
          rw [show i + k.succ = i + 1 + k by omega]
          simp only [Nat.add_zero]
          omega
    · next gt =>
        simp only [Fin.le_def, Fin.val_castSucc] at gt
        simp only [TreeCode.LeftmostMin]
        rw [show i + ((locate x (i+1) n).2 + 1) = i+1+(locate x (i+1) n).2 by omega]
        refine ⟨value, by omega, ?_⟩
        intro k hk
        cases k with
        | zero => simp only [Nat.add_zero] at *; omega
        | succ k =>
          rw [show i + k.succ = i+1+k by omega]
          exact ⟨(h k (by omega)).1, fun lt => (h k (by omega)).2 (by omega)⟩
end Transfer
