# Audit note — OpenAI Extended Riemann Hypothesis, Hecke and Artin L-functions (Lean)

**Claim artifact:** OpenAI's Lean formalization in `openai/math` of the
Riemann Hypothesis, the Generalized Riemann Hypothesis for primitive
Dirichlet characters, the Extended Riemann Hypothesis for Dedekind zeta
functions, and existence-plus-strip-regularity statements for
finite-order Hecke L-functions and for Artin L-functions. The five
challenge theorems are `riemannHypothesis`,
`generalized_riemann_hypothesis`, `extended_riemann_hypothesis`,
`exists_heckeLFunction`, and `exists_artinLFunction`. This note audits
statement fidelity (M1) against the classical claims and records the
kernel/comparator attachment receipt reported by an independent
verifier. It does not re-run the full solution build and does not
human-read the proof.
**Pinned sources:** `openai/math`
`0a7d702ba75db81ba09de7600adeefcd637588c1`; toolchain
`leanprover/lean4:v4.34.1`; Mathlib
`d13f23b723b8a846827a245b89c10fc7d3f11612`. Andrew Sutherland's
verification page, https://math.mit.edu/~drew/erh/ , updated
2026-12-12 21:00 UTC, is the attachment receipt cited in the Receipt
section. Challenge files as held in this repo under
`incoming/erh-statement-tests/`: `ChallengeERH.lean` sha256
`871202bd1c397cdce9d8c8a1621c0d3e3414fc2abf8db4759e1e708ee209ef3d`,
`ChallengeHeckeArtin.lean` sha256
`a7c8beb0386687afb40244e7c6549b3a4fe1120a541c5e38199e9ece270f4ee8`.
Our statement tests: `StatementTests.lean` (T1-T4) sha256
`bc88521e1d410d90a0f8b6de27bee9ad11419706e4c5967344d6fbec47a8493d`,
`HeckeArtinTests.lean` (T5-T12) sha256 `38345f404220a16d4d151bcb3e984f8819f845ef217802c97a9c18f2b433317a`
(as fixed after run 7; run 6 compiled hash
`7e139438d2584c814de19fd22d9ce31a84c3eecb5d92d644e6b6d1f5e2f552bc`,
run 7 hash
`7e4e28579ad9ef196b75363219f64b851efca7ea9c496facdcb0828328545331`).
**Agent provenance:** Muse (Meta), model `Muse Spark 1.3`, run dates
2026-12-13 to 2026-12-14. Skills: Chokmah research engine
(objection-first) for the assessment, lean proof forge for the
statement tests. Second opinions: Hydrogen
(`google/gemini-4-hydrogen`, effort medium) on the assessment and on
this note, Haiku 5.5 (`anthropic/claude-haiku-5.5`, effort medium)
double-check; both adjudicated against the pinned sources below,
neither relayed raw.
**Boundaries:** no board claim, no PIN, nothing filed or posted
upstream. The 32-gate verdict lock (17 BREAK / 15 PASS) is untouched.
`M0` below is a proposed label (is there an independent source
statement to correspond to), not part of the adopted M1-M4 checklist
in `docs/harvest-loop.md`; it is flagged as proposed wherever used.

## Verdicts

- **V-A (kernel/comparator attachment): PASS, on Sutherland's
  receipt.** At the pin, the solution (1,081 modules, 199,784 lines)
  builds in a sandbox, the challenge files compile against pristine
  Mathlib with exactly the five challenge statements as sorry
  warnings, Mathlib is byte-identical, all five theorems depend on
  exactly `propext`, `Classical.choice`, `Quot.sound`, kernel replay
  covers 2,008 of 2,008 modules, and comparator exports are accepted
  by con-leche, con-ron, nanoda, and the Lean default and paranoid
  kernels. We cite this receipt; we did not re-run it. Our own
  machine receipt is narrower: the challenge definitions and our
  statement tests T1-T4 compiled on the dell-laptop runner (run
  49297101439, Receipt section).
- **V-B (statement fidelity, M1): PARTIAL.** RH is anchored in
  Mathlib's own `RiemannHypothesis`. GRH is anchored in Mathlib's
  `DirichletCharacter.LFunction` with one challenge-local predicate,
  `trivialZeros`. ERH, Hecke, and Artin rest on challenge-local
  definitions authored by the proving party (`IsDedekindZeta`,
  `ExtendedRiemannHypothesis`, `IsLFunction`, `HeckeCharacter`,
  `HasHeckeEulerFactors`, `HasArtinEulerFactors`,
  `RegularOffCriticalLine`). The statement tests below close the
  mechanical half of that gap (uniqueness of the denominator
  families, uniqueness of `L` on `Re s > 1` only, specialization
  to the zeta case, degenerate-witness rejection, and fencing of
  the Euler-factor junk value) and leave the reading half: whether these
  definitions say what the classical theorems say, for all number
  fields, characters, and representations, is a human judgment this
  note makes only in part. That residual is the PARTIAL.
- **Overall: PARTIAL, scoped.** Replayed by Sutherland, not
  refereed here. Attachment PASS on his cited receipt; fidelity
  PARTIAL with the open items named in M1 and M4.

## M1 — Statement correspondence

Per theorem, against the classical claim:

- **RH: PASS (anchored; Clay correspondence not checked here).**
  The challenge theorem is
  `riemannHypothesis : RiemannHypothesis`, Mathlib's definition, no
  local redefinition. M0 (proposed) is settled by Mathlib provenance.
  The residual M1 question, Mathlib's statement against Clay's, is a
  known-quantity check outside this note's scope.
- **GRH: PARTIAL, small residual.** Primitive Dirichlet character,
  Mathlib `LFunction`, zeros off the trivial zeros lie on the
  critical line. The only challenge-local predicate is
  `trivialZeros`, a three-way case split on `q = 1`, odd, even. T1
  pins the `q = 1` case to the negative even integers by `rfl`. The
  odd/even cases were read against the classical trivial zeros
  (negative odd integers for odd characters, non-positive even
  integers for even nontrivial characters) and match as written; no
  machine test beyond T1 is claimed for them. Note the statement
  quantifies over all zeros with no strip restriction, which is the
  classical shape given the trivial-zero exclusion.
- **ERH: PARTIAL.** `IsDedekindZeta K Z` says `Z` is differentiable
  on the complement of `{1}` and agrees with Mathlib's
  `NumberField.dedekindZeta K` series for `Re s > 1`;
  `ExtendedRiemannHypothesis K` quantifies over all such `Z` and
  puts every strip zero on the critical line. Two mechanical risks:
  vacuity (no `Z` exists, the universal is empty) and ambiguity
  (many `Z`, the statement is about the wrong one). T2 kills
  ambiguity: any two witnesses agree on the complement of `{1}`, by
  the identity theorem from agreement on `Re s > 1`. T4 kills
  vacuity conditionally: given an entire `g` with
  `g s = (s - 1) * dedekindZeta K s` for `Re s > 1`, the quotient
  `g s / (s - 1)` witnesses `IsDedekindZeta K`. The solution's own
  `dedekindZeta_criticalLine` supplies such a `g` with `g 1 ≠ 0` for
  every `K` at the pin (read at the pin, not re-proved here), so the
  quantifier is inhabited once the solution's continuation theorem
  is granted, which V-A's receipt covers. T3 checks specialization:
  ERH for the rationals plus a witness agreeing with `riemannZeta`
  off `1` implies the strip case of RH. What remains a reading
  judgment: the predicate alone does not even assert meromorphicity
  at `1` (an essential singularity there satisfies its regularity
  condition in isolation; only T2 plus the actual continuation
  rules that out), and it asserts no pole at `1`, no pole order,
  and no residue. For the zeros-on-the-line claim that
  omission weakens nothing (a holomorphic-at-`1` witness would still
  have its strip zeros constrained, and T2 says there is at most one
  witness), but a reader crediting "the Dedekind zeta function,
  continued" should know the pole is not in the statement.
- **Hecke: PARTIAL.** For every number field `K` (Type 0) and every
  `HeckeCharacter K` (continuous character of the ideles, trivial on
  principal ideles, finite order), there exists a denominator family
  `D` with `HasHeckeEulerFactors χ D`, and for every finite set `S`
  of primes there exists `L` with `IsLFunction D S L`, analytic in
  the open strip, and `RegularOffCriticalLine L`. Read against the
  classical claim: finite order is a real scope restriction
  (infinite-order Hecke characters, and the archimedean types that
  come with them, are outside the statement); at ramified primes
  `D v s = 1`, so the Euler factor is omitted there by convention,
  and `S` omits further factors, so `L` is an incomplete L-function
  whenever `S` is nonempty or ramification is present (with empty
  `S` and no ramification, nothing is omitted by these conventions).
  No compatibility between the witnesses `L` for different `S` is
  asserted; T5 pins `L` given `D` and `S` on `Re s > 1`, which is
  what makes the per-`S` existential non-slack there, but the
  finite-factor ratio between different `S` witnesses in the strip
  is not stated and would need the meromorphic identity theorem to
  recover. The existential over `D` is pinned by T7 (uniqueness) and
  T8 (given a denominator family, uniformizer independence at
  unramified primes is forced by the predicate's universal
  quantifier over uniformizers, not separately assumed). T9 specializes to the trivial character: the denominator
  is `1 - Nv^(-s)` at every prime, the Dedekind-zeta factor, and the
  pair (trivial character, zeta denominators) satisfies the
  predicate given uniformizer existence, so the predicate is
  inhabited at the zeta case. What no test here shows: a nontrivial
  character witness, or that `IsUnramifiedAt` (trivial on local
  units, via `ideleSingle`) matches the classical unramified
  condition at every prime. That is reading, recorded as open.
- **Artin: PARTIAL.** For Galois `F/K`, finite-dimensional complex
  `V`, and any representation `ρ` of `Gal(F/K)`, there exists `D`
  with `HasArtinEulerFactors ρ D` (determinant of
  `1 - Nv^(-s)` times Frobenius restricted to inertia invariants, for
  every prime above `v` and every arithmetic Frobenius), and for
  every finite `S` an `L` with `IsLFunction D S L` and
  `RegularOffCriticalLine L`. Two scope notes a reader must not
  miss. First, unlike Hecke, there is no analyticity conclusion in
  the strip: `RegularOffCriticalLine` excludes zeros and poles off
  the critical line and says nothing on the line, so a pole on the
  critical line is permitted by the statement. That is weaker than
  holomorphy (the classical Artin holomorphy conjecture, open in
  general) and matches a zeros-and-poles-on-the-line claim only.
  Second, `HasArtinEulerFactors` itself carries no
  finite-dimensionality hypothesis on `V`; the headline theorem
  adds `[FiniteDimensional ℂ V]`, and outside that hypothesis
  `LinearMap.det` on a non-finite module is the junk value `1`, so
  the predicate alone, read without the theorem's instance, would
  pin `D` to `1` in infinite dimension. Inside the theorem the
  instance fences this. T10 pins `D` given `ρ` (same prime, same
  Frobenius; the invariance proof is proof-irrelevant). T11
  specializes to the trivial one-dimensional representation:
  inertia invariants are all of `ℂ`, Frobenius acts as the identity,
  and `D v s = 1 - Nv^(-s)`, the zeta factor. T6 shows
  `RegularOffCriticalLine` carries the strip zeros-on-the-line
  component of the conclusion, and its mutant control shows the constant `1`
  satisfies it: the binding content is the conjunction with
  `IsLFunction`, never the regularity predicate alone. Open, as
  with Hecke: no nontrivial representation witness is exhibited
  here, and the inertia-invariants/Frobenius formula matching the
  classical Artin factor at ramified primes is reading, not machine
  evidence.

Statement tests, recorded per probe (ST vocabulary from
`docs/harvest-loop.md`; probes supply machine evidence to M1 and
never upgrade a verdict):

- ST-1(a) satisfying: T9 (trivial Hecke character exists;
  predicate inhabited at the zeta denominators, conditional on the
  bundled uniformizer existence), T11 (Artin predicate inhabited at
  the trivial representation and zeta denominators, conditional on
  the bundled prime/Frobenius existence), T4 (ERH witness
  inhabited, conditional on the solution's continuation). Nontrivial character
  and representation witnesses: UNWITNESSED here, a finding, not a
  cap; the solution's construction is the existence proof V-A
  covers.
- ST-1(b) escaping / mutant rejection: T6 controls (constant `0`
  is not an `IsLFunction` for any `D`, `S`; constant `1` satisfies
  `RegularOffCriticalLine`, naming where the binding content sits).
- ST-2 non-trivial witness: the zeta specializations T3, T9, T11
  are the non-degenerate known cases; the trivial character and
  trivial representation are degenerate as characters/representations
  but non-degenerate as L-functions (they recover Dedekind zeta
  factors), which is the axis the claim lives on.
- ST-3 hypothesis reference: N-A, no proof of ours under audit; the
  solution proof was not human-read, except the statement of
  `dedekindZeta_criticalLine` read at the pin for T4's antecedent.
- ST-4 junk values: `dedekindZeta` junk value `0` off `Re s > 1`
  (fenced by quantifying over continuations, T2/T4); `(0 : ℂ)⁻¹ = 0`
  in the Euler factor (fenced by the `ne` field, T12: denominators
  at unomitted primes cannot vanish on `Re s > 1`);
  `LinearMap.det = 1` off finite dimension (fenced by the headline
  theorem's `[FiniteDimensional ℂ V]` instance, not by the
  predicate). Boundary probe for the det junk: not run; the fence
  is syntactic and recorded here.
- ST-5 conditional antecedent: T4's antecedent (entire continuation
  `g`) is the solution's own theorem at the pin, covered by V-A's
  comparator receipt; graded PROVED on that receipt, not on our
  build.
- ST-6 mutant rejection: NOT-RUN as a pinned mutant menu. The T6
  constant-`0` / constant-`1` pair is degenerate-witness evidence
  under ST-1(b), not ST-6 mutants; it is recorded there and caps
  nothing beyond the PARTIAL already recorded.

T1-T4 status: PASS on the runner (Receipt). T5-T12 status:
PASS on the runner, run 8 (Receipt), after GAP runs 6-7. Run 6 (Receipt) compiled the
Hecke/Artin leg with exit 1: seven of the twelve printed theorems
clean on the classical three axioms, five sorryAx-contaminated by
test-file errors (missing `noncomputable section` for three
definitions, `sub_left_injective` for the subtraction-cancellation
step, two `simp` calls that did not discharge the unramified `if`,
an unknown `Module.finrank_top`, a redundant `Subtype.ext`, and a
`sub_smul` rewrite in the wrong direction). Run 7 fixed all but
the cancellation step (`sub_left_inj` is the `a - b = c - b` form;
the goal needs `1 - a = 1 - b`): eleven of twelve clean, T8 alone
sorryAx. The header hash replaces that step with
`linear_combination -h`, and run 8 compiled it clean: all twelve
printed theorems on exactly the classical three axioms, no
sorryAx. The definitions under test were untouched throughout;
every error was in our proof scripts. This note's M1 mechanical
closure rests on T1-T12 as printed clean in runs 5 and 8.

## M2 — Argument correspondence

Not audited. The solution proof was not human-read (the statement
of `dedekindZeta_criticalLine` was read at the pin, for T4 only).
Whether the proof follows a classical
argument, repairs one, or proves the statements by an independent
route is not determined here; the proof was not human-read and no
source paper's argument was compared. Label: independent proof of
the formalized statements, route unknown. Any credit claim of the
form "formalization of the classical proof" is outside this note's
evidence. This is a GAP in coverage, recorded, and one reason the
overall grade is PARTIAL rather than PASS.

## M3 — Credit honesty

Sutherland's page is explicit about its own scope: the statements
checked are OpenAI's challenge files, and whether they say what the
papers claim is a separate question not settled by those checks.
That caveat is accurate and this note relies on it. The attachment
receipt credits exactly five theorems at the pin on the classical
three axioms; it does not credit statement fidelity, and neither
does this note beyond the M1 reading and tests above. OpenAI's own
public claims about the result were not audited here. In the challenge copies held here, our run 5 compile found exactly
the expected sorry warnings, three plus two, the challenge
statements themselves; axiom and scope-divergence credit rests on
Sutherland's receipt, not on an independent check here.

## M4 — Fine-print assumption inventory

- **Self-authored definitions (M0, proposed).** ERH/Hecke/Artin
  predicates are challenge-local. If they diverge from the classical
  definitions, V-A survives as attachment and V-B evaporates; every
  downstream "ERH proved" reading inherits this. Tag:
  risk-inducing, mitigated in part by T2/T4/T5/T7/T10 uniqueness and
  T3/T9/T11 specialization.
- **Bundled ambient existence.** `HasHeckeEulerFactors` bundles
  uniformizer existence at every prime; `HasArtinEulerFactors`
  bundles a prime above every `v` and an arithmetic Frobenius at
  every `w`. These are true ambient facts, but they sit inside the
  predicates, so "exists `D`" also asserts them. If any failed, the
  headline would be false for reasons unrelated to L-functions.
  Tag: convenience-only, recorded.
- **Finite order (Hecke).** Scope restriction against the full
  classical Hecke GRH. Downstream readings must carry "finite-order"
  or overclaim. Tag: risk-inducing for credit, faithful as stated.
- **Incomplete L-functions.** Ramified factors omitted in Hecke by
  the `D = 1` convention; arbitrary finite `S` omitted in both.
  Zeros of the complete L-function at omitted factors are outside
  the statement. Tag: source-faithful convention, recorded.
- **Artin poles on the line.** Permitted by
  `RegularOffCriticalLine`; holomorphy is not claimed. Tag:
  weaker than holomorphy, faithful to a zeros/poles claim.
- **No pole assertion in ERH.** `IsDedekindZeta` does not assert a
  pole at `1`, its order, or its residue. Tag: convenience-only for
  the zeros claim, recorded.
- **Universe and instance fences.** Hecke/Artin quantify over
  Type 0 fields and representations; ERH over Type*. Artin
  finite-dimensionality is an instance on the theorem, not the
  predicate (det junk value above). Tag: convenience-only inside
  the headlines.
- **Trusted base.** Lean kernel and Mathlib at the pin for V-A
  (Sutherland's replay additionally trusts con-leche, con-ron, and
  nanoda as independent kernels); our T1-T4 receipt trusts the
  standard kernel on the dell-laptop runner. Dangling check: the
  conjunction of assumptions is satisfiable, witnessed at the zeta
  case by T4/T9/T11 conditional on the solution's continuation and
  the bundled ambient existence.

BB6 non-vacuity vectors: scope is closed invariant systems or
agent-rewritten statements; these statements are agent-authored, so
the vectors are recorded. A (satisfiable hypotheses): conditional PASS at the
zeta case, T4/T9/T11 under the conditions named above, not an
unconditional inhabitation. B (non-empty invariants),
C (blank-tape reachability), D (parameter coverage), E (rule proof
integrity): N-A, no macro-step rules or pattern set exists in this
claim; the statement-test probes above are the applicable
non-vacuity evidence.

## ReplayGate

Sutherland's page as submitted is not an audit note: no M1-M4
headings, no verdict line; ReplayGate form check fails it or does
not apply. Wrapped in a note with headings, pins, and a verdict
line, as here, it passes form cleanly while M1 for ERH/Hecke/Artin
binds to OpenAI's own challenge files. That is the known Surface-A
limit, live instance: attachment PASS, fidelity untouched by the
form check. ReplayGate says nothing about M0 (proposed), because M0
is not in its contract. This note is the wrapping, with the fidelity
gap graded PARTIAL inside it rather than waved through.

## Second opinions, adjudicated

Hydrogen (objection-first, on this note and the test file): UPHOLD
WITH REPAIRS. All five objections accepted and applied: `L`
uniqueness qualified to `Re s > 1`; T11 satisfiability repaired by
adding the conditional construction
`hasArtinEulerFactors_trivial_of_ambient` rather than deleting the
claim; ERH essential-singularity phrasing; ST-6 recorded NOT-RUN
with the constant pair moved to ST-1(b); T8 made conditional in
words. Haiku 5.5 double-check (note only; two earlier calls
truncated in reasoning and produced no text, recorded here so the
receipt is honest): nine items, wording repairs applied for seven;
two not taken as downgrades, attachment PASS and RH PASS
(anchored), both retained with their scope labels made explicit
(cited receipt, Clay correspondence unchecked), because the grade
scale in this repo grades the scoped claim, and the scope is now
in the grade line itself. Neither model's text is relayed as
evidence; every repair was checked against the pinned definitions.

## Receipt

- Attachment (cited, not re-run): Sutherland page updated
  2026-12-12 21:00 UTC at the pin above; 1,081 modules, 199,784
  lines; sandboxed build pass; challenge files against pristine
  Mathlib, five sorry warnings, the challenge statements; Mathlib
  byte-identical; print axioms five of five on exactly `propext`,
  `Classical.choice`, `Quot.sound`; leanchecker and lean4lean
  replay 2,008 of 2,008 modules (1,081 ERH plus 927 abc built
  alongside); comparator exports accepted by con-leche, con-ron,
  nanoda, Lean default and paranoid kernels.
- Statement tests T1-T4 (ours): workflow `erh-statement-tests` run
  49297101439, fragile-proof-audit main `7e1cf43`, dell-laptop lane
  (`[self-hosted, laptop]`), 2026-12-14. Legs
  `setup=0 challengeERH=0 challengeHeckeArtin=0 statementTests=0`;
  expected sorry warnings three plus two, the challenge statements;
  T1 `trivialZeros_one`, T2 `isDedekindZeta_unique`, T3
  `erh_rat_imp_rh_strip`, T4 `isDedekindZeta_of_continuation` each
  on exactly the classical three axioms, no sorryAx. Runs 1-4 of
  the workflow were GAP on harness and test-file errors,
  post-mortemed in the workflow history; the FM9 exit-capture catch
  landed at `a8da720` before run 5.
- Statement tests T5-T12 (ours): run 6 GAP. Prepared 2026-12-14
  in `HeckeArtinTests.lean`, workflow leg added with per-leg exit
  file and `if: always()` verdict, pre-dispatch gate PASS. Local VM
  compile attempt timed out at 900 s, empty log, no verdict claimed
  from it. Run 6, GitHub run `49304007274`, main `28b1019`,
  dell-laptop, 2026-12-14: gate success, forge success (the verdict
  step is report-only), legs
  `setup=0 challengeERH=0 challengeHeckeArtin=0 statementTests=0
  heckeArtinTests=1`, `VERDICT: GAP`. Evidence artifact
  `erh-compile-evidence` sha256
  `9076c595a2ed63789b9ce2b8ffbf060b4ceafac0f5a5295e75fdfefa6c38ced2`,
  downloaded and read directly. Clean on exactly the classical
  three axioms: T5, T6 and its two controls, T7, T10, T12.
  sorryAx-contaminated by the test-file errors listed under M1:
  T8, T9 (both theorems), T11 (both theorems). Run 7, GitHub run
  `49326739213`, main `977d376`, dell-laptop, 2026-12-14, at the
  user's tap: same legs, `heckeArtinTests=1`, `VERDICT: GAP`;
  evidence artifact sha256
  `ff299675742f9d933d25c54dd3e6becd1742d17112e21228265b0bb5eb1d9e65`,
  downloaded and read directly. Eleven of twelve printed theorems
  clean on exactly the classical three axioms; T8 alone sorryAx,
  on the one remaining cancellation error. Run 8, GitHub run
  `49328580897`, main `a71e005`, dell-laptop, 2026-12-14, at the
  user's tap: legs
  `setup=0 challengeERH=0 challengeHeckeArtin=0 statementTests=0
  heckeArtinTests=0`, `VERDICT: PASS`; evidence artifact sha256
  `f0305cc232b4b86d6c83e29070f2e1bf5cea3dbc2cf86f4bf5e487d38b65ebe2`,
  downloaded and read directly, digest matching the API record.
  All sixteen printed theorems (T1-T4, T5-T12 with controls) on
  exactly the classical three axioms, no sorryAx; sorry warnings
  only the five challenge statements, plus two `if_pos`
  deprecation warnings in our file.
- Hash pins: challenge files and test files as in the header.
  Toolchain `leanprover/lean4:v4.34.1`, Mathlib
  `d13f23b723b8a846827a245b89c10fc7d3f11612`, both asserted in the
  workflow before compilation.

Closing verdict: PARTIAL. Attachment PASS on Sutherland's cited
receipt, not re-run here;
statement fidelity PARTIAL, mechanical half closed by T1-T12
(runs 5 and 8), reading half open at nontrivial characters and
representations; M2 not audited. The 32-gate verdict lock is
untouched (17 BREAK / 15 PASS).

**Verdict: PARTIAL**
