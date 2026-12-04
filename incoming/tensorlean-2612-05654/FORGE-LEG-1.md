# TensorLean (arXiv:2612.05654) — forge leg 1 note

Date: 2026-12-04. Harness: tensorlean-forge workflow, laptop lane
(dell-laptop). Pins per PIN.md: TensorLean 84150a0d, TensorLean.proof
d7e58644, Lean v4.34.1, Mathlib d13f23b7.

## Runs

- Run 1 (47377383281, main@e2c1844): FAIL, harness defect only. The
  hygiene-scan step's brace group leaked its `cd` into the step shell,
  a later relative-path exit write failed, and the build legs skipped.
  Fetch leg completed clean at both pins before the failure. Verdict
  step still graded from filed exits; evidence uploads intact.
- Fix (main@04c4046): scan subshell + absolute evidence paths; build
  legs on `if: !cancelled()`. A later Haiku 5.5 double-check
  (adjudicated, main@b6b228e) hardened the pattern further for future
  runs: subshell capture restores fail-closed fetch (an `||` context
  had been suppressing errexit inside the pin checks), manifest JSON
  rev check, scan guards as separate `test` lines, verdict verifies
  recorded HEADs and axiom-sample completeness. Run 2 below executed
  the 04c4046 file; its fetch leg is hand-verified instead (below).
- Run 2 (47391148976, main@04c4046): all legs exit 0. Fetch 77 s,
  scan 15 s, Mathlib cache 3m04s, core build 77m45s, example Goal
  build 13m41s, axiom sample 7s; job 1h36m30s on dell-laptop.

## Verdict (this leg only): PARTIAL

Machine verdict was PARTIAL; hand adjudication below confirms
PARTIAL on evidence, on different grounds than the machine's.

What is proven by this leg:

- Fetch at the pins, hand-verified from the runner's git output:
  "HEAD is now at 84150a0" and submodule "checked out
  'd7e58644b5a0bd8d7fed7ea4d17a67541f092d65'".
- The lean/ core (PTX semantics + soundness libraries, default
  targets) builds clean at the pin: `lake build` exit 0.
- The authors' documented example Goal
  (FA2.flash_bwd_convert_dq_kernel.sm90_0a3cf1ea0b.Goal) builds:
  exit 0.
- Axiom sample for that instance is complete and clean: 2 extracted
  checks (DRF.drf_holds, DLF.dlf_all_ctas), both depend only on
  [propext, Classical.choice, Quot.sound]; the six further
  "depends on axioms" lines in the log are the instance's own
  Certificate files and are likewise classical-only. No sorryAx.
  (The machine verdict's "non-classical axioms" list was a parser
  artifact: it tokenized multi-line, position-prefixed `#print
  axioms` output it was never tested against. Parser since rewritten
  in b6b228e; the grade here rests on the transcribed log lines.)

Hygiene scan, hand-adjudicated (reproduced locally at the pins,
counts match the runner exactly: lean 78, specs 0, proofs 4,140):

- lean/: 0 admit, 0 axiom declarations. 74 of 78 hits are doc
  comments and tactic-implementation code. **4 are real `sorry`s,
  all in `lean/PtxSem/Symbolic/MetaTheory/StepSound.lean`**: one
  branch of `reads_sreg` (line 1495), and `reads_globalLoadValue`
  (1650), `step_ldv_global` (1780), `step_ldv_generic` (1887), the
  last three under "(owed: ...)" comments. They have in-file
  dependents (`reads_globalLoadValue` is used by the global/generic
  load step theorems; the two `step_ldv_*` by the ldv step theorem),
  and StepSound is imported by ProofCore, a default target. A sorry
  compiles, so the green core build does not clear them.
- proofs/: 0 sorry, 0 admit. All 4,140 hits are the word
  `native_decide` across 1,062 files: 919 are banner/comment lines,
  3,221 are code, almost entirely generated checker theorems of the
  form `theorem chk... : ... = true := by native_decide`
  (DeepGEMM 3,211 of the code lines, FA4 9, FA3 1). Such theorems
  depend on Lean.ofReduceBool. The sampled instance's certificate
  theorems do not (classical three only, above).

## Open seams (not decided by this leg)

- M1: whether the paper's headline soundness theorems route around
  the StepSound sorrys via the `initCell` variants (the certificate
  path uses `step_ldv_global_initCell_val`; GridSoundVal's docstring
  claims it resolves "the exact initCell gap behind StepSound.lean's
  sorrys"). Decisive test: a `#print axioms` leg over the top
  StepSound/GridSoundVal theorems. Not run; needs the user's tap.
- M2 (unchanged from the PIN): the exported 174 instances do not map
  1:1 onto the paper's Table 4, and the Liger corpus (91% of proved
  instances, 15 of 66 bugs) is absent from both public repos.
- Scope: this leg says nothing about the 2,078-instance campaign.

## Board status

Claim registered 2026-12-04 at the user's tap. Forge leg 1:
PARTIAL. The 32-gate verdict lock (17 BREAK / 15 PASS) is untouched;
this grade is the leg's own, recorded here only.
