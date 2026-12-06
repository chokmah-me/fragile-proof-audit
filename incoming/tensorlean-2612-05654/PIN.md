# PIN — tensorlean-2612-05654 (registered 2026-12-04)

Registered 2026-12-04 at the user's tap ("Great let's do it
use the dell laptop") on the same-day Feed-brief investigation
(record: ~/workspace/tensorlean-2026-12-04/, main-agent report
in the TensorLean side chat, 2026-12-04). This registration
is the explicit-tap exception to the 2026-12-03 demotion
(no new board claims/PINs except on his explicit tap).
Board status: claim registered, artifacts pinned below.
Forge leg 1 landed 2026-12-04: PARTIAL (see FORGE-LEG-1.md).
Forge leg 2 landed 2026-12-05: machine grade CONTAMINATED,
adjudicated to one theorem (step_sound carries sorryAx; the
grid/value-level headline chain and the initCell route are
axiom-clean) — see FORGE-LEG-2.md. Claim stays PARTIAL.
Verdict lock untouched (17 BREAK /
15 PASS). First forge leg is scoped in the workflow header
(.github/workflows/tensorlean-forge.yml): pin/fetch, text
hygiene scan, core Lean build, one exported proof Goal
build, one dynamic axiom sample — all on the laptop lane
([self-hosted, laptop], dell-laptop) at the user's word.
A forge PASS would cover only those legs, never the paper's
full 2,078-instance claim.

## Claim

Wei Qiang, Ganxiang Yang, Yi Rong, Ronghui Gu,
"TensorLean: Formal Verification of Production GPU Kernels"
(arXiv:2612.05654v1, submitted 3 Dec 2026): the first
framework to formally verify production GPU kernels, by
verifying compiled PTX against tensor-level specifications.
Evaluated on 2,078 kernel instances covering all 143 kernels
in FlashAttention-2, -3, and -4, DeepSeek DeepGEMM, and
LinkedIn Liger Kernel: proves 1,180 instances correct
end-to-end across four properties (data-race freedom,
termination, functional correctness over reals, floating-
point tolerance) and uncovers 66 unique, previously unknown
correctness bugs across the remaining 888 supported
instances, all reported to developers. PTX semantics and
soundness proofs mechanized in Lean 4.

## Canonical artifacts (pinned at registration)

Paper: arXiv:2612.05654v1 [cs.PL], 38 pages.
- PDF sha256
  `1513e8cd03518a4791c7fc7a2914cff6e1ce8236a0c410412d395403629cf511`
- Source tarball sha256
  `9bb664e50035a35de4e9eec3e5e8cefda3c3c21ea5bf9e1202330fe978c96fbd`
  (single main.tex; no SI, no ancillary files)

Code: https://github.com/TensorLean/TensorLean
- main commit `84150a0d0a1e95e6b8c41c82310a048af23abf0a`
  (created 2026-11-19, 15 commits, no releases/tags)
- proofs submodule https://github.com/TensorLean/TensorLean.proof
  pinned at `d7e58644b5a0bd8d7fed7ea4d17a67541f092d65`
- Toolchain: `leanprover/lean4:v4.34.1` (lean-toolchain,
  both repos and specs/)
- Mathlib v4.34.1, lake-manifest rev
  `d13f23b723b8a846827a245b89c10fc7d3f11612`;
  lean-smt `9abdd01c13dc7ac2bac4d68d17ee661c63ed0894`
- Evaluated upstream snapshots: FlashAttention `94e22c9`,
  DeepGEMM `057ca59`, Liger Kernel `488acbd`

## What the investigation established (2026-12-04, at source)

- Counts reconcile inside the paper: Table 4 sums to
  2,078 instances (FA 246, DeepGEMM 70, Liger 1,762),
  1,180 verified + 888 with bugs + 10 unsupported;
  unique bugs FA-2 19, FA-3 14, FA-4 10, DeepGEMM 8,
  Liger 15 = 66, deduplicated by root cause (Fig. 20:
  12 shared-library / 18 duplicated-code / 18 shared-body /
  18 compile-time-branch). 57 of 66 corrupt outputs or
  crash in real execution; 9 are latent.
- Version trap: the 2026-11-20/22 public release was a
  smaller study (149 instances, 83 proved, 66 FAILED
  instances, 38 unique bugs, 6 projects). Press numbers
  from November are that study, not this paper; its "66"
  is a different 66.
- Soundness mechanization: PTX operational semantics
  (4.1K LoC), PTX weak memory model (0.2K LoC), Theorems
  1-4 plus per-instruction round-off bounds = 30.8K LoC
  of Lean proofs (Table 6). Every theorem is conditional
  (UNIFORM + 6 further well-formedness conditions for
  Thm 1; sound acyclic hb + race freedom for Thm 2;
  FED + NOCYCLE + per-loop ranking for Thm 3; race
  freedom + termination for Thm 4).
- Per-instance discharge is SMT (Z3 + cvc5 in parallel,
  5 s per query), not per-kernel Lean proof terms from
  the campaign itself; the exported certificates are the
  Lean-checkable residue.
- "Reported" is verifiable outside the paper: the repo
  README links issues/PRs for 72 bugs (the 66 plus 6 in
  Triton, TileLang, TileOPs that are NOT in the paper's
  66). Spot checks 2026-12-04: FA4 PR #3208 merged
  2026-11-23; FA3 #3014, DeepGEMM #514 (fix PR #515),
  Liger #1660, FA4 #3261 open.

## M1-M4 seams (named at registration, none adjudicated)

1. M1 statement seam, the headline question. "Formally
   verifies production kernels" holds only modulo the
   paper's own TCB: PTX semantics assumed consistent
   with NVIDIA's PTX ISA, ptxas and hardware trusted,
   each hand-written tensor-level spec trusted (spec_layout
   is 51-76% of spec effort), host assumed to satisfy
   `requires`, TensorLean's implementation trusted, and
   Z3/cvc5 trusted. The soundness theorems are real but
   conditional; a wrong spec proves the wrong thing
   kernel-checked.
2. M2 artifact seam, the load-bearing one. The public
   proof artifact (TensorLean.proof README, at the pin)
   states 174 verified instances and 30 bug disproofs,
   FA and DeepGEMM only. Liger Kernel — 1,073 of the
   1,180 proved instances (91%) and 15 of the 66 bugs —
   has no spec or proof in either repo's listing at the
   pin. Even for FA/DeepGEMM the exported count (174)
   does not map 1:1 onto Table 4's proved count (107),
   and the counting-unit difference is unexplained.
3. M3 hygiene seam, unopened at registration. No
   sorry/admit/axiom scan of the public Lean sources
   was possible from listings alone (GitHub code search
   requires auth; sampled wrapper files are clean, the
   multi-MB generated Internal files unscanned). The
   forge's scan + axiom sample opens this seam.
4. M4 provenance / single-source seam. All numbers are
   the authors' own run on their own workstation; no
   independent replay exists. The bug deduplication is
   author judgment (a large share are int32-overflow
   root causes at distinct code locations). DeepSeek V4
   Pro locked second-opinion pass run 2026-12-04 (Baidu,
   lock verified, $0.00843): TCB and model-fidelity
   points accepted; its "verifier entirely absent / no
   bug list" findings rejected on receipts (Frontend +
   Reconstruct are public; the README lists all 72 bugs;
   the proof repo documents its own verify route).

## Forge scope (first leg, pre-registered)

Workflow tensorlean-forge.yml, laptop lane only:
(1) fetch both repos at the pins above, verify toolchain
and manifest revs; (2) count .lean files and run the text
hygiene scan (sorry/admit/native_decide/axiom words) over
lean/, specs/, proofs/; (3) `lake exe cache get` + `lake
build` of the lean/ core; (4) build the authors' own
documented example Goal target in proofs/; (5) extract
that instance's DRF/DLF theorem names from its own files
and #print axioms them. Verdict grades are in the
workflow header; a PASS is a statement about these legs
only. Evidence uploads ride if: always() per the
2026-11-29 no-voided-run rule.
