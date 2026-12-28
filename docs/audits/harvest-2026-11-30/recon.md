# Harvest recon — 2026-11-30

**Harvest window:** 2026-11-23..2026-11-30 · **Source:** weekly harvest scan 2026-11-30 -- three parallel sweeps: (a) arXiv math.CO/math.NT (300 CO + 200 NT API entries screened, submissions 2026-11-21..27); (b) arXiv math.PR/math.NA/cs.DM/cs.SC (188 PR + 150 NA + 40 DM + 7 SC screened, submissions through 2026-11-27); (c) math blogs, public GitHub repos, HexagonMath deposits and Zenodo records. Flood week: the Nov 23-24 Anthropic/OpenAI lab drops dominate (six of the ten ranked claims). Top code links spot-verified live by the parent: openai/math public at commit 3344da59 (730 manuscripts / 375 families, lean/ + preprints/, README: "raw research data... Some of the unformalized results could have issues"), arXiv:2611.36662 abs page (submitted Nov 26, M_{m+1} > M_m for m >= 25), arXiv:2611.34855 abs page (submitted Nov 25, GPT-6 collaboration, N(18)=57, N(19)=72, N(20)=90). Registered candidate toric-code-lean-device-model: trigger checked (arXiv:2611.03329 still v1 only, no ancillary files, no repo link) -- not fired, stays WAITING, silent in delivery. Coverage caveats: Nov 28-29 weekend submissions not yet announced/indexed at sweep time (mail lands Mon Nov 30 ~20:00 ET) -- unswept, not empty; Hexagon discovery search-index based (catalog 1,969 works; Nov 24-29 deposits beyond those found may exist); Zenodo record pages returned 403 for 24289727, 24532266, 24503870 (listing-level only, not retried per runtime instruction); gitlab.com policy-blocked, Girsanov Lean repo still unresolvable. Near-misses failing public inputs: 2611.37544 (mu(pi) <= 6.0446, Lean claimed, no ancillary files, no repo link -- promote immediately if a Lean link surfaces), 2611.32049 (learned-index Lean library PLAStochastic, 2,682 modules, no repo URL anywhere, no ancillary files), 2611.36813 (inf-sup constant bounds, repo xfliu/lbb3d-verified returns 404), 2611.36932 (Apollonian gasket dimension to 259 digits, no code), 2611.36858 (Tarpey quantizer, no code), 2611.32819 (chemical recurrence via Lyapunov, no code), 2611.32090 (Spielman-Teng smallest singular value, no code), 2611.31155 (62,029 rank-23 3x3 matmul schemes, dataset link not found), 2611.00994v1/v2 Hexagon (Liu noncommutative permanent border bounds, no public code/Lean), Zenodo 24414180 (Chvatal-Sankoff gamma_2 <= 0.821963, headline h=13 certificate NOT archived -- 1.33 TB state list + 663 GB vector, only regeneration commands + checksums), 2611.05514 (re-checked, still no code), 2611.16043 (Girsanov-Wasserstein, GitLab blocked). Cut by the 10-cap: bss-permanent-separations (Everett/Mithal, Lean 4.36.0, every separation conditional on Anthropic's PermLowerBound as explicit hypothesis), entropy-photon-number-no-energy (Hexagon 2611.00882v1, Shunia, Lean 4.34.1, author: "outside my area of expertise"), kortchemski-gw-speed-monotonicity (Hexagon 2611.00820v1, full-interval decrease + Lean + Palomar PALOMAR-2026-11-22-000010, Nov 21 pre-window carryover from the unassessed cascade), erdos-196-negative (Hexagon 2611.00785v1, no monotone four-term AP permutation, JSP-000185 TeX edition, Nov 21 pre-window carryover), distributive-lattices-160 (arXiv:2611.37094, count to 160 elements, previous record 60, full ancillary bundle, ranked top 10 by both sweeps A and B), antichain-limit-shape-lean (arXiv:2611.30371, Lean 4.24.0, 169 modules, 3,151 theorems, audit passed 2026-11-19), jacobi-polynomials-arithmetic (arXiv:2611.35364, Mahlburg-Ono + Cullinan-Hajir conjectures, AxiomProver found two missing hypotheses), ternary-cap-set-lambda (arXiv:2611.30110, Lambda > 2.22920646813, certificate + verifier), chromatic-plane-polygon-norm (arXiv:2611.35035, chi >= 5 for 2n-gon norms 2n = 14..24, DRAT/LRAT + Lean at Zenodo 24458454/24458031), kimberling-complementary-equations (arXiv:2611.36931, Walnut automata + certificates), d-dimensional-partitions (arXiv:2611.34737, exact p_d(n) to weights 100/50/45/40/35), gauss-group-function-lean (arXiv:2611.36760, Lean v4.20.0, ~8 files, 65 headline declarations), log-a-irrationality-lean (arXiv:2611.35134, mu(log a) <= r(a)+2, 15 Lean files as ancillary), trifferent-codes (arXiv:2611.33212, T(n) = Omega(1.162579^n), entropy-cell JSONs + replay scripts), extension-complexity-cartesian (arXiv:2611.33631, disproves Grande-Padrol-Sanyal additivity, exact-79 claim), fullerenes-vii-unranking (arXiv:2611.34434, arithmetic unranking, 60+ ancillary files), hmc-mixing-lean (arXiv:2611.32322, square-root condition-number bound, Lean 4.34.0-rc2, 797 declarations), berry-esseen-dependency-graphs (arXiv:2611.36519, Lean 4.24.0 + ancillary), honest-ci-causal-discovery (arXiv:2611.30256, frozen LP dual witness JSON + SHA-256), openai-fourier-multiplication-log-exponents (openai/math family 379 siblings, partial Lean), chromatic-cochromatic-gap / romanoff-upper-density / pte-2adic-n13-n15 / mub-c6-no-fourier-vanishing / collatz-syracuse-holomorphic (still eligible from 2026-11-23 cut list, not re-verified). Out-of-window flags: Hexagon 2611.00333 (LRX diameter, Lean + Palomar, Nov 11-12), 2611.10961 (Grothendieck/Korenblum, Nov 7), hubbard-spectral-moments-lean (arXiv:2611.19929, repo stated, not live-verified), 2611.37666 (twin-width triangulations, autoformalized Lean on laxarchive.org, link unverified), Sidebottom 55-addition rank-23 3x3 matmul (arXiv:2610.27451, Oct 2026). · **Harvest sha256:** `aa1e5382847e29ee97b4796d19f9081def4629d1bd1f1b79890a71690f57dbe0`

Generated by the harvest loop (`scripts/harvest-loop/recon.py`): identifier verification, inputs inventory, fragility scoring, attack-lane suggestion. No code cloned, nothing run. Deep gates wait for a target pick. The verdict lock is untouched.

## Verification ledger

| # | Claim | Paper | OpenAlex (axis 2) | Code |
|---|---|---|---|---|
| 1 | Matrix multiplication exponent omega = 9/4 exactly (OpenAI) | URL-RESOLVED | NOT-APPLICABLE | PUBLIC openai/math@3344da5 (53643 lean files) |
| 2 | Polynomial Hirsch conjecture is false (OpenAI) | URL-RESOLVED | NOT-APPLICABLE | PUBLIC openai/math@3344da5 (53549 lean files) |
| 3 | Deterministic strongly polynomial linear programming, answering Smale's 9th problem (OpenAI) | URL-RESOLVED | NOT-APPLICABLE | PUBLIC openai/math@3344da5 (53549 lean files) |
| 4 | Strict hierarchy VF strictly contained in VBP strictly contained in VP strictly contained in VNP over every field (OpenAI) | URL-RESOLVED | NOT-APPLICABLE | PUBLIC openai/math@3344da5 (53549 lean files) |
| 5 | Erdos-Rado fixed-petal sunflower conjecture (OpenAI) | URL-RESOLVED | NOT-APPLICABLE | PUBLIC openai/math@3344da5 (53549 lean files) |
| 6 | VP != VNP over every field (Anthropic/Claude, Lean formalization) | URL-BLOCKED | NOT-APPLICABLE | PUBLIC anthropics/formal-math@db8472e (2136 lean files) |
| 7 | Maximum numbers of real equiangular lines N(18)=57, N(19)=72, N(20)=90 (Djaljapayan-Liao-Yu, GPT-6 collaboration) | VERIFIED (2611.34855) | AGREE | PUBLIC Wideep886/Equiangular_Lines_Maxima@9277bb1 (0 lean files) |
| 8 | Diffusivity and time constant for slightly supercritical percolation in high dimensions (Gu-Hutchcroft-Li, Lean; Biskup 2011 conjecture) | VERIFIED (2611.30115) | AGREE | PUBLIC tomhutchcroft/near-critical-diffusivity@c820fea (1330 lean files) |
| 9 | Shape function of planar directed last-passage percolation is differentiable (Janjigian-Rassoul-Agha-Seppalainen, Lean) | VERIFIED (2611.33433) | AGREE | PUBLIC cjanjigi/LPP@f4ce214 (1365 lean files) |
| 10 | Strict monotonicity of the largest absolute coefficient of (q;q)_m for m >= 25 (Berkovich-Uncu, Lean) | VERIFIED (2611.36662) | ABSENT | PUBLIC akuncu/MaxCoeff@a7cce47 (15 lean files) |

## Ranked queue

1. **Matrix multiplication exponent omega = 9/4 exactly (OpenAI)** — fragility 6
2. **Polynomial Hirsch conjecture is false (OpenAI)** — fragility 6
3. **Deterministic strongly polynomial linear programming, answering Smale's 9th problem (OpenAI)** — fragility 6
4. **Strict hierarchy VF strictly contained in VBP strictly contained in VP strictly contained in VNP over every field (OpenAI)** — fragility 6
5. **Erdos-Rado fixed-petal sunflower conjecture (OpenAI)** — fragility 4
6. **VP != VNP over every field (Anthropic/Claude, Lean formalization)** — fragility 3
7. **Maximum numbers of real equiangular lines N(18)=57, N(19)=72, N(20)=90 (Djaljapayan-Liao-Yu, GPT-6 collaboration)** — fragility 2
8. **Diffusivity and time constant for slightly supercritical percolation in high dimensions (Gu-Hutchcroft-Li, Lean; Biskup 2011 conjecture)** — fragility 1
9. **Shape function of planar directed last-passage percolation is differentiable (Janjigian-Rassoul-Agha-Seppalainen, Lean)** — fragility 0
10. **Strict monotonicity of the largest absolute coefficient of (q;q)_m for m >= 25 (Berkovich-Uncu, Lean)** — fragility -1

## Card 1: Matrix multiplication exponent omega = 9/4 exactly (OpenAI)

**Claim:** Over every field, omega = 9/4: every formal arithmetic circuit for n x n multiplication needs at least ceil(n^(9/4)/2) nonscalar multiplication/division gates, the first lower bound above 2 ever.
**Harvest id:** `openai-matmul-omega-94`

**Paper.** status=URL-RESOLVED
- https://github.com/openai/math
- non-arXiv URL reachable (content not checked)

**Code/data.** status=PUBLIC
- repo: https://github.com/openai/math (branch `main`, pushed 2026-11-25)
- HEAD: `3344da59991ed94f9ba711217b29c1d760badfa6` (2026-11-25)
- Lean files: 53643 (tree truncated — lower bound) · lakefile: not found · toolchain: not pinned
- code note: Lean proves omega = 9/4 only for division-free circuits; the paper's per-size ceil(n^(9/4)/2) bound is unformalized; no named expert review as of Nov 25; upper bound half was already independently re-proved, lower bound is the untested half. Repo README frames the manuscripts as "raw research data" and warns "Some of the unformalized results could have issues."
- inputs: 111-page paper + Lean formalization in openai/math (family 379, manuscript dated Nov 24, merged commit 3344da59 Nov 25); repo-level lean-toolchain pin not established from sources read (recon to probe); an independent rebuild of the sibling sunflower theorem used Lean v4.34.1. Recorded as declarations for the formalization coverage inventory + LeanExplore probe query.

**Fragility.** score=6 · signals: `ai_generated`, `released_under_pressure`, `formal_subset_of_claim`
- +1: Lean files present, no lean-toolchain pin found

**Suggested lanes (heuristic, confirm on pick):** type G — logical-gap exposure (formalized subset vs headline); type A — scalar gate (quantitative bound)

**Formalization coverage (Lean; API metadata only — nothing cloned or run).**
- inventory: 53643 .lean files · lakefile: not found · toolchain: not pinned
- LeanExplore probe (post-pick; remote API is public and keyless — LeanExplore retired API keys, no account needed; or use the website): `leanexplore search "Matrix multiplication exponent omega = 9/4 exactly (OpenAI). Over every field, omega = 9/4: every formal arithmetic circuit for n x n multiplication needs at least ceil(n^(9/4)/2) " --package Mathlib` — checks whether the formalized statement or its key lemmas already exist in Mathlib; feeds the statement-fidelity checklist (four modes, docs/harvest-loop.md).

## Card 2: Polynomial Hirsch conjecture is false (OpenAI)

**Claim:** Bounded simple rational polytopes with n facets and dimension n^o(1) have graph diameter growing faster than every fixed power of n, refuting the polynomial Hirsch conjecture.
**Harvest id:** `openai-polynomial-hirsch`

**Paper.** status=URL-RESOLVED
- https://github.com/openai/math
- non-arXiv URL reachable (content not checked)

**Code/data.** status=PUBLIC
- repo: https://github.com/openai/math (branch `main`, pushed 2026-11-25)
- HEAD: `3344da59991ed94f9ba711217b29c1d760badfa6` (2026-11-25)
- Lean files: 53549 (tree truncated — lower bound) · lakefile: not found · toolchain: not pinned
- code note: No human check; Kalai (Nov 28) notes the disproof does not rule out a strongly polynomial vertex-following algorithm, so the headline ("no polynomial pivot rule") needs care; Lean scope is the bounded simple rational polytope case.
- inputs: Manuscript + Lean proof of the polytope-diameter theorems in openai/math (family 380, Nov 24, merged commit 3344da59 Nov 25); toolchain pin not established (recon to probe). Recorded as declarations for the formalization coverage inventory + LeanExplore probe query.

**Fragility.** score=6 · signals: `ai_generated`, `released_under_pressure`, `formal_subset_of_claim`
- +1: Lean files present, no lean-toolchain pin found

**Suggested lanes (heuristic, confirm on pick):** type G — logical-gap exposure (formalized subset vs headline); type E — CAS-transcript replay (exact rational object); type F — counterexample search (conjecture kill); type A — scalar gate (quantitative bound)

**Formalization coverage (Lean; API metadata only — nothing cloned or run).**
- inventory: 53549 .lean files · lakefile: not found · toolchain: not pinned
- LeanExplore probe (post-pick; remote API is public and keyless — LeanExplore retired API keys, no account needed; or use the website): `leanexplore search "Polynomial Hirsch conjecture is false (OpenAI). Bounded simple rational polytopes with n facets and dimension n^o(1) have graph diameter growing faster than every fixed power of n," --package Mathlib` — checks whether the formalized statement or its key lemmas already exist in Mathlib; feeds the statement-fidelity checklist (four modes, docs/harvest-loop.md).

## Card 3: Deterministic strongly polynomial linear programming, answering Smale's 9th problem (OpenAI)

**Claim:** A deterministic strongly polynomial algorithm for linear programming (step count polynomial in dimensions only, independent of bit-length L), plus the same for stochastic zero-sum games with perfect information.
**Harvest id:** `openai-smale-lp`

**Paper.** status=URL-RESOLVED
- https://github.com/openai/math
- non-arXiv URL reachable (content not checked)

**Code/data.** status=PUBLIC
- repo: https://github.com/openai/math (branch `main`, pushed 2026-11-25)
- HEAD: `3344da59991ed94f9ba711217b29c1d760badfa6` (2026-11-25)
- Lean files: 53549 (tree truncated — lower bound) · lakefile: not found · toolchain: not pinned
- code note: Lean proves only the rational-input case ("Rational linear programming is solvable in strongly polynomial time"); the real-coefficient case Smale's problem asks about is paper-only; no expert assessment found.
- inputs: Two manuscripts (58 + 57 pp.) + Lean formalization of the rational case in openai/math (family 380, Nov 24, merged commit 3344da59 Nov 25); toolchain pin not established (recon to probe). Recorded as declarations for the formalization coverage inventory + LeanExplore probe query.

**Fragility.** score=6 · signals: `ai_generated`, `released_under_pressure`, `formal_subset_of_claim`
- +1: Lean files present, no lean-toolchain pin found

**Suggested lanes (heuristic, confirm on pick):** type G — logical-gap exposure (formalized subset vs headline); type E — CAS-transcript replay (exact rational object); type A — scalar gate (quantitative bound)

**Formalization coverage (Lean; API metadata only — nothing cloned or run).**
- inventory: 53549 .lean files · lakefile: not found · toolchain: not pinned
- LeanExplore probe (post-pick; remote API is public and keyless — LeanExplore retired API keys, no account needed; or use the website): `leanexplore search "Deterministic strongly polynomial linear programming, answering Smale's 9th problem (OpenAI). A deterministic strongly polynomial algorithm for linear programming (step count polyn" --package Mathlib` — checks whether the formalized statement or its key lemmas already exist in Mathlib; feeds the statement-fidelity checklist (four modes, docs/harvest-loop.md).

## Card 4: Strict hierarchy VF strictly contained in VBP strictly contained in VP strictly contained in VNP over every field (OpenAI)

**Claim:** Strict hierarchy of Valiant's classes over every field via a grid state-sum witness in VNP needing n^Omega((log n)^(1/12)) circuits, plus exp(c (log N)^2 / (log log N)^2) lower bounds for Hamiltonian cycle/permanent; subsumes OpenAI's Nov 23 VP != VNP manuscript.
**Harvest id:** `openai-vp-vnp-hierarchy`

**Paper.** status=URL-RESOLVED
- https://github.com/openai/math
- non-arXiv URL reachable (content not checked)

**Code/data.** status=PUBLIC
- repo: https://github.com/openai/math (branch `main`, pushed 2026-11-25)
- HEAD: `3344da59991ed94f9ba711217b29c1d760badfa6` (2026-11-25)
- Lean files: 53549 (tree truncated — lower bound) · lakefile: not found · toolchain: not pinned
- code note: Distinct witness/argument from Anthropic's VP != VNP claim above (precedent: dual ETH ranking Oct 27), but same repo/family as the other OpenAI claims this week; Lean proves the exact separations while the explicit n^Omega((log n)^(1/12)) and exp bounds remain unformalized; no human check.
- inputs: Lean formalization of the three exact separations in openai/math (family 379, seven manuscripts, Nov 24, merged commit 3344da59 Nov 25; lean/docs/379.md scope note); toolchain pin not established (recon to probe). Recorded as declarations for the formalization coverage inventory + LeanExplore probe query.

**Fragility.** score=6 · signals: `ai_generated`, `released_under_pressure`, `formal_subset_of_claim`
- +1: Lean files present, no lean-toolchain pin found

**Suggested lanes (heuristic, confirm on pick):** type G — logical-gap exposure (formalized subset vs headline); type A — scalar gate (quantitative bound)

**Formalization coverage (Lean; API metadata only — nothing cloned or run).**
- inventory: 53549 .lean files · lakefile: not found · toolchain: not pinned
- LeanExplore probe (post-pick; remote API is public and keyless — LeanExplore retired API keys, no account needed; or use the website): `leanexplore search "Strict hierarchy VF strictly contained in VBP strictly contained in VP strictly contained in VNP over every field (OpenAI). Strict hierarchy of Valiant's classes over every field v" --package Mathlib` — checks whether the formalized statement or its key lemmas already exist in Mathlib; feeds the statement-fidelity checklist (four modes, docs/harvest-loop.md).

## Card 5: Erdos-Rado fixed-petal sunflower conjecture (OpenAI)

**Claim:** For every r >= 3 there is a base B_r such that any family of > B_r^k distinct sets of size <= k contains an r-sunflower (log B_r = O((log r)^4 (log log 2r)^(5/2))).
**Harvest id:** `openai-sunflower-erdos-rado`

**Paper.** status=URL-RESOLVED
- https://github.com/openai/math
- non-arXiv URL reachable (content not checked)

**Code/data.** status=PUBLIC
- repo: https://github.com/openai/math (branch `main`, pushed 2026-11-25)
- HEAD: `3344da59991ed94f9ba711217b29c1d760badfa6` (2026-11-25)
- Lean files: 53549 (tree truncated — lower bound) · lakefile: not found · toolchain: not pinned
- code note: Lean proves only the qualitative existence of some C_r (theorem OAI.Combinatorics.Sunflower.erdosRadoSunflower); the paper's explicit quantitative base is unformalized; Comparator config has nanoda disabled; no human expert has checked the 36-page proof. Gowers shared it as "a resolution of the Erdos-Rado sunflowers conjecture" without a verdict.
- inputs: Lean formalization + Comparator challenge Sunflower.lean in openai/math (family 379, manuscript dated Nov 24, merged commit 3344da59 Nov 25); independently rebuilt from source by erdosproblemaday: 7,315 modules, all exit 0, Lean v4.34.1, Mathlib d13f23b7, ~348 CPU-hours. Recorded as declarations for the formalization coverage inventory + LeanExplore probe query.

**Fragility.** score=4 · signals: `ai_generated`, `released_under_pressure`, `formal_subset_of_claim`, `third_party_rebuild`
- +1: Lean files present, no lean-toolchain pin found

**Suggested lanes (heuristic, confirm on pick):** type G — logical-gap exposure (formalized subset vs headline)

**Formalization coverage (Lean; API metadata only — nothing cloned or run).**
- inventory: 53549 .lean files · lakefile: not found · toolchain: not pinned
- declared by authors (unverified until target pick): multi-kernel / comparator replay declared
- LeanExplore probe (post-pick; remote API is public and keyless — LeanExplore retired API keys, no account needed; or use the website): `leanexplore search "Erdos-Rado fixed-petal sunflower conjecture (OpenAI). For every r >= 3 there is a base B_r such that any family of > B_r^k distinct sets of size <= k contains an r-sunflower (log B" --package Mathlib` — checks whether the formalized statement or its key lemmas already exist in Mathlib; feeds the statement-fidelity checklist (four modes, docs/harvest-loop.md).

## Card 6: VP != VNP over every field (Anthropic/Claude, Lean formalization)

**Claim:** Every arithmetic circuit for the m x m permanent (char != 2) and Hamiltonian cycle polynomial needs > m^(c (log m)^(1/3)) gates, so VP is strictly contained in VNP and VNP is not contained in the closure of VP, over every field.
**Harvest id:** `anthropic-vp-vnp`

**Paper.** status=URL-BLOCKED
- https://hexagonmath.org/2611.00954v1
- http 403 (bot-blocked); reachable by humans, not verified by loop

**Code/data.** status=PUBLIC
- repo: https://github.com/anthropics/formal-math (branch `main`, pushed 2026-11-27)
- HEAD: `db8472ee0fe3ebea21765160a6e3a04f5eaba4c5` (2026-11-27)
- Lean files: 2136 · lakefile: yes · toolchain: not pinned
- code note: No human mathematician has checked the proof (README's own words); the paper itself warns "Lean checks the proofs, but no machine checks that [Statement.lean] says what is claimed"; four machine/program statements rest on Lean alone.
- inputs: Lean 4.33.1, Mathlib commit 0df444a; ~324 Lean files, ~73,000 lines (secondary reports); Palomar-template layout (Challenge/Solution/comparator.json); CI runs Comparator + independent nanoda kernel; axioms only propext, Classical.choice, Quot.sound; no sorry outside Challenge.lean. Palomar registration number not confirmed in sources checked. Recorded as declarations for the formalization coverage inventory + LeanExplore probe query.

**Fragility.** score=3 · signals: `ai_generated`, `formal_subset_of_claim`, `pinned_toolchain`, `public_ci_green`
- +1: Lean files present, no lean-toolchain pin found
- paper URL bot-blocked (http 403); human-reachable, not loop-verified

**Suggested lanes (heuristic, confirm on pick):** type G — logical-gap exposure (formalized subset vs headline)

**Formalization coverage (Lean; API metadata only — nothing cloned or run).**
- inventory: 2136 .lean files · lakefile: yes · toolchain: not pinned
- declared by authors (unverified until target pick): Palomar registration (id not parsed) declared
- declared by authors (unverified until target pick): multi-kernel / comparator replay declared
- declared by authors (unverified until target pick): zero-sorry declared
- LeanExplore probe (post-pick; remote API is public and keyless — LeanExplore retired API keys, no account needed; or use the website): `leanexplore search "VP != VNP over every field (Anthropic/Claude, Lean formalization). Every arithmetic circuit for the m x m permanent (char != 2) and Hamiltonian cycle polynomial needs > m^(c (log m" --package Mathlib` — checks whether the formalized statement or its key lemmas already exist in Mathlib; feeds the statement-fidelity checklist (four modes, docs/harvest-loop.md).

## Card 7: Maximum numbers of real equiangular lines N(18)=57, N(19)=72, N(20)=90 (Djaljapayan-Liao-Yu, GPT-6 collaboration)

**Claim:** The maximum numbers of real equiangular lines in dimensions 18, 19, and 20 are N(18)=57, N(19)=72, and N(20)=90, plus sharp fixed-angle families N_{1/q}(d)=d+7 and d+23 on explicit dimension intervals.
**Harvest id:** `equiangular-lines-18-20`

**Paper.** status=VERIFIED
- arXiv:2611.34855 — *Real equiangular lines in dimensions 18-20 and sharp fixed-angle bounds*
- authors: Valjakas Djaljapayan, Zhen-Qi Liao, Wei-Hsuan Yu · published 2026-11-25
- https://arxiv.org/abs/2611.34855
- OpenAlex (axis 2): AGREE — *Real equiangular lines in dimensions 18-20 and sharp fixed-angle bounds* · 2026-11-25 · overlap: djaljapayan, liao, yu

**Code/data.** status=PUBLIC
- repo: https://github.com/Wideep886/Equiangular_Lines_Maxima (branch `main`, pushed 2026-11-26)
- HEAD: `9277bb18595757c7383cacf313936b57060ef834` (2026-11-26)
- Lean files: 0 · lakefile: not found · toolchain: not pinned
- code note: Collaboration with OpenAI's GPT-6 disclosed; upper bounds reduce to lattice-section estimates whose exact certificates are the audit surface.
- inputs: Manuscripts, exact certificates, verification programs per dimension (per-dimension folders with exact certificates and replay instructions, plus a combined verification guide); not a Lean formalization.

**Fragility.** score=2 · signals: `disclosed_llm_help`
- +1: arXiv title does not closely match harvest title (check citation)

**Suggested lanes (heuristic, confirm on pick):** type E — CAS-transcript replay (interval certificate); type A — scalar gate (quantitative bound)

## Card 8: Diffusivity and time constant for slightly supercritical percolation in high dimensions (Gu-Hutchcroft-Li, Lean; Biskup 2011 conjecture)

**Claim:** Diffusivity sigma^2(p) is comparable to (p - p_c)^2 and time constant mu(p) is comparable to (p - p_c)^(-1/2) for slightly supercritical percolation in high dimensions, confirming Biskup's 2011 conjecture; slab p_c gap is comparable to n^(-2).
**Harvest id:** `near-critical-diffusivity-lean`

**Paper.** status=VERIFIED
- arXiv:2611.30115 — *Diffusivity and metric exponents for slightly supercritical percolation in high dimensions*
- authors: Chenlin Gu, Tom Hutchcroft, Xiaoran Li · published 2026-11-23
- https://arxiv.org/abs/2611.30115
- OpenAlex (axis 2): AGREE — *Diffusivity and metric exponents for slightly supercritical percolation in high dimensions* · 2026-11-23 · overlap: gu, hutchcroft, li

**Code/data.** status=PUBLIC
- repo: https://github.com/tomhutchcroft/near-critical-diffusivity (branch `main`, pushed 2026-11-12)
- HEAD: `c820fea91a7482c1755de0ec94ecb9f59ccfcacc` (2026-11-12)
- Lean files: 1330 · lakefile: yes · toolchain: leanprover/lean4:v4.35.0
- code note: Main theorems are proved modulo cited literature results, each carried as an explicit hypothesis (never an axiom) and inventoried in CITED-INPUTS.md, so the audit must verify the hypothesis-to-paper correspondence for every cited input, not just the Lean build.
- inputs: Lean v4.35.0 pinned (lean-toolchain + lake-manifest.json); no sorry, no axiom; main theorems depend only on propext, Classical.choice, Quot.sound; ~120+ files in NearCritical/ (plus Percolation/, OAI/, LeanMachineLearning/, Essakine2026Tight/, LatticeProb/ third-party code); full build takes several hours. No comparator/Palomar declaration seen. Recorded as declarations for the formalization coverage inventory + LeanExplore probe query.

**Fragility.** score=1 · signals: `formal_subset_of_claim`, `pinned_toolchain`
- toolchain pinned: leanprover/lean4:v4.35.0

**Suggested lanes (heuristic, confirm on pick):** type G — logical-gap exposure (formalized subset vs headline)

**Formalization coverage (Lean; API metadata only — nothing cloned or run).**
- inventory: 1330 .lean files · lakefile: yes · toolchain: `leanprover/lean4:v4.35.0`
- declared by authors (unverified until target pick): Palomar registration (id not parsed) declared
- declared by authors (unverified until target pick): multi-kernel / comparator replay declared
- declared by authors (unverified until target pick): zero-sorry declared
- LeanExplore probe (post-pick; remote API is public and keyless — LeanExplore retired API keys, no account needed; or use the website): `leanexplore search "Diffusivity and time constant for slightly supercritical percolation in high dimensions (Gu-Hutchcroft-Li, Lean; Biskup 2011 conjecture). Diffusivity sigma^2(p) is comparable to (p" --package Mathlib` — checks whether the formalized statement or its key lemmas already exist in Mathlib; feeds the statement-fidelity checklist (four modes, docs/harvest-loop.md).

## Card 9: Shape function of planar directed last-passage percolation is differentiable (Janjigian-Rassoul-Agha-Seppalainen, Lean)

**Claim:** The shape function of planar directed last-passage percolation (corner growth model) with general i.i.d. real weights is differentiable on the open first quadrant, under moment order p'' > 4 on the positive part and p' > 1 on the negative part.
**Harvest id:** `lpp-differentiability-lean`

**Paper.** status=VERIFIED
- arXiv:2611.33433 — *Differentiability of the shape function in the planar corner growth model*
- authors: Christopher Janjigian, Firas Rassoul-Agha, Timo Seppäläinen · published 2026-11-24
- https://arxiv.org/abs/2611.33433
- OpenAlex (axis 2): AGREE — *Differentiability of the shape function in the planar corner growth model* · 2026-11-24 · overlap: janjigian, seppäläinen

**Code/data.** status=PUBLIC
- repo: https://github.com/cjanjigi/LPP (branch `main`, pushed 2026-11-27)
- HEAD: `f4ce21433aac9a4e94d6bdf18b132b7650617439` (2026-11-27)
- Lean files: 1365 · lakefile: yes · toolchain: leanprover/lean4:v4.35.0-rc2
- code note: AI-assisted adaptation of the OpenAI FPP differentiability proof to LPP; the repo's comparator audits compare selected statements, and AI Proof Watch notes the pinned declaration has not been compared against every clause of the claim.
- inputs: Lean v4.35.0-rc2 pinned, Mathlib 065356127b1dc0016f66b7283ce0ce2c4055aa55; five module directories (Busemann, Differentiability, LPP_Foundations, Martin2004, ProbabilityBasics) plus 5 root .lean files; declared comparator infrastructure (comparator/ configs per paper, Nanoda-backed comparator audits, kernel replay, CI running build + source guards + statement/axiom comparisons); main results depend only on propext, Classical.choice, Quot.sound; deliberate sorry holes only in Challenge modules. No Palomar registration seen. Recorded as declarations for the formalization coverage inventory + LeanExplore probe query.

**Fragility.** score=0 · signals: `disclosed_llm_help`, `pinned_toolchain`, `public_ci_green`
- toolchain pinned: leanprover/lean4:v4.35.0-rc2
- +1: arXiv title does not closely match harvest title (check citation)

**Suggested lanes (heuristic, confirm on pick):** type G — logical-gap exposure (formalized subset vs headline); type A — scalar gate (quantitative bound)

**Formalization coverage (Lean; API metadata only — nothing cloned or run).**
- inventory: 1365 .lean files · lakefile: yes · toolchain: `leanprover/lean4:v4.35.0-rc2`
- declared by authors (unverified until target pick): Palomar registration (id not parsed) declared
- declared by authors (unverified until target pick): multi-kernel / comparator replay declared
- LeanExplore probe (post-pick; remote API is public and keyless — LeanExplore retired API keys, no account needed; or use the website): `leanexplore search "Shape function of planar directed last-passage percolation is differentiable (Janjigian-Rassoul-Agha-Seppalainen, Lean). The shape function of planar directed last-passage percolat" --package Mathlib` — checks whether the formalized statement or its key lemmas already exist in Mathlib; feeds the statement-fidelity checklist (four modes, docs/harvest-loop.md).

## Card 10: Strict monotonicity of the largest absolute coefficient of (q;q)_m for m >= 25 (Berkovich-Uncu, Lean)

**Claim:** M_{m+1} > M_m for every m >= 25, where M_m is the largest absolute coefficient of (q;q)_m.
**Harvest id:** `sudler-products-monotonicity`

**Paper.** status=VERIFIED
- arXiv:2611.36662 — *The Sudler Products Revisited: Strict monotonicity of the largest absolute coefficient of $(q;q)_m$*
- authors: Alexander Berkovich, Ali K. Uncu · published 2026-11-26
- https://arxiv.org/abs/2611.36662
- OpenAlex (axis 2): ABSENT — no OpenAlex record (index lag possible; not evidence of non-existence)

**Code/data.** status=PUBLIC
- repo: https://github.com/akuncu/MaxCoeff (branch `main`, pushed 2026-11-26)
- HEAD: `a7cce4764e2eea3d5055534ccaa362e66c5764d1` (2026-11-26)
- Lean files: 15 · lakefile: yes · toolchain: leanprover/lean4:v4.15.0
- code note: Heavy native_decide use (exact computation for 25 <= m < 2000 plus 13 analytic certificates); the README states the 13 analytic-part certificates had not yet been executed in Lean at posting (Python simulations passed), so first-build confirmation is the audit's first step.
- inputs: Lean 4.15.0 / Mathlib 4.15.0, ~9,150 lines, no sorry, axioms propext / Classical.choice / Quot.sound / Lean.ofReduceBool. No comparator/Palomar registration declared. Recorded as declarations for the formalization coverage inventory + LeanExplore probe query.

**Fragility.** score=-1 · signals: `pinned_toolchain`
- toolchain pinned: leanprover/lean4:v4.15.0
- OpenAlex: no record yet (index lag possible; absence is not evidence)

**Suggested lanes (heuristic, confirm on pick):** type G — logical-gap exposure (formalized subset vs headline); type E — CAS-transcript replay (certificate)

**Formalization coverage (Lean; API metadata only — nothing cloned or run).**
- inventory: 15 .lean files · lakefile: yes · toolchain: `leanprover/lean4:v4.15.0`
- declared by authors (unverified until target pick): Palomar registration (id not parsed) declared
- declared by authors (unverified until target pick): multi-kernel / comparator replay declared
- declared by authors (unverified until target pick): zero-sorry declared
- LeanExplore probe (post-pick; remote API is public and keyless — LeanExplore retired API keys, no account needed; or use the website): `leanexplore search "Strict monotonicity of the largest absolute coefficient of (q;q)_m for m >= 25 (Berkovich-Uncu, Lean). M_{m+1} > M_m for every m >= 25, where M_m is the largest absolute coefficien" --package Mathlib` — checks whether the formalized statement or its key lemmas already exist in Mathlib; feeds the statement-fidelity checklist (four modes, docs/harvest-loop.md).

## Next step

Pick a target. On pick: pin inputs (PDF + repo SHA), write the audit note under `docs/audits/`, then run gates.

## Health check 2026-12-01

Identifier drift detected:

- `anthropic-vp-vnp`: {"paper": "URL-BLOCKED", "code": "PUBLIC", "head": "487d559"}
- `openai-matmul-omega-94`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "3344da5"}


## Health check 2026-12-08

Identifier drift detected:

- `anthropic-vp-vnp`: {"paper": "URL-BLOCKED", "code": "PUBLIC", "head": "6bb031d"}
- `openai-matmul-omega-94`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "231fff3"}
- `openai-smale-lp`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "231fff3"}
- `openai-polynomial-hirsch`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "231fff3"}
- `openai-sunflower-erdos-rado`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "231fff3"}
- `openai-vp-vnp-hierarchy`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "231fff3"}


## Health check 2026-12-15

Identifier drift detected:

- `openai-matmul-omega-94`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "d8a83e9"}
- `openai-smale-lp`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "d8a83e9"}
- `openai-polynomial-hirsch`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "d8a83e9"}
- `openai-sunflower-erdos-rado`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "d8a83e9"}
- `openai-vp-vnp-hierarchy`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "d8a83e9"}
- `lpp-differentiability-lean`: {"paper": "VERIFIED", "code": "PUBLIC", "head": "aed266c"}
- `equiangular-lines-18-20`: {"paper": "VERIFIED", "code": "PUBLIC", "head": "5845a86"}


## Health check 2026-12-21

Identifier drift detected:

- `openai-matmul-omega-94`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "25d68c0"}
- `openai-smale-lp`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "25d68c0"}
- `openai-polynomial-hirsch`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "25d68c0"}
- `openai-sunflower-erdos-rado`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "25d68c0"}
- `openai-vp-vnp-hierarchy`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "25d68c0"}


## Health check 2026-12-28

Identifier drift detected:

- `openai-matmul-omega-94`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "0364b3e"}
- `openai-smale-lp`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "0364b3e"}
- `openai-polynomial-hirsch`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "0364b3e"}
- `openai-sunflower-erdos-rado`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "0364b3e"}
- `openai-vp-vnp-hierarchy`: {"paper": "URL-RESOLVED", "code": "PUBLIC", "head": "0364b3e"}

