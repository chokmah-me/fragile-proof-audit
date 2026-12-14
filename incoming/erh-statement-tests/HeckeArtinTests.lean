import Mathlib

/-! Statement tests T5-T12 for the Hecke/Artin challenge definitions at
openai/math 0a7d702ba75db81ba09de7600adeefcd637588c1. Definitions below are
copied verbatim from ComparatorChallenges/HeckeArtin.lean (challenge file
sha256 a7c8beb0386687afb40244e7c6549b3a4fe1120a541c5e38199e9ece270f4ee8 in
this repo), with the two challenge theorems omitted; the theorems under test
are ours. Companion to StatementTests.lean (T1-T4, ERH/GRH). -/

namespace OAI.NumberTheory.ExtendedRiemannHypothesis

open NumberField IsDedekindDomain
open scoped Classical

noncomputable section

/-- Nonzero prime ideal of a number field. -/
abbrev FinitePrime (K : Type) [Field K] [NumberField K] :=
  HeightOneSpectrum (𝓞 K)

variable {K : Type} [Field K] [NumberField K]

/-- A meromorphic continuation of the Euler product with denominators `D` and
the factors in `S` omitted. -/
structure IsLFunction (D : FinitePrime K → ℂ → ℂ) (S : Finset (FinitePrime K))
    (L : ℂ → ℂ) : Prop where
  nf : MeromorphicNFOn L Set.univ
  euler (s : ℂ) (hs : 1 < s.re) :
    HasProd (fun v => if v ∈ S then 1 else (D v s)⁻¹) (L s)
  ne (s : ℂ) (hs : 1 < s.re) : L s ≠ 0

/-- No zero or pole in the open strip off the critical line. -/
def RegularOffCriticalLine (L : ℂ → ℂ) : Prop :=
  ∀ s : ℂ, 0 < s.re → s.re < 1 → s.re ≠ 1 / 2 → AnalyticAt ℂ L s ∧ L s ≠ 0

/-! ## Hecke -/

/-- The idèle group, units in the adèle ring. -/
abbrev Ideles (K : Type) [Field K] [NumberField K] := (AdeleRing (𝓞 K) K)ˣ

/-- A continuous finite-order character of the idèles, trivial on principal idèles. -/
structure HeckeCharacter (K : Type) [Field K] [NumberField K] where
  character : Ideles K →ₜ* ℂ
  principal (x : Kˣ) : character (Units.map
    (algebraMap K (AdeleRing (𝓞 K) K)).toMonoidHom x) = 1
  finite_order : ∃ n : ℕ, 0 < n ∧ ∀ x, character x ^ n = 1

/-- Include the multiplicative group of the local field into the idèles. -/
def ideleSingle (v : FinitePrime K) : (v.adicCompletion K)ˣ →* Ideles K :=
  Units.map {
    toFun := fun x =>
      (1, RestrictedProduct.mulSingle (HeightOneSpectrum.adicCompletionIntegers K) v x)
    map_one' := Prod.ext rfl (RestrictedProduct.mulSingle_one _ v)
    map_mul' := fun _ _ => Prod.ext (one_mul _).symm (RestrictedProduct.mulSingle_mul _ v _ _) }

/-- Trivial on the local units. -/
def IsUnramifiedAt (χ : HeckeCharacter K) (v : FinitePrime K) : Prop :=
  ∀ x : (v.adicCompletion K)ˣ, Valued.v x.val = 1 → χ.character (ideleSingle v x) = 1

/-- The Euler denominator at each prime, for every choice of uniformizer. -/
structure HasHeckeEulerFactors (χ : HeckeCharacter K) (D : FinitePrime K → ℂ → ℂ) : Prop where
  exists_uniformizer (v : FinitePrime K) :
    ∃ x : (v.adicCompletion K)ˣ, Valued.v x.val = WithZero.exp (-1 : ℤ)
  formula (v : FinitePrime K) (x : (v.adicCompletion K)ˣ)
    (h : Valued.v x.val = WithZero.exp (-1 : ℤ)) (s : ℂ) :
    D v s = if IsUnramifiedAt χ v then
      1 - χ.character (ideleSingle v x) * (v.asIdeal.absNorm : ℂ) ^ (-s) else 1

/-! ## Artin -/

section

variable {F : Type} [Field F] [NumberField F] [Algebra K F]
variable {V : Type} [AddCommGroup V] [Module ℂ V]

/-- Invariants of the inertia subgroup. -/
def inertiaInvariants (ρ : Representation ℂ Gal(F/K) V)
    (w : FinitePrime F) : Submodule ℂ V :=
  Representation.invariants (ρ.comp (w.asIdeal.inertia Gal(F/K)).subtype)

variable [IsGalois K F]

/-- Euler denominators on inertia invariants, for every choice of prime and
arithmetic Frobenius. -/
structure HasArtinEulerFactors (ρ : Representation ℂ Gal(F/K) V) (D : FinitePrime K → ℂ → ℂ) :
    Prop where
  exists_prime (v : FinitePrime K) : ∃ w : FinitePrime F, w.asIdeal.LiesOver v.asIdeal
  exists_frobenius (w : FinitePrime F) : ∃ g : Gal(F/K), IsArithFrobAt (𝓞 K) g w.asIdeal
  formula (v : FinitePrime K) (w : FinitePrime F) (hw : w.asIdeal.LiesOver v.asIdeal)
    (g : Gal(F/K)) (hg : IsArithFrobAt (𝓞 K) g w.asIdeal) :
    ∃ h : ∀ x ∈ inertiaInvariants ρ w, ρ g x ∈ inertiaInvariants ρ w, ∀ s : ℂ,
      D v s = LinearMap.det
        (1 - ((v.asIdeal.absNorm : ℂ) ^ (-s)) • (ρ g).restrict h)

end

/-! ## Tests T5-T12 (ours) -/

/-- T5: `L` is pinned by `D` and `S` on `Re s > 1`. The existential over
`L` in both headline theorems is not slack there: two witnesses agree on
the half-plane where the Euler product converges. -/
theorem isLFunction_unique_on_gt_one {D : FinitePrime K → ℂ → ℂ}
    {S : Finset (FinitePrime K)} {L₁ L₂ : ℂ → ℂ}
    (h₁ : IsLFunction D S L₁) (h₂ : IsLFunction D S L₂)
    (s : ℂ) (hs : 1 < s.re) : L₁ s = L₂ s :=
  (h₁.euler s hs).unique (h₂.euler s hs)

/-- T6: `RegularOffCriticalLine` really is the zeros-on-the-line
conclusion in the strip: a zero of `L` with `0 < Re s < 1` has
`Re s = 1/2`. This is the Artin headline's whole strip conclusion, and
half of the Hecke one. -/
theorem regularOffCriticalLine_zeros {L : ℂ → ℂ}
    (hL : RegularOffCriticalLine L) (s : ℂ) (h0 : 0 < s.re) (h1 : s.re < 1)
    (hs : L s = 0) : s.re = 1 / 2 := by
  by_contra hne
  exact (hL s h0 h1 hne).2 hs

/-- T6 mutant control: the constant `1` satisfies
`RegularOffCriticalLine`. The strip conclusion alone accepts a
degenerate `L`; the binding content is the conjunction with
`IsLFunction` (Euler product plus nonvanishing on `Re s > 1`). -/
theorem regularOffCriticalLine_one : RegularOffCriticalLine (1 : ℂ → ℂ) :=
  fun _s _ _ _ => ⟨analyticAt_const, one_ne_zero⟩

/-- T6 mutant rejection: the constant `0` is not an `IsLFunction` for
any `D`, `S` (the `ne` field at `s = 2`). -/
theorem not_isLFunction_zero {D : FinitePrime K → ℂ → ℂ}
    {S : Finset (FinitePrime K)} : ¬ IsLFunction D S (0 : ℂ → ℂ) :=
  fun h => h.ne 2 (by simp) rfl

/-- T7: `D` is pinned by `χ`. Two denominator families satisfying
`HasHeckeEulerFactors χ` agree everywhere, so the existential over `D`
in the Hecke headline is not slack. -/
theorem hasHeckeEulerFactors_unique {χ : HeckeCharacter K}
    {D₁ D₂ : FinitePrime K → ℂ → ℂ}
    (h₁ : HasHeckeEulerFactors χ D₁) (h₂ : HasHeckeEulerFactors χ D₂) :
    D₁ = D₂ := by
  funext v s
  obtain ⟨x, hx⟩ := h₁.exists_uniformizer v
  rw [h₁.formula v x hx s, h₂.formula v x hx s]

/-- T8: uniformizer independence is forced by the definition. At an
unramified prime, any two uniformizers give the same character value
(read off at `s = 0`, where the norm factor is `1`), so `D` does not
depend on the choice the formula quantifies over. -/
theorem hecke_character_uniformizer_indep {χ : HeckeCharacter K}
    {D : FinitePrime K → ℂ → ℂ} (hD : HasHeckeEulerFactors χ D)
    (v : FinitePrime K) (hv : IsUnramifiedAt χ v)
    (x y : (v.adicCompletion K)ˣ)
    (hx : Valued.v x.val = WithZero.exp (-1 : ℤ))
    (hy : Valued.v y.val = WithZero.exp (-1 : ℤ)) :
    χ.character (ideleSingle v x) = χ.character (ideleSingle v y) := by
  have h := (hD.formula v x hx 0).symm.trans (hD.formula v y hy 0)
  simp only [hv, ite_true, neg_zero, Complex.cpow_zero, mul_one] at h
  exact sub_left_inj.mp h

/-- T9 witness: the trivial character is a `HeckeCharacter` (ST-1(a)
for the character predicate; non-degenerate as a character, it is the
Dedekind-zeta case below). -/
def trivialHeckeCharacter (K : Type) [Field K] [NumberField K] :
    HeckeCharacter K where
  character := 1
  principal _ := by simp
  finite_order := ⟨1, one_pos, fun _ => by simp⟩

theorem trivialHeckeCharacter_unramified (v : FinitePrime K) :
    IsUnramifiedAt (trivialHeckeCharacter K) v :=
  fun _ _ => by simp [trivialHeckeCharacter]

/-- T9 specialization: for the trivial character the Hecke denominator
is the Dedekind-zeta denominator `1 - Nv^(-s)` at every prime. The
Hecke statement specializes to the zeta Euler factors, as it must. -/
theorem hasHeckeEulerFactors_trivial_apply
    {D : FinitePrime K → ℂ → ℂ}
    (hD : HasHeckeEulerFactors (trivialHeckeCharacter K) D)
    (v : FinitePrime K) (s : ℂ) :
    D v s = 1 - (v.asIdeal.absNorm : ℂ) ^ (-s) := by
  obtain ⟨x, hx⟩ := hD.exists_uniformizer v
  rw [hD.formula v x hx s, if_pos (trivialHeckeCharacter_unramified v)]
  simp [trivialHeckeCharacter]

/-- T9 non-vacuity, conditional on the ambient uniformizer existence
the predicate bundles: given a uniformizer at every prime, the pair
(trivial character, zeta denominators) satisfies
`HasHeckeEulerFactors`. The only non-formula content of the predicate
is that bundled existence field. -/
theorem hasHeckeEulerFactors_trivial_of_uniformizers
    (hex : ∀ v : FinitePrime K,
      ∃ x : (v.adicCompletion K)ˣ, Valued.v x.val = WithZero.exp (-1 : ℤ)) :
    HasHeckeEulerFactors (trivialHeckeCharacter K)
      (fun v s => 1 - (v.asIdeal.absNorm : ℂ) ^ (-s)) where
  exists_uniformizer := hex
  formula v x _ s := by
    rw [if_pos (trivialHeckeCharacter_unramified v)]
    simp [trivialHeckeCharacter]

/-- T10: `D` is pinned by `ρ`. Two denominator families satisfying
`HasArtinEulerFactors ρ` agree everywhere (same prime above `v`, same
Frobenius; the invariance proof `h` is proof-irrelevant), so the
existential over `D` in the Artin headline is not slack. -/
theorem hasArtinEulerFactors_unique {F : Type} [Field F] [NumberField F]
    [Algebra K F] [IsGalois K F]
    {V : Type} [AddCommGroup V] [Module ℂ V]
    {ρ : Representation ℂ Gal(F/K) V} {D₁ D₂ : FinitePrime K → ℂ → ℂ}
    (h₁ : HasArtinEulerFactors ρ D₁) (h₂ : HasArtinEulerFactors ρ D₂) :
    D₁ = D₂ := by
  funext v s
  obtain ⟨w, hw⟩ := h₁.exists_prime v
  obtain ⟨g, hg⟩ := h₁.exists_frobenius w
  obtain ⟨hh₁, hf₁⟩ := h₁.formula v w hw g hg
  obtain ⟨hh₂, hf₂⟩ := h₂.formula v w hw g hg
  rw [hf₁ s, hf₂ s]

/-- T11 determinant computation: for the trivial one-dimensional
representation, inertia invariants are all of `ℂ`, Frobenius acts as
the identity, and the Artin determinant is `1 - Nv^(-s)`. -/
theorem det_trivial_inertiaInvariants {F : Type} [Field F]
    [NumberField F] [Algebra K F] [IsGalois K F]
    (v : FinitePrime K) (w : FinitePrime F) (g : Gal(F/K))
    (hh : ∀ x ∈ inertiaInvariants
        (Representation.trivial ℂ Gal(F/K) ℂ) w,
      (Representation.trivial ℂ Gal(F/K) ℂ) g x
        ∈ inertiaInvariants (Representation.trivial ℂ Gal(F/K) ℂ) w)
    (s : ℂ) :
    LinearMap.det
        (1 - ((v.asIdeal.absNorm : ℂ) ^ (-s))
          • ((Representation.trivial ℂ Gal(F/K) ℂ) g).restrict hh)
      = 1 - (v.asIdeal.absNorm : ℂ) ^ (-s) := by
  set p := inertiaInvariants (Representation.trivial ℂ Gal(F/K) ℂ) w with hp
  have htop : p = ⊤ := by
    apply eq_top_iff.mpr
    intro x _
    show x ∈ inertiaInvariants (Representation.trivial ℂ Gal(F/K) ℂ) w
    rw [inertiaInvariants, Representation.mem_invariants]
    intro g'
    simp
  have hfin : Module.finrank ℂ p = 1 := by
    rw [htop, finrank_top]
    exact CommSemiring.finrank_self ℂ
  have hrestrict :
      ((Representation.trivial ℂ Gal(F/K) ℂ) g).restrict hh
        = LinearMap.id := by
    ext x
    simp
  rw [hrestrict]
  have hsub : (1 : p →ₗ[ℂ] p)
        - ((v.asIdeal.absNorm : ℂ) ^ (-s)) • LinearMap.id
      = (1 - (v.asIdeal.absNorm : ℂ) ^ (-s)) • (1 : p →ₗ[ℂ] p) := by
    ext x
    simp [sub_smul]
  rw [hsub, LinearMap.det_smul, hfin, pow_one]
  simp

/-- T11 specialization: for the trivial one-dimensional representation
the Artin denominator is the Dedekind-zeta denominator
`1 - Nv^(-s)` at every prime. The Artin statement specializes to the
zeta Euler factors, as it must. -/
theorem hasArtinEulerFactors_trivial_apply {F : Type} [Field F]
    [NumberField F] [Algebra K F] [IsGalois K F]
    {D : FinitePrime K → ℂ → ℂ}
    (hD : HasArtinEulerFactors
      (Representation.trivial ℂ Gal(F/K) ℂ) D)
    (v : FinitePrime K) (s : ℂ) :
    D v s = 1 - (v.asIdeal.absNorm : ℂ) ^ (-s) := by
  obtain ⟨w, hw⟩ := hD.exists_prime v
  obtain ⟨g, hg⟩ := hD.exists_frobenius w
  obtain ⟨hh, hf⟩ := hD.formula v w hw g hg
  rw [hf s, det_trivial_inertiaInvariants v w g hh s]

/-- T11 non-vacuity, conditional on the ambient existence the
predicate bundles: given a prime above every `v` and an arithmetic
Frobenius at every `w`, the pair (trivial representation, zeta
denominators) satisfies `HasArtinEulerFactors`. The only
non-formula content of the predicate is those bundled fields. -/
theorem hasArtinEulerFactors_trivial_of_ambient {F : Type} [Field F]
    [NumberField F] [Algebra K F] [IsGalois K F]
    (hprime : ∀ v : FinitePrime K,
      ∃ w : FinitePrime F, w.asIdeal.LiesOver v.asIdeal)
    (hfrob : ∀ w : FinitePrime F,
      ∃ g : Gal(F/K), IsArithFrobAt (𝓞 K) g w.asIdeal) :
    HasArtinEulerFactors (Representation.trivial ℂ Gal(F/K) ℂ)
      (fun v s => 1 - (v.asIdeal.absNorm : ℂ) ^ (-s)) where
  exists_prime := hprime
  exists_frobenius := hfrob
  formula v w _ g _ :=
    ⟨fun x hx => by simpa using hx,
      fun s => (det_trivial_inertiaInvariants v w g _ s).symm⟩

/-- T12: the Euler denominators cannot vanish at an unomitted prime on
`Re s > 1`. If `D v s = 0` with `v ∉ S`, the Euler factor is
`(0 : ℂ)⁻¹ = 0` (junk value), the product is `0`, and `L s = 0`,
contradicting the `ne` field. The junk inverse is fenced by the
statement itself. -/
theorem isLFunction_denominator_ne_zero {D : FinitePrime K → ℂ → ℂ}
    {S : Finset (FinitePrime K)} {L : ℂ → ℂ}
    (hL : IsLFunction D S L) (v : FinitePrime K) (hv : v ∉ S)
    (s : ℂ) (hs : 1 < s.re) : D v s ≠ 0 := by
  intro hDv
  have hzero : HasProd (fun v => if v ∈ S then 1 else (D v s)⁻¹) 0 :=
    hasProd_zero_of_exists_eq_zero ⟨v, by simp [hv, hDv]⟩
  exact hL.ne s hs ((hL.euler s hs).unique hzero)

#print axioms isLFunction_unique_on_gt_one
#print axioms regularOffCriticalLine_zeros
#print axioms regularOffCriticalLine_one
#print axioms not_isLFunction_zero
#print axioms hasHeckeEulerFactors_unique
#print axioms hecke_character_uniformizer_indep
#print axioms hasHeckeEulerFactors_trivial_apply
#print axioms hasHeckeEulerFactors_trivial_of_uniformizers
#print axioms hasArtinEulerFactors_unique
#print axioms hasArtinEulerFactors_trivial_apply
#print axioms hasArtinEulerFactors_trivial_of_ambient
#print axioms isLFunction_denominator_ne_zero

end

end OAI.NumberTheory.ExtendedRiemannHypothesis
