import Mathlib

/-! Statement tests for OpenAI challenge definitions at openai/math
0a7d702ba75db81ba09de7600adeefcd637588c1. Definitions copied verbatim from
ComparatorChallenges/ExtendedRiemannHypothesis.lean and HeckeArtin.lean;
theorems under test are ours. -/

namespace OAI.NumberTheory

namespace GRH

open scoped Classical

def trivialZeros {q : ℕ} (χ : DirichletCharacter ℂ q) : Set ℤ :=
  if q = 1 then {-2 * (n + 1) | (n : ℕ) } else
    if χ.Odd then { -2 * n - 1 | (n : ℕ) } else
      { - 2 * n | (n : ℕ) }

end GRH

namespace ERH

def IsDedekindZeta (K : Type*) [Field K] [NumberField K] (Z : ℂ → ℂ) : Prop :=
  DifferentiableOn ℂ Z {1}ᶜ ∧ ∀ s : ℂ, 1 < s.re → Z s = NumberField.dedekindZeta K s

def ExtendedRiemannHypothesis (K : Type*) [Field K] [NumberField K] : Prop :=
  ∀ Z : ℂ → ℂ, IsDedekindZeta K Z → ∀ s : ℂ, 0 < s.re → s.re < 1 → Z s = 0 → s.re = 1 / 2

end ERH

end OAI.NumberTheory

open OAI.NumberTheory Topology

/-- T1: for q = 1, trivialZeros is exactly the negative even integers. -/
theorem trivialZeros_one (χ : DirichletCharacter ℂ 1) :
    GRH.trivialZeros χ = ({-2 * (n + 1) | (n : ℕ)} : Set ℤ) := rfl

/-- T2: uniqueness of the continuation. Any two Z satisfying IsDedekindZeta
agree on {1}ᶜ, so the ERH quantifier ranges over at most one function
there. Vacuity is the only escape, not ambiguity. -/
theorem isDedekindZeta_unique {K : Type*} [Field K] [NumberField K]
    {Z₁ Z₂ : ℂ → ℂ} (h₁ : ERH.IsDedekindZeta K Z₁) (h₂ : ERH.IsDedekindZeta K Z₂) :
    Set.EqOn Z₁ Z₂ {1}ᶜ := by
  have hU : IsPreconnected ({1}ᶜ : Set ℂ) :=
    (isConnected_compl_singleton_of_one_lt_rank (by rw [Complex.rank_real_complex]; norm_num) (1 : ℂ)).isPreconnected
  have hopen : IsOpen ({1}ᶜ : Set ℂ) := isOpen_compl_singleton
  apply AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq
    (h₁.1.analyticOnNhd hopen) (h₂.1.analyticOnNhd hopen) hU (z₀ := 2)
  · simp
  · have hnhds : {s : ℂ | 1 < s.re} ∈ 𝓝 (2 : ℂ) := by
      apply IsOpen.mem_nhds _ (by simp)
      exact isOpen_lt continuous_const Complex.continuous_re
    filter_upwards [hnhds] with s hs
    rw [h₁.2 s hs, h₂.2 s hs]

/-- T3: ERH for ℚ plus a witness continuation implies Mathlib's
RiemannHypothesis. So specialization is sound; the whole vacuity question
is existence of the witness. -/
theorem erh_rat_imp_rh_strip (hERH : ERH.ExtendedRiemannHypothesis ℚ)
    {Z : ℂ → ℂ} (hZ : ERH.IsDedekindZeta ℚ Z)
    (hZeq : ∀ s : ℂ, s ≠ 1 → Z s = riemannZeta s)
    (s : ℂ) (hs : riemannZeta s = 0) (h0 : 0 < s.re) (h1 : s.re < 1) :
    s.re = 1 / 2 :=
  hERH Z hZ s h0 h1 (by rw [hZeq s (by rintro rfl; simp at h1)]; exact hs)

#print axioms trivialZeros_one
#print axioms isDedekindZeta_unique

/-- T4: vacuity closure, conditional on the solution's own continuation
theorem (Main.lean `dedekindZeta_criticalLine`: entire g, g 1 ≠ 0,
g s = (s-1) * dedekindZeta K s for Re s > 1). Then Z s = g s / (s - 1)
witnesses IsDedekindZeta K, so the ERH quantifier is inhabited for
every K once that theorem is granted. -/
theorem isDedekindZeta_of_continuation {K : Type} [Field K] [NumberField K]
    {g : ℂ → ℂ} (hg : Differentiable ℂ g)
    (heq : ∀ s : ℂ, 1 < s.re → g s = (s - 1) * NumberField.dedekindZeta K s) :
    ERH.IsDedekindZeta K (fun s => g s / (s - 1)) := by
  constructor
  · exact hg.differentiableOn.div
      (differentiable_id.sub_const 1).differentiableOn
      (fun s hs => sub_ne_zero.mpr hs)
  · intro s hs
    have hs1 : s - 1 ≠ 0 := sub_ne_zero.mpr (by
      intro h
      rw [h] at hs
      simp at hs)
    show g s / (s - 1) = NumberField.dedekindZeta K s
    rw [heq s hs]
    field_simp

#print axioms erh_rat_imp_rh_strip
#print axioms isDedekindZeta_of_continuation
