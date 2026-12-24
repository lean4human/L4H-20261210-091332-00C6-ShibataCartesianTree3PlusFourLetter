/- Adapted from the Omega Institute's TrureTuring, Apache-2.0.
https://github.com/the-omega-institute/trureturing/tree/613e258f8109ffb0bc0fd08e9a920a1cb4090cbe/D5/S1/Words
Cartesian/TernarySquareFreeCode.lean and Complexity/ThueMorseReducedAbelianOdd.lean.
Changes: local namespace, extracted record criterion and source, kernel checks.
                                 Apache License
                           Version 2.0, January 2004
                        http://www.apache.org/licenses/

   TERMS AND CONDITIONS FOR USE, REPRODUCTION, AND DISTRIBUTION

   1. Definitions.

      "License" shall mean the terms and conditions for use, reproduction,
      and distribution as defined by Sections 1 through 9 of this document.

      "Licensor" shall mean the copyright owner or entity authorized by
      the copyright owner that is granting the License.

      "Legal Entity" shall mean the union of the acting entity and all
      other entities that control, are controlled by, or are under common
      control with that entity. For the purposes of this definition,
      "control" means (i) the power, direct or indirect, to cause the
      direction or management of such entity, whether by contract or
      otherwise, or (ii) ownership of fifty percent (50%) or more of the
      outstanding shares, or (iii) beneficial ownership of such entity.

      "You" (or "Your") shall mean an individual or Legal Entity
      exercising permissions granted by this License.

      "Source" form shall mean the preferred form for making modifications,
      including but not limited to software source code, documentation
      source, and configuration files.

      "Object" form shall mean any form resulting from mechanical
      transformation or translation of a Source form, including but
      not limited to compiled object code, generated documentation,
      and conversions to other media types.

      "Work" shall mean the work of authorship, whether in Source or
      Object form, made available under the License, as indicated by a
      copyright notice that is included in or attached to the work
      (an example is provided in the Appendix below).

      "Derivative Works" shall mean any work, whether in Source or Object
      form, that is based on (or derived from) the Work and for which the
      editorial revisions, annotations, elaborations, or other modifications
      represent, as a whole, an original work of authorship. For the purposes
      of this License, Derivative Works shall not include works that remain
      separable from, or merely link (or bind by name) to the interfaces of,
      the Work and Derivative Works thereof.

      "Contribution" shall mean any work of authorship, including
      the original version of the Work and any modifications or additions
      to that Work or Derivative Works thereof, that is intentionally
      submitted to Licensor for inclusion in the Work by the copyright owner
      or by an individual or Legal Entity authorized to submit on behalf of
      the copyright owner. For the purposes of this definition, "submitted"
      means any form of electronic, verbal, or written communication sent
      to the Licensor or its representatives, including but not limited to
      communication on electronic mailing lists, source code control systems,
      and issue tracking systems that are managed by, or on behalf of, the
      Licensor for the purpose of discussing and improving the Work, but
      excluding communication that is conspicuously marked or otherwise
      designated in writing by the copyright owner as "Not a Contribution."

      "Contributor" shall mean Licensor and any individual or Legal Entity
      on behalf of whom a Contribution has been received by Licensor and
      subsequently incorporated within the Work.

   2. Grant of Copyright License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      copyright license to reproduce, prepare Derivative Works of,
      publicly display, publicly perform, sublicense, and distribute the
      Work and such Derivative Works in Source or Object form.

   3. Grant of Patent License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      (except as stated in this section) patent license to make, have made,
      use, offer to sell, sell, import, and otherwise transfer the Work,
      where such license applies only to those patent claims licensable
      by such Contributor that are necessarily infringed by their
      Contribution(s) alone or by combination of their Contribution(s)
      with the Work to which such Contribution(s) was submitted. If You
      institute patent litigation against any entity (including a
      cross-claim or counterclaim in a lawsuit) alleging that the Work
      or a Contribution incorporated within the Work constitutes direct
      or contributory patent infringement, then any patent licenses
      granted to You under this License for that Work shall terminate
      as of the date such litigation is filed.

   4. Redistribution. You may reproduce and distribute copies of the
      Work or Derivative Works thereof in any medium, with or without
      modifications, and in Source or Object form, provided that You
      meet the following conditions:

      (a) You must give any other recipients of the Work or
          Derivative Works a copy of this License; and

      (b) You must cause any modified files to carry prominent notices
          stating that You changed the files; and

      (c) You must retain, in the Source form of any Derivative Works
          that You distribute, all copyright, patent, trademark, and
          attribution notices from the Source form of the Work,
          excluding those notices that do not pertain to any part of
          the Derivative Works; and

      (d) If the Work includes a "NOTICE" text file as part of its
          distribution, then any Derivative Works that You distribute must
          include a readable copy of the attribution notices contained
          within such NOTICE file, excluding those notices that do not
          pertain to any part of the Derivative Works, in at least one
          of the following places: within a NOTICE text file distributed
          as part of the Derivative Works; within the Source form or
          documentation, if provided along with the Derivative Works; or,
          within a display generated by the Derivative Works, if and
          wherever such third-party notices normally appear. The contents
          of the NOTICE file are for informational purposes only and
          do not modify the License. You may add Your own attribution
          notices within Derivative Works that You distribute, alongside
          or as an addendum to the NOTICE text from the Work, provided
          that such additional attribution notices cannot be construed
          as modifying the License.

      You may add Your own copyright statement to Your modifications and
      may provide additional or different license terms and conditions
      for use, reproduction, or distribution of Your modifications, or
      for any such Derivative Works as a whole, provided Your use,
      reproduction, and distribution of the Work otherwise complies with
      the conditions stated in this License.

   5. Submission of Contributions. Unless You explicitly state otherwise,
      any Contribution intentionally submitted for inclusion in the Work
      by You to the Licensor shall be under the terms and conditions of
      this License, without any additional terms or conditions.
      Notwithstanding the above, nothing herein shall supersede or modify
      the terms of any separate license agreement you may have executed
      with Licensor regarding such Contributions.

   6. Trademarks. This License does not grant permission to use the trade
      names, trademarks, service marks, or product names of the Licensor,
      except as required for reasonable and customary use in describing the
      origin of the Work and reproducing the content of the NOTICE file.

   7. Disclaimer of Warranty. Unless required by applicable law or
      agreed to in writing, Licensor provides the Work (and each
      Contributor provides its Contributions) on an "AS IS" BASIS,
      WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
      implied, including, without limitation, any warranties or conditions
      of TITLE, NON-INFRINGEMENT, MERCHANTABILITY, or FITNESS FOR A
      PARTICULAR PURPOSE. You are solely responsible for determining the
      appropriateness of using or redistributing the Work and assume any
      risks associated with Your exercise of permissions under this License.

   8. Limitation of Liability. In no event and under no legal theory,
      whether in tort (including negligence), contract, or otherwise,
      unless required by applicable law (such as deliberate and grossly
      negligent acts) or agreed to in writing, shall any Contributor be
      liable to You for damages, including any direct, indirect, special,
      incidental, or consequential damages of any character arising as a
      result of this License or out of the use or inability to use the
      Work (including but not limited to damages for loss of goodwill,
      work stoppage, computer failure or malfunction, or any and all
      other commercial damages or losses), even if such Contributor
      has been advised of the possibility of such damages.

   9. Accepting Warranty or Additional Liability. While redistributing
      the Work or Derivative Works thereof, You may choose to offer,
      and charge a fee for, acceptance of support, warranty, indemnity,
      or other liability obligations and/or rights consistent with this
      License. However, in accepting such obligations, You may act only
      on Your own behalf and on Your sole responsibility, not on behalf
      of any other Contributor, and only if You agree to indemnify,
      defend, and hold each Contributor harmless for any liability
      incurred by, or claims asserted against, such Contributor by reason
      of your accepting any such warranty or additional liability.

   END OF TERMS AND CONDITIONS

   APPENDIX: How to apply the Apache License to your work.

      To apply the Apache License to your work, attach the following
      boilerplate notice, with the fields enclosed by brackets "[]"
      replaced with your own identifying information. (Don't include
      the brackets!)  The text should be enclosed in the appropriate
      comment syntax for the file format. We also recommend that a
      file or class name and description of purpose be included on the
      same "printed page" as the copyright notice for easier
      identification within third-party archives.

   Copyright 2026 The Omega Institute

   Licensed under the Apache License, Version 2.0 (the "License");
   you may not use this file except in compliance with the License.
   You may obtain a copy of the License at

       http://www.apache.org/licenses/LICENSE-2.0

   Unless required by applicable law or agreed to in writing, software
   distributed under the License is distributed on an "AS IS" BASIS,
   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
   See the License for the specific language governing permissions and
   limitations under the License.

-/
import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.Finset.Prod
import Mathlib.Data.List.Destutter
namespace TreeCode
/-- The zero-indexed Thue-Morse word: parity of the binary digits. -/
def thueMorse : Nat -> Bool :=
  Nat.binaryRec false fun bit _ parity => bit != parity

@[simp] theorem thueMorse_zero : thueMorse 0 = false := rfl

@[simp] theorem thueMorse_two_mul (n : Nat) :
    thueMorse (2 * n) = thueMorse n := by
  rw [show 2 * n = Nat.bit false n by simp [Nat.bit]]
  rw [thueMorse, Nat.binaryRec_eq]
  · change (false != thueMorse n) = thueMorse n
    cases thueMorse n <;> rfl
  · exact Or.inl rfl

@[simp] theorem thueMorse_two_mul_add_one (n : Nat) :
    thueMorse (2 * n + 1) = !thueMorse n := by
  rw [show 2 * n + 1 = Nat.bit true n by simp [Nat.bit]]
  rw [thueMorse, Nat.binaryRec_eq]
  · change (true != thueMorse n) = !thueMorse n
    cases thueMorse n <;> rfl
  · exact Or.inr (fun _ => rfl)
abbrev Letter := Fin 3
abbrev Word := Nat → Letter

/-- Leftmost minimum at offset `r` in the length-`n` window at `i`. -/
def LeftmostMin (x : Word) (i n r : Nat) : Prop :=
  r < n ∧ ∀ k < n, (x (i + r)).val ≤ (x (i + k)).val ∧
    (k < r → (x (i + r)).val < (x (i + k)).val)

inductive Shape where
  | empty
  | node (left right : Shape)
deriving DecidableEq

def Shape.size : Shape → Nat
  | .empty => 0
  | .node left right => left.size + 1 + right.size

/-- An ordered tree shape is realized when its inorder root is the leftmost
minimum and both subtrees realize the corresponding subintervals. -/
def Realizes (x : Word) (i : Nat) : Shape → Prop
  | .empty => True
  | .node left right =>
    LeftmostMin x i (left.size + 1 + right.size) left.size ∧
      Realizes x i left ∧ Realizes x (i + left.size + 1) right

/-- The last position of the closed interval `[u,v]` is its leftmost minimum. -/
def Record (x : Word) (i u v : Nat) : Prop :=
  ∀ k, u ≤ k → k < v → (x (i + v)).val < (x (i + k)).val

def RecordsMatch (x : Word) (i j n : Nat) : Prop :=
  ∀ u v, u ≤ v → v < n → (Record x i u v ↔ Record x j u v)

theorem records_of_shape (x : Word) (t : Shape) (i j : Nat)
    (hi : Realizes x i t) (hj : Realizes x j t) :
    RecordsMatch x i j t.size := by
  induction t generalizing i j with
  | empty => intro u v huv hv; simp [Shape.size] at hv
  | node left right ihLeft ihRight =>
    rcases hi with ⟨rootI, leftI, rightI⟩
    rcases hj with ⟨rootJ, leftJ, rightJ⟩
    intro u v huv hv
    simp only [Shape.size] at hv
    by_cases before : v < left.size
    · exact ihLeft i j leftI leftJ u v huv before
    by_cases after : left.size < u
    · have h := ihRight (i + left.size + 1) (j + left.size + 1) rightI rightJ
        (u - (left.size + 1)) (v - (left.size + 1)) (by omega) (by omega)
      have translate (a : Nat) :
          Record x a u v ↔ Record x (a + left.size + 1)
            (u - (left.size + 1)) (v - (left.size + 1)) := by
        unfold Record
        constructor
        · intro hm k hk hvk
          have h' := hm (k + (left.size + 1)) (by omega) (by omega)
          rwa [show a + v = a + left.size + 1 + (v - (left.size + 1)) by omega,
            show a + (k + (left.size + 1)) = a + left.size + 1 + k by omega] at h'
        · intro hm k hk hvk
          have h' := hm (k - (left.size + 1)) (by omega) (by omega)
          rwa [show a + left.size + 1 + (v - (left.size + 1)) = a + v by omega,
            show a + left.size + 1 + (k - (left.size + 1)) = a + k by omega] at h'
      exact (translate i).trans (h.trans (translate j).symm)
    · by_cases atRoot : v = left.size
      · subst v
        have at_root (a : Nat) (root : LeftmostMin x a
            (left.size + 1 + right.size) left.size) : Record x a u left.size := by
          intro k _ hk
          exact (root.2 k (by omega)).2 hk
        exact iff_of_true (at_root i rootI) (at_root j rootJ)
      · have past_root (a : Nat) (root : LeftmostMin x a
            (left.size + 1 + right.size) left.size) : ¬ Record x a u v := by
          intro rec
          have le := (root.2 v hv).1
          have lt := rec left.size (by omega) (by omega)
          omega
        exact iff_of_false (past_root i rootI) (past_root j rootJ)

def recordBit (x : Word) (i u v : Nat) : Bool :=
  (List.range (v - u)).all (fun k => (x (i + v)).val < (x (i + u + k)).val)

theorem recordBit_iff (x : Word) (i u v : Nat) :
    recordBit x i u v = true ↔ Record x i u v := by
  simp only [recordBit, List.all_eq_true, List.mem_range, decide_eq_true_eq, Record]
  constructor
  · intro h k hk hv
    simpa [show i + u + (k - u) = i + k by omega] using h (k - u) (by omega)
  · intro h k hk
    simpa [Nat.add_assoc] using h (u + k) (by omega) (by omega)

def signature (x : Word) (i n : Nat) : List (List Bool) :=
  (List.range n).map (fun v => (List.range v).map (fun u => recordBit x i u v))

theorem signature_match {x : Word} {i j h : Nat}
    (eq : RecordsMatch x i j h) (offset n : Nat) (fit : offset + n ≤ h) :
    signature x (i + offset) n = signature x (j + offset) n := by
  unfold signature
  apply List.map_congr_left
  intro v hv
  apply List.map_congr_left
  intro u hu
  simp only [List.mem_range] at hv hu
  have record_shift (a : Nat) :
      Record x (a + offset) u v ↔ Record x a (offset + u) (offset + v) := by
    unfold Record
    constructor
    · intro hr k hk hkv
      have h := hr (k - offset) (by omega) (by omega)
      rwa [show a + offset + v = a + (offset + v) by omega,
        show a + offset + (k - offset) = a + k by omega] at h
    · intro hr k hk hkv
      simpa only [Nat.add_assoc] using hr (offset + k) (by omega) (by omega)
  apply Bool.eq_iff_iff.mpr
  rw [recordBit_iff, recordBit_iff, record_shift, record_shift]
  exact eq (offset + u) (offset + v) (by omega) (by omega)

/-- A six-letter uniform code on the ordered alphabet `0 < 1 < 2`. -/
def code : Letter → Fin 6 → Letter
  | 0 => fun p => [0, 0, 0, 1, 0, 1][p.val]?.getD 0
  | 1 => fun p => [0, 0, 0, 2, 2, 1][p.val]?.getD 0
  | _ => fun p => [0, 2, 2, 2, 1, 1][p.val]?.getD 0

/-- Concatenate the codewords of an infinite ternary source, starting at phase zero. -/
def encode (source : Word) (i : Nat) : Letter :=
  code (source (i / 6)) ⟨i % 6, by omega⟩

/-- Every pair of adjacent nonempty factors of the same length differs at some offset. -/
def Squarefree (s : Word) : Prop :=
  ∀ i h : Nat, 0 < h → ∃ j : Nat, j < h ∧ s (i + j) ≠ s (i + h + j)

def fromBlocks (letters : List Letter) (p n : Nat) : List (List Bool) :=
  signature (encode (fun k => letters[k]?.getD 0)) p n

def observed (p : Fin 6) (a b : Letter) : Letter := if p = 5 then b else a

theorem phase_of_signature : ∀ (p q : Fin 6) (a b c d : Letter),
    fromBlocks [a, b] p.val 5 = fromBlocks [c, d] q.val 5 → p = q := by
  decide +kernel

theorem letter_of_signature : ∀ (p : Fin 6) (a b c d : Letter),
    fromBlocks [a, b] p.val 6 = fromBlocks [c, d] p.val 6 →
      observed p a b = observed p c d := by
  decide +kernel

theorem short_exclusion : ∀ (p : Fin 6) (h : Fin 2) (a b c : Letter),
    a ≠ b →
    fromBlocks [a, b, c] p.val (h.val + 3) ≠
      fromBlocks [a, b, c] (p.val + (h.val + 3)) (h.val + 3) := by
  decide +kernel

theorem locally_encode (s : Word) (u : List Letter) (i p n : Nat)
    (bound : i % 6 + p + n ≤ 6 * u.length)
    (letters : ∀ k < u.length, u[k]?.getD 0 = s (i / 6 + k)) :
    signature (encode s) (i + p) n = fromBlocks u (i % 6 + p) n := by
  have pointwise (k : Nat) (hk : k < n) :
      encode s (i + p + k) = encode (fun j => u[j]?.getD 0) (i % 6 + p + k) := by
    have index_bound : (i % 6 + p + k) / 6 < u.length := by omega
    have div_eq : (i + p + k) / 6 = i / 6 + (i % 6 + p + k) / 6 := by omega
    have mod_eq : (i + p + k) % 6 = (i % 6 + p + k) % 6 := by omega
    simp only [encode, div_eq, mod_eq, letters _ index_bound]
  unfold signature fromBlocks
  apply List.map_congr_left
  intro v hv
  apply List.map_congr_left
  intro a ha
  unfold recordBit
  apply Bool.eq_iff_iff.mpr
  simp only [List.all_eq_true, List.mem_range, decide_eq_true_eq] at hv ha ⊢
  have each (k : Nat) (hk : k < v - a) :
      encode s (i + p + a + k) =
        encode (fun j => u[j]?.getD 0) (i % 6 + p + a + k) := by
    rw [Nat.add_assoc (i + p) a k, pointwise (a+k) (by omega), ← Nat.add_assoc (i % 6+p) a k]
  rw [pointwise v hv]
  exact forall_congr' (fun k => imp_congr_right fun hk => by rw [each k hk])

theorem pair_window (s : Word) (i n : Nat) (hn : n ≤ 6) :
    signature (encode s) i n = fromBlocks [s (i / 6), s (i / 6 + 1)] (i % 6) n := by
  simpa using locally_encode s [s (i / 6), s (i / 6 + 1)] i 0 n (by simp; omega)
    (by
      intro k hk
      have : k = 0 ∨ k = 1 := by simp at hk; omega
      rcases this with rfl | rfl <;> rfl)

theorem triple_window (s : Word) (i p n : Nat) (bound : i % 6+p+n ≤ 18) :
    signature (encode s) (i + p) n =
      fromBlocks [s (i / 6), s (i / 6 + 1), s (i / 6 + 2)] (i % 6 + p) n := by
  apply locally_encode
  · exact bound
  · intro k hk
    have : k = 0 ∨ k = 1 ∨ k = 2 := by simp at hk; omega
    rcases this with rfl | rfl | rfl <;> rfl

theorem different_neighbors {s : Word} (free : Squarefree s) (i : Nat) :
    s i ≠ s (i + 1) := by
  obtain ⟨j, hj, hd⟩ := free i 1 (by omega)
  have : j = 0 := by omega
  simpa [this] using hd

theorem avoids_matching_records {s : Word} (free : Squarefree s)
    (i h : Nat) (large : 3 ≤ h) : ¬ RecordsMatch (encode s) i (i + h) h := by
  intro equal
  let phase : Fin 6 := ⟨i % 6, by omega⟩
  by_cases long : 5 ≤ h
  · have firstFive := signature_match equal 0 5 (by omega)
    simp only [Nat.add_zero, pair_window s _ 5 (by decide)] at firstFive
    let secondPhase : Fin 6 := ⟨(i + h) % 6, by omega⟩
    have phase_eq : phase = secondPhase := phase_of_signature phase secondPhase
      (s (i / 6)) (s (i / 6 + 1)) (s ((i + h) / 6)) (s ((i + h) / 6 + 1)) firstFive
    have mods : i % 6 = (i + h) % 6 := congrArg Fin.val phase_eq
    let k := h / 6
    let shift : Nat := if phase = 5 then 1 else 0
    obtain ⟨j, hj, mismatch⟩ := free (i / 6 + shift) k (by dsimp [k]; omega)
    have enough : 6 * j + 6 ≤ h := by dsimp [k] at hj; omega
    have six := signature_match equal (6 * j) 6 enough
    rw [pair_window s _ 6 (by decide), pair_window s _ 6 (by decide)] at six
    have p1 : (i + 6 * j) % 6 = phase.val := by dsimp [phase]; omega
    have p2 : (i + h + 6 * j) % 6 = phase.val := by dsimp [phase]; omega
    rw [p1, p2] at six
    have same := letter_of_signature phase _ _ _ _ six
    have idx1 : (i + 6 * j) / 6 = i / 6 + j := by omega
    have idx2 : (i + h + 6 * j) / 6 = i / 6 + k + j := by dsimp [k]; omega
    rw [idx1, idx2] at same
    apply mismatch
    by_cases last : phase = 5
    · simp [observed, last] at same
      simpa [shift, last, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using same
    · simp [observed, last] at same
      simpa [shift, last] using same
  · have whole := signature_match equal 0 h (by omega)
    simp only [Nat.add_zero] at whole
    have aligned : signature (encode s) (i + 0) h = signature (encode s) (i + h) h := by
      simpa using whole
    rw [triple_window s i 0 h (by omega), triple_window s i h h (by omega)] at aligned
    let half : Fin 2 := ⟨h - 3, by omega⟩
    have half_eq : half.val + 3 = h := by dsimp [half]; omega
    have exclusion := short_exclusion phase half
      (s (i / 6)) (s (i / 6 + 1)) (s (i / 6 + 2)) (different_neighbors free (i / 6))
    apply exclusion
    simpa only [half_eq, Nat.add_zero] using aligned

theorem tm_pair (n : Nat) (even : n % 2 = 0) :
    thueMorse (n + 1) = !(thueMorse n) := by
  have index : n = 2 * (n / 2) := by omega
  have head := (congrArg thueMorse index).trans (thueMorse_two_mul (n / 2))
  rw [congrArg (·+1) index, thueMorse_two_mul_add_one, head]

def HasOverlap (u : Nat → Bool) (i period : Nat) : Prop :=
  ∀ j ≤ period, u (i + j) = u (i + period + j)

theorem odd_excludes_overlap {i period : Nat} (odd : period % 2 = 1)
    (overlap : HasOverlap thueMorse i period) : False := by
  have next : ∀ j < period, thueMorse (i + j + 1) = !(thueMorse (i + j)) := by
    intro j before
    by_cases even : (i + j) % 2 = 0
    · exact tm_pair (i + j) even
    · have shift := tm_pair (i + period + j) (by omega)
      have left : thueMorse (i + j + 1) = thueMorse (i + period + j + 1) := by
        simpa only [← Nat.add_assoc] using overlap (j + 1) (by omega)
      rw [left, overlap j (by omega)]
      exact shift
  have alternating : ∀ j ≤ period,
      thueMorse (i + j) = if j % 2 = 0 then thueMorse i else !(thueMorse i) := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      intro bound
      rw [← Nat.add_assoc i j 1, next j (by omega), ih (by omega)]
      by_cases e : j % 2 = 0
      · simp [e, show (j + 1) % 2 ≠ 0 by omega]
      · simp [e, show (j + 1) % 2 = 0 by omega]
  have repeated : thueMorse i = thueMorse (i + period) := by
    simpa using overlap 0 (by omega)
  rw [alternating period (by omega)] at repeated
  simp [odd] at repeated

theorem even_overlap_descends {i period : Nat} (even : period % 2 = 0)
    (overlap : HasOverlap thueMorse i period) :
    HasOverlap thueMorse (i / 2) (period / 2) := by
  intro j bound
  have equal := overlap (2 * j) (by omega)
  by_cases phase : i % 2 = 0
  · rw [show i + 2 * j = 2 * (i / 2 + j) by omega,
      show i + period + 2 * j = 2 * (i / 2 + period / 2 + j) by omega,
      thueMorse_two_mul, thueMorse_two_mul] at equal
    exact equal
  · rw [show i + 2 * j = 2 * (i / 2 + j) + 1 by omega,
      show i + period + 2 * j = 2 * (i / 2 + period / 2 + j) + 1 by omega,
      thueMorse_two_mul_add_one, thueMorse_two_mul_add_one] at equal
    simpa using equal

theorem thue_morse_overlap_free (period : Nat) :
    ∀ i : Nat, 0 < period → ¬ HasOverlap thueMorse i period := by
  induction period using Nat.strongRecOn with
  | ind period ih =>
    intro i positive overlap
    by_cases even : period % 2 = 0
    · exact ih (period / 2) (by omega) (i / 2) (by omega) (even_overlap_descends even overlap)
    · exact odd_excludes_overlap (by omega) overlap

def tmVal (i : Nat) : Int := if thueMorse i then 1 else 0

theorem tmVal_bounds (i : Nat) : 0 ≤ tmVal i ∧ tmVal i ≤ 1 := by
  cases h : thueMorse i <;> simp [tmVal, h]

/-- The differences of adjacent Thue–Morse bits, shifted into {0,1,2}. -/
def ternarySource (i : Nat) : Letter :=
  ⟨(tmVal (i + 1) - tmVal i + 1).toNat, by
    have := tmVal_bounds i
    have := tmVal_bounds (i + 1)
    omega⟩

theorem equal_differences {a b : Nat} (same : ternarySource a = ternarySource b) :
    tmVal (a + 1) - tmVal a = tmVal (b + 1) - tmVal b := by
  have values := congrArg Fin.val same
  change (tmVal (a + 1) - tmVal a + 1).toNat = (tmVal (b + 1) - tmVal b + 1).toNat at values
  have := tmVal_bounds a
  have := tmVal_bounds (a + 1)
  have := tmVal_bounds b
  have := tmVal_bounds (b + 1)
  omega

theorem ternary_source_squarefree : Squarefree ternarySource := by
  intro i h positive
  by_cases found : ∃ j : Fin h, ternarySource (i + j.val) ≠ ternarySource (i + h + j.val)
  · obtain ⟨j, diff⟩ := found
    exact ⟨j.val, j.isLt, diff⟩
  · exfalso
    have matching : ∀ j < h, ternarySource (i + j) = ternarySource (i + h + j) := by
      intro j inside
      by_cases same : ternarySource (i + j) = ternarySource (i + h + j)
      · exact same
      · exact False.elim (found ⟨⟨j, inside⟩, same⟩)
    have unchanged : ∀ j ≤ h, tmVal (i + h + j) - tmVal (i + j) = tmVal (i + h) - tmVal i := by
      intro j
      induction j with
      | zero => simp
      | succ j ih =>
        intro bound
        have local_eq := equal_differences (matching j (by omega))
        simp only [← Nat.add_assoc]
        have carried := ih (by omega)
        omega
    have endpoints := unchanged h (by omega)
    have startBounds := tmVal_bounds i
    have lastBounds := tmVal_bounds (i + h + h)
    have zero_shift : tmVal (i + h) - tmVal i = 0 := by omega
    apply thue_morse_overlap_free h i positive
    intro j bound
    have values : tmVal (i + j) = tmVal (i + h + j) := by
      have at_j := unchanged j bound
      omega
    cases l : thueMorse (i + j) <;> cases r : thueMorse (i + h + j) <;>
      simp [tmVal, l, r] at values ⊢
end TreeCode
