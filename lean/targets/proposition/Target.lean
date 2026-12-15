import Mathlib

def wishpool_target_prop : Prop :=
  ∀ p n : ℕ, Nat.Prime p → p = 2 * n + 1 → 13 < p →
    ∃ a : Fin n ≃ Fin n,
      ∀ i : Fin n,
        let label : Fin n → ZMod p := fun j => ((j.val + 1 : ℕ) : ZMod p)
        IsPrimitiveRoot (label (a i) - label (a (finRotate n i))) (p - 1)
