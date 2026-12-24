import Mathlib.Data.List.OfFn
namespace Transfer
def portion (w : Nat → Fin 4) (i n : Nat) :=
  List.ofFn (fun k : Fin n => w (i + k.val))
theorem takePart (w : Nat → Fin 4) (i n r : Nat) (h : r ≤ n) :
    (portion w i n).take r = portion w i r := by
  apply List.ext_getElem
  · simp [portion, Nat.min_eq_left h]
  · intro k a b
    simp [portion]

theorem suffix (w : Nat → Fin 4) (i n r : Nat) :
    (portion w i n).drop r = portion w (i+r) (n-r) := by
  apply List.ext_getElem
  · simp [portion]
  · intro k a b
    simp [portion, Nat.add_assoc]
end Transfer
