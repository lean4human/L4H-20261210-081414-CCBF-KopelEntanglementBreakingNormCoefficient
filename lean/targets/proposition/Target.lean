import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

private def kopelIsBlochBasis (d : ℕ)
    (lam : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ i, (lam i).IsHermitian) ∧ (∀ i, (lam i).trace = 0) ∧
    ∀ i j, (lam i * lam j).trace = if i = j then 2 else 0

private def kopelIsPOVM {d k : ℕ}
    (E : Fin k → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ a, (E a).PosSemidef) ∧ ∑ a, E a = 1

private def kopelIsEntanglementBreaking {d : ℕ}
    (Φ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∃ (k : ℕ) (E σ : Fin k → Matrix (Fin d) (Fin d) ℂ), kopelIsPOVM E ∧
    (∀ a, (σ a).PosSemidef ∧ (σ a).trace = 1) ∧
      ∀ X, Φ X = ∑ a, (E a * X).trace • σ a

private noncomputable def kopelBlochA {d : ℕ}
    (lam : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ)
    (Φ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin (d ^ 2 - 1)) (Fin (d ^ 2 - 1)) ℝ :=
  fun i j => (1 / 2 : ℝ) * (lam i * Φ (lam j)).trace.re

private noncomputable def kopelBlochC {d : ℕ}
    (lam : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ)
    (Φ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ) :
    Fin (d ^ 2 - 1) → ℝ :=
  fun i => (lam i * Φ ((1 / (d : ℂ)) • (1 : Matrix (Fin d) (Fin d) ℂ))).trace.re

private noncomputable def kopelNuclearNorm {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  open MatrixOrder in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ lam : Fin (d ^ 2 - 1) → Matrix (Fin d) (Fin d) ℂ,
    kopelIsBlochBasis d lam →
    ∀ B : ℝ, (d : ℝ) * (d - 1) / 2 < B →
      ∃ Φ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ,
        kopelIsEntanglementBreaking Φ ∧
          ((d : ℝ) - 1) ^ 2 <
            kopelNuclearNorm (kopelBlochA lam Φ) ^ 2 + B * ∑ i, kopelBlochC lam Φ i ^ 2
