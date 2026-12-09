import Mathlib

open scoped BigOperators Matrix
open Matrix

/-- The spin raising matrix in the basis ordered from magnetic number s to -s. -/
noncomputable def TemporalHardySpinTarget.Jplus (n : ℕ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  fun i r =>
    let s : ℝ := (n : ℝ) / 2
    let m : ℝ := s - r.val
    if i.val + 1 = r.val then (Real.sqrt (s * (s + 1) - m * (m + 1)) : ℂ) else 0

noncomputable def TemporalHardySpinTarget.Jx (n : ℕ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  (1 / 2 : ℂ) • (Jplus n + (Jplus n)ᴴ)

noncomputable def TemporalHardySpinTarget.Jy (n : ℕ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  (1 / (2 * Complex.I) : ℂ) • (Jplus n - (Jplus n)ᴴ)

noncomputable def TemporalHardySpinTarget.Jz (n : ℕ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  diagonal fun i => (((n : ℝ) / 2 - i.val : ℝ) : ℂ)

/-- The component of spin along u. -/
noncomputable def TemporalHardySpinTarget.spinComponent (n : ℕ) (u : Fin 3 → ℝ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  (u 0 : ℂ) • Jx n + (u 1 : ℂ) • Jy n + (u 2 : ℂ) • Jz n

/-- An orthogonal projector onto the full eigenspace of M for the label a. -/
def TemporalHardySpinTarget.IsSpectralProjector {n : ℕ}
    (M P : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) (a : ℝ) : Prop :=
  P * P = P ∧ Pᴴ = P ∧ ∀ v, P *ᵥ v = v ↔ M *ᵥ v = (a : ℂ) • v

/-- The ordered joint probability for Lüders measurements with projectors PX and PY. -/
noncomputable def TemporalHardySpinTarget.seqProb {n : ℕ} (ψ : Fin (n + 1) → ℂ)
    (PX PY : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) : ℂ :=
  star ψ ⬝ᵥ ((PX * PY * PX) *ᵥ ψ)

open TemporalHardySpinTarget

/-- Attainment in Appendix B, General spin, of arXiv:1302.5296v1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ∃ (uA₁ uA₂ uB₁ uB₂ : Fin 3 → ℝ) (a₁ a₂ b₁ b₂ : ℝ)
      (PA₁ PA₂ PB₁ PB₂ : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) (ψ : Fin (n + 1) → ℂ),
      (∑ i, uA₁ i ^ 2 = 1) ∧ (∑ i, uA₂ i ^ 2 = 1) ∧
      (∑ i, uB₁ i ^ 2 = 1) ∧ (∑ i, uB₂ i ^ 2 = 1) ∧
      IsSpectralProjector (spinComponent n uA₁) PA₁ a₁ ∧
      IsSpectralProjector (spinComponent n uA₂) PA₂ a₂ ∧
      IsSpectralProjector (spinComponent n uB₁) PB₁ b₁ ∧
      IsSpectralProjector (spinComponent n uB₂) PB₂ b₂ ∧
      star ψ ⬝ᵥ ψ = 1 ∧
      seqProb ψ PA₁ PB₁ = 0 ∧ seqProb ψ (1 - PA₁) PB₂ = 0 ∧
      seqProb ψ PA₂ (1 - PB₁) = 0 ∧ seqProb ψ PA₂ PB₂ = 1 / 4
