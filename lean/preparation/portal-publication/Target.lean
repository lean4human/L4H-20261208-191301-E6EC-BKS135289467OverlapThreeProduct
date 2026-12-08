import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic

/-- The zero-based position of offset a in the t-th prescribed window. -/
def BKS135289467.windowIndex {j : ℕ} (t : Fin j) (a : Fin 9) :
    Fin (9 + (j - 1) * 6) :=
  ⟨t.val * 6 + a.val, by omega⟩

/-- The ranks of 135289467, with one subtracted from each entry. -/
def BKS135289467.pattern : Fin 9 → Fin 9 :=
  ![0, 2, 4, 1, 7, 8, 3, 5, 6]

/-- A permutation with the prescribed windows. Every pair of offsets is compared. -/
def BKS135289467.Packs {j : ℕ}
    (w : Equiv.Perm (Fin (9 + (j - 1) * 6))) : Prop :=
  ∀ t : Fin j, ∀ a b : Fin 9,
    w (BKS135289467.windowIndex t a) < w (BKS135289467.windowIndex t b) ↔
      BKS135289467.pattern a < BKS135289467.pattern b

/-- The cardinality of actual permutations satisfying the prescribed windows. -/
noncomputable def BKS135289467.count (j : ℕ) : ℕ :=
  Nat.card {w : Equiv.Perm (Fin (9 + (j - 1) * 6)) // BKS135289467.Packs w}

/-- Blitvić–Kammoun–Steingrímsson, §7 item 10, for the pattern 135289467. -/
def wishpool_target_prop : Prop :=
  BKS135289467.count 1 = 1 ∧ BKS135289467.count 2 = 30 ∧
    ∀ j : ℕ, 3 ≤ j →
      BKS135289467.count j =
        (121 * Nat.choose (j - 3) 0 + 168 * Nat.choose (j - 3) 1 +
          72 * Nat.choose (j - 3) 2) * BKS135289467.count (j - 1)
