import Mathlib

open Polynomial

/-- The rising Pochhammer symbol. -/
noncomputable def KarpVishnyakova2025OpenProblem2.weight (a : ℝ) (n : ℕ) : ℝ :=
  (ascPochhammer ℝ n).eval a

/-- The formal expansion of `(1 - X)^(-b)` for a real exponent parameter. -/
noncomputable def KarpVishnyakova2025OpenProblem2.binomial (b : ℝ) : PowerSeries ℝ :=
  PowerSeries.rescale (-1) (PowerSeries.binomialSeries ℝ (-b))

/-- The series with coefficients `f(n) (a)_n / n!`. -/
noncomputable def KarpVishnyakova2025OpenProblem2.weightedSeries
    (a : ℝ) (f : ℝ[X]) : PowerSeries ℝ :=
  PowerSeries.mk fun n => f.eval (n : ℝ) * (KarpVishnyakova2025OpenProblem2.weight a n / n.factorial)

/-- Every complex root is real and strictly negative. -/
def KarpVishnyakova2025OpenProblem2.StrictNegative (p : ℝ[X]) : Prop :=
  ∀ z ∈ (p.map (algebraMap ℝ ℂ)).roots, z.im = 0 ∧ z.re < 0

/-- Karp and Vishnyakova, arXiv:2509.13897v1, Open Problem 2. -/
def wishpool_target_prop : Prop :=
  ∀ (a : ℝ), 0 < a →
    ∀ (f g wf wg wfg : ℝ[X]), f ≠ 0 → g ≠ 0 →
      KarpVishnyakova2025OpenProblem2.weightedSeries a f =
        (wf : PowerSeries ℝ) * KarpVishnyakova2025OpenProblem2.binomial (a + f.natDegree) →
      KarpVishnyakova2025OpenProblem2.weightedSeries a g =
        (wg : PowerSeries ℝ) * KarpVishnyakova2025OpenProblem2.binomial (a + g.natDegree) →
      KarpVishnyakova2025OpenProblem2.weightedSeries a (f * g) =
        (wfg : PowerSeries ℝ) *
          KarpVishnyakova2025OpenProblem2.binomial (a + f.natDegree + g.natDegree) →
      KarpVishnyakova2025OpenProblem2.StrictNegative wf →
      KarpVishnyakova2025OpenProblem2.StrictNegative wg →
      wfg ≠ 0 ∧ KarpVishnyakova2025OpenProblem2.StrictNegative wfg
