module

public import Mathlib.Analysis.Normed.Lp.PiLp
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Operator.Compact.Basic
public import Mathlib.Analysis.Normed.Operator.NormedSpace
public import Mathlib.Analysis.RCLike.Basic
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Challenge Declarations for MathOverflow 233102

Target definitions and theorem signatures for the negative resolution of Jochen Wengenroth's
question on Kolmogorov widths of Cartesian products (MathOverflow question 233102, asked
March 8, 2016, `https://mathoverflow.net/questions/233102`).
-/

@[expose] public section

namespace Mathoverflow233102

open Metric Pointwise

/-- The `n`-th Kolmogorov width of a bounded linear operator `T : X →L[𝕜] Y` between normed
spaces over `𝕜`. -/
noncomputable def kolmogorovWidth {𝕜 X Y : Type*} [RCLike 𝕜] [NormedAddCommGroup X]
    [NormedSpace 𝕜 X] [NormedAddCommGroup Y] [NormedSpace 𝕜 Y] (n : ℕ) (T : X →L[𝕜] Y) :
    ℝ :=
  sInf {δ : ℝ | 0 < δ ∧ ∃ L : Submodule 𝕜 Y, Module.rank 𝕜 L ≤ n ∧
    T '' closedBall (0 : X) 1 ⊆ (δ : 𝕜) • closedBall (0 : Y) 1 + (L : Set Y)}

/-- The continuous `𝕜`-linear operator on `ℓ¹_m(𝕜)` induced by a real `m × m` matrix `A`. -/
noncomputable def l1MatrixOp (𝕜 : Type*) [RCLike 𝕜] {m : ℕ} (A : Matrix (Fin m) (Fin m) ℝ) :
    WithLp 1 (Fin m → 𝕜) →L[𝕜] WithLp 1 (Fin m → 𝕜) :=
  LinearMap.toContinuousLinearMap
    (((WithLp.linearEquiv 1 𝕜 (Fin m → 𝕜)).symm.toLinearMap).comp
      (((A.map (algebraMap ℝ 𝕜)).mulVecLin).comp
        (WithLp.linearEquiv 1 𝕜 (Fin m → 𝕜)).toLinearMap))

/-- There exists an absolute constant `c > 0` such that for every `n ≥ 1`, some bounded real-linear
operator `T` on `ℓ¹_{2n}(ℝ)` with `T² = -I` and `‖T‖ ≤ √(2n)` satisfies `δ_{2n}(T × T) ≤ 1` and
`δ_n(T) ≥ c √(n / log(n + 1))`. -/
theorem exists_l1_kolmogorovWidth_product_gap :
    ∃ c : ℝ, 0 < c ∧
      ∀ n : ℕ, 1 ≤ n →
        ∃ T : WithLp 1 (Fin (2 * n) → ℝ) →L[ℝ] WithLp 1 (Fin (2 * n) → ℝ),
          T.comp T = -ContinuousLinearMap.id ℝ (WithLp 1 (Fin (2 * n) → ℝ)) ∧
          ‖T‖ ≤ Real.sqrt (2 * (n : ℝ)) ∧
          kolmogorovWidth (2 * n) (T.prodMap T) ≤ 1 ∧
          c * Real.sqrt ((n : ℝ) / Real.log ((n : ℝ) + 1)) ≤ kolmogorovWidth n T :=
  sorry

/-- There exists an absolute constant `c > 0` such that for every `n ≥ 1`, some real `2n × 2n`
matrix `A` with `A² = -I` satisfies `δ_n(A_ℂ) ≤ 1` on `ℓ¹_{2n}(ℂ)` while
`δ_n(A_ℝ) ≥ c √(n / log(n + 1))` on `ℓ¹_{2n}(ℝ)`. -/
theorem exists_l1_complexification_kolmogorovWidth_gap :
    ∃ c : ℝ, 0 < c ∧
      ∀ n : ℕ, 1 ≤ n →
        ∃ A : Matrix (Fin (2 * n)) (Fin (2 * n)) ℝ,
          A * A = -1 ∧
          kolmogorovWidth n (l1MatrixOp ℂ A) ≤ 1 ∧
          c * Real.sqrt ((n : ℝ) / Real.log ((n : ℝ) + 1)) ≤
            kolmogorovWidth n (l1MatrixOp ℝ A) :=
  sorry

/-- There exists a compact linear operator `T` on the real Banach space `ℓ¹(ℕ, ℝ)` for which no
constant `c > 0` satisfies `c · δ_n(T) ≤ δ_{2n}(T × T)` for all `n : ℕ`. -/
theorem exists_compact_l1_kolmogorovWidth_product_unbounded :
    ∃ T : lp (fun _ : ℕ => ℝ) 1 →L[ℝ] lp (fun _ : ℕ => ℝ) 1,
      IsCompactOperator T ∧
      ∀ c : ℝ, 0 < c →
        ∃ n : ℕ, kolmogorovWidth (2 * n) (T.prodMap T) < c * kolmogorovWidth n T :=
  sorry

/-- Disproof of Wengenroth's question (MathOverflow 233102): there is no universal constant
`c > 0` satisfying `c · δ_n(T) ≤ δ_{2n}(T × T)` for all Banach spaces `X`, `Y` (real or complex),
all bounded linear operators `T : X →L[𝕜] Y`, and all `n : ℕ`. -/
theorem mathoverflow_233102 :
    ¬ (∃ c : ℝ, 0 < c ∧
      ∀ (𝕜 X Y : Type) [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X] [CompleteSpace X]
        [NormedAddCommGroup Y] [NormedSpace 𝕜 Y] [CompleteSpace Y] (T : X →L[𝕜] Y) (n : ℕ),
        c * kolmogorovWidth n T ≤ kolmogorovWidth (2 * n) (T.prodMap T)) :=
  sorry

end Mathoverflow233102

end
