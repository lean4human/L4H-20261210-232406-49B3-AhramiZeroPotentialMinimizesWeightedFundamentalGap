import Mathlib

open Set MeasureTheory

def wishpool_target_prop : Prop :=
  let interval : Set ℝ := Icc 0 Real.pi
  let boundedMeasurable (f : ℝ → ℝ) : Prop :=
    Measurable (fun x : interval => f x) ∧
      ∃ B : ℝ, ∀ x : ℝ, x ∈ interval → |f x| ≤ B
  let potentialClass (M : WithTop ℝ) (V : ℝ → ℝ) : Prop :=
    boundedMeasurable V ∧ ConvexOn ℝ interval V ∧
      ∀ x : ℝ, x ∈ interval → 0 ≤ V x ∧ (V x : WithTop ℝ) ≤ M
  let weightClass (Nlo Nhi : ℝ) (w : ℝ → ℝ) : Prop :=
    boundedMeasurable w ∧ ConcaveOn ℝ interval w ∧
      ∀ x : ℝ, x ∈ interval → Nlo ≤ w x ∧ w x ≤ Nhi
  let dirichletTrial (u : ℝ → ℝ) : Prop :=
    ContDiffOn ℝ 1 u interval ∧
      ∀ x : ℝ, x ∉ Ioo 0 Real.pi → u x = 0
  let energy (V u : ℝ → ℝ) : ℝ :=
    ∫ x in (0 : ℝ)..Real.pi, (derivWithin u interval x) ^ 2 + V x * (u x) ^ 2
  let weightedMass (w u : ℝ → ℝ) : ℝ :=
    ∫ x in (0 : ℝ)..Real.pi, w x * (u x) ^ 2
  let minmaxUpperBounds (V w : ℝ → ℝ) (n : ℕ) : Set ℝ :=
    {r | ∃ L : Submodule ℝ (ℝ → ℝ),
      FiniteDimensional ℝ L ∧ Module.finrank ℝ L = n ∧
      (∀ u : ℝ → ℝ, u ∈ L → dirichletTrial u) ∧
      (∀ u : ℝ → ℝ, u ∈ L → energy V u ≤ r * weightedMass w u)}
  let isSpectrum (V w : ℝ → ℝ) (e : ℕ → ℝ) : Prop :=
    (∀ n : ℕ, 0 < e n) ∧ StrictMono e ∧
      (∀ R : ℝ, ∃ N : ℕ, ∀ n : ℕ, N ≤ n → R < e n) ∧
      ∀ n : ℕ,
        (minmaxUpperBounds V w (n + 1)).Nonempty ∧
        BddBelow (minmaxUpperBounds V w (n + 1)) ∧
        IsGLB (minmaxUpperBounds V w (n + 1)) (e n)
  let gap (e : ℕ → ℝ) : ℝ := e 1 - e 0
  ∀ (M : WithTop ℝ) (Nlo Nhi : ℝ) (V w : ℝ → ℝ),
    (1 : WithTop ℝ) < M → 0 < Nlo → 0 < Nhi →
    potentialClass M V → weightClass Nlo Nhi w →
    ((∃ e : ℕ → ℝ, isSpectrum V w e) ∧
      (∃ e0 : ℕ → ℝ, isSpectrum (fun _ => 0) w e0)) ∧
    ∀ (e e0 : ℕ → ℝ),
      isSpectrum V w e → isSpectrum (fun _ => 0) w e0 → gap e0 ≤ gap e
