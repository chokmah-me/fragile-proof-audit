# TensorLean (arXiv:2612.05654) — forge leg 2: the #print axioms leg

Status: leg 2 landed 2026-12-05. Machine grade CONTAMINATED
(pre-registered criterion), hand-adjudicated below: the
contamination is exactly one theorem wide.

Pins: TensorLean/TensorLean @ 84150a0d0a1e95e6b8c41c82310a048af23abf0a,
proofs submodule @ d7e58644b5a0bd8d7fed7ea4d17a67541f092d65,
toolchain leanprover/lean4:v4.34.1, Mathlib
d13f23b723b8a846827a245b89c10fc7d3f11612.
Receipt: workflow tensorlean-axioms.yml run 47583460375 on
main@235fbe7, dell-laptop runner; all legs exit 0 (fetch 1m11s,
cache 3m19s, module build 11m06s, print 4s).

## What leg 1 left open

Leg 1 (FORGE-LEG-1.md, PARTIAL) found 4 real `sorry`s in
lean/PtxSem/Symbolic/MetaTheory/StepSound.lean and could not
tell whether the headline soundness theorems depend on them
(sorryAx) or route around them via the initCell variants.

## Method

`#print axioms` over 9 named theorems, in three groups:
3 controls (the sorry'd theorems themselves; the test is
invalid unless all three show sorryAx), 4 headline soundness
theorems, 2 initCell-route theorems. Grades were pre-registered
in the workflow header; the verdict parser matches exact full
names against the raw print log.

## Result (verbatim axiom lists)

Controls, all as required:
- PtxSem.Symbolic.SymRegs.reads_globalLoadValue:
  [propext, sorryAx, Classical.choice, Quot.sound]
- PtxSem.Symbolic.SymRegs.step_ldv_global: same
- PtxSem.Symbolic.SymRegs.reads_sreg: same

Headline:
- PtxSem.Symbolic.SymRegs.step_sound:
  [propext, sorryAx, Classical.choice, Quot.sound]  CONTAMINATED
- PtxSem.Symbolic.GridSoundVal.sgrid_finished_finalMem_sound:
  [propext, Classical.choice, Quot.sound]  clean
- PtxSem.Symbolic.execSeq_sound_val:
  [propext, Classical.choice, Quot.sound]  clean
- PtxSem.Symbolic.LoopSound.doWhile_semiring_invariant:
  [propext, Classical.choice, Quot.sound]  clean

Route:
- PtxSem.Symbolic.Reconstruct.StepVal.step_ldv_global_initCell_val:
  [propext, Classical.choice, Quot.sound]  clean
- PtxSem.Symbolic.Reconstruct.StepVal.step_ld_global_initCell_val:
  [propext, Classical.choice, Quot.sound]  clean

## Adjudication

The pre-registered grade is CONTAMINATED because one headline
theorem carries sorryAx. The blast radius is exactly one
theorem: `step_sound`, the symbolic-layer master step theorem
in StepSound.lean, which directly uses the sorry'd
step_ldv_global / step_ldv_generic. So `step_sound` is not
proved at this pin: its proof term depends on sorryAx. (This
refutes the proof route, not the theorem's truth.)

Everything above it in the value-level stack is clean. The
grid final-memory soundness theorem, the value-level sequence
soundness theorem, and the loop invariant theorem depend only
on the classical three, and both initCell-route theorems are
clean. This confirms the GridSoundVal docstring's claim: the
value-level route does resolve the initCell gap, and the
certificate path (StmtCert uses step_ldv_global_initCell_val)
does not pass through the sorrys.

So the seam is located precisely: the symbolic semantics
layer's own step theorem is sorry-dependent at the pin; the
soundness stack the verification campaign actually rests on is
not. Whether the paper's prose claims `step_sound` itself as
proved is a paper-reading question, not settled here.

## Board status after leg 2

Claim stays PARTIAL overall. Leg 1 findings stand (4 sorrys in
the semantics core; native_decide checker theorems in the
generated proofs). Leg 2 adds: sorryAx reaches exactly one
named soundness theorem (step_sound); the grid/value-level
headline chain and the initCell route are axiom-clean at the
pins. The M2 gap from the PIN still stands: no Liger corpus in
either public repo (1,073 of 1,180 proved instances), and the
exported 174 instances do not map 1:1 onto the paper's Table 4.
Nothing in legs 1-2 says anything about the SMT-discharged
per-instance obligations or PTX-semantics fidelity to NVIDIA's
ISA, both inside the paper's own TCB.

Verdict lock (17 BREAK / 15 PASS) untouched.
