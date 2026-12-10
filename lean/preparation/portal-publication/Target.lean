import Mathlib

open scoped Matrix MatrixOrder ComplexOrder Matrix.Norms.L2Operator
open Matrix Module

private abbrev WiersigPositions {b : ℕ} (m : Fin b → ℕ+) := Σ j, Fin (m j)

/-- Sharp Euclidean resolvent response and minimum loss rank for a prescribed
fragmented Jordan partition at a sole eigenvalue. -/
def wishpool_target_prop : Prop :=
  ∀ {b p : ℕ} (m : Fin b → ℕ+)
    (_hb : 2 ≤ b) (hp : 2 ≤ p) (hm : ∀ j, (m j : ℕ) ≤ p)
    (hmax : ∃ j, (m j : ℕ) = p) (E : ℂ) (hβ : 0 < -2 * E.im),
      let admissible := fun H : Matrix (WiersigPositions m) (WiersigPositions m) ℂ =>
        (Complex.I • (H - Hᴴ)).PosSemidef ∧
        ∃ B : Basis (Σ j, Fin (m j)) ℂ (WiersigPositions m → ℂ),
          ∀ (k : ℕ) (j : Fin b) (a : Fin (m j)),
            ((H - E • (1 : Matrix (WiersigPositions m) (WiersigPositions m) ℂ)) ^ k) *ᵥ B ⟨j, a⟩ =
              if h : a.val + k < m j then B ⟨j, ⟨a.val + k, h⟩⟩ else 0
      (∀ H, admissible H →
        let N := H - E • (1 : Matrix (WiersigPositions m) (WiersigPositions m) ℂ)
        N ^ (p - 1) ≠ 0 ∧
        ‖N ^ (p - 1)‖ ≤ (-2 * E.im) ^ (p - 1) ∧
        b ≤ (Complex.I • (H - Hᴴ)).rank ∧
        (∀ z : ℂ, ¬ IsUnit (z • (1 : Matrix (WiersigPositions m) (WiersigPositions m) ℂ) - H) ↔ z = E) ∧
        ∀ z : ℂ, z ≠ E → (z • (1 : Matrix (WiersigPositions m) (WiersigPositions m) ℂ) - H)⁻¹ =
          ∑ k ∈ Finset.range p, ((z - E)⁻¹) ^ (k + 1) • N ^ k) ∧
      (∃ H, admissible H ∧
        ‖(H - E • (1 : Matrix (WiersigPositions m) (WiersigPositions m) ℂ)) ^ (p - 1)‖ = (-2 * E.im) ^ (p - 1) ∧
        (Complex.I • (H - Hᴴ)).rank = b)
