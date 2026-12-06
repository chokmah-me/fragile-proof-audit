# DRAFT — NOT FILED. Prepared 2026-12-06. Send only at Daniyel's word.
# Target: github.com/TensorLean/TensorLean, new issue.
# Structure: three-fold template (report / second-look / reproduction).

## Part 1 — the report (issue body)

Title: step_sound depends on sorryAx at 84150a0: the StepSound.lean load sorrys reach the symbolic step-soundness theorem

IYH

Found while replay-auditing the artifacts for arXiv:2612.05654
at commit 84150a0d0a1e95e6b8c41c82310a048af23abf0a (proofs
submodule d7e58644b5a0bd8d7fed7ea4d17a67541f092d65), toolchain
leanprover/lean4:v4.34.1, on a self-hosted Linux runner
(Lean v4.34.1, Mathlib d13f23b723b8a846827a245b89c10fc7d3f11612
from the pinned manifest).

At this commit, `lean/PtxSem/Symbolic/MetaTheory/StepSound.lean`
contains four `sorry`s:

- line 1495: one case branch inside `reads_sreg` (theorem at
  line 1309)
- line 1650: `reads_globalLoadValue` (body is an "(owed: ...)"
  comment plus `sorry`)
- line 1780: `step_ldv_global` ("(owed: ...)" plus `sorry`)
- line 1887: `step_ldv_generic` ("(owed: ...)" plus `sorry`)

The load sorrys feed that theorem: `reads_globalLoadValue`
is used at lines 1732 and 1878 of the same file, inside the
`step_ldv` proofs, and `step_ldv_global` / `step_ldv_generic`
are called at lines 2329 and 2332, inside the master step
theorem `step_sound` (line 2312). The fourth sorry, the
`reads_sreg` branch at line 1495, is not shown to feed
`step_sound`; it is carried below as a control. Running `#print axioms` over the
named theorems (full script in the reproduction comment)
gives, at this commit:

```
'PtxSem.Symbolic.SymRegs.step_sound' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
```

Expected vs actual: a completed soundness development has no
`sorryAx` under its step-soundness theorem; the paper
(arXiv:2612.05654) presents the soundness results without
mentioning any `sorry`. Actual: the symbolic-layer master step
theorem is sorry-dependent at the pinned commit.

Contrast case, same machine, same commit: the value-level
stack does not pass through these sorrys. All of

```
'PtxSem.Symbolic.GridSoundVal.sgrid_finished_finalMem_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'PtxSem.Symbolic.execSeq_sound_val' depends on axioms: [propext, Classical.choice, Quot.sound]
'PtxSem.Symbolic.LoopSound.doWhile_semiring_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
'PtxSem.Symbolic.Reconstruct.StepVal.step_ldv_global_initCell_val' depends on axioms: [propext, Classical.choice, Quot.sound]
'PtxSem.Symbolic.Reconstruct.StepVal.step_ld_global_initCell_val' depends on axioms: [propext, Classical.choice, Quot.sound]
```

are classical-only, and the three sorry'd theorems themselves
print `sorryAx` as expected, so the check is not vacuous.
Among the theorems checked, the gap is confined to the
symbolic `step_sound`, and the certificate theorem the
certifier uses (below) is classical-only.

One concrete request, so this cannot close as "noted": either
(a) add a header note on StepSound.lean (or a doc comment on
`step_sound`) stating whether the four sorrys (three of them
marked "(owed:)") are tracked debt with a planned sorry-free
revision, or whether `step_sound` is superseded by the
value-level route; or (b) link the tracking issue where that
work already lives. Either answer closes the question this
report raises.

Honest scope: on the same runner, the full `lean/` core builds
clean at this commit (exit 0), the documented example Goal
(FA2 flash_bwd_convert_dq) builds, its axiom sample is
classical-only, and the generated `proofs/` corpus (1,062
files) contains no `sorry` and no `admit`. The engineering
here is substantial; this report is about one theorem's
dependency list.

## Part 2 — second-look follow-up (comment)

Follow-up detail from a second look (same runner, same commit
84150a0d0a1e95e6b8c41c82310a048af23abf0a, Lean v4.34.1).

The second look narrowed the scope in one direction and
widened it in another. Narrowed: of the four headline
soundness theorems checked, exactly one (`step_sound`) carries
sorryAx; the contamination does not reach the grid theorem.
Widened: the dependency is not an unused-lemma artifact.
`step_sound` calls the sorry'd load theorems directly
(lines 2329, 2332), so any theorem proved using `step_sound`
inherits the dependency until the sorrys are discharged.

A note that may help triage: `StmtCert.lean` certifies
through `step_ldv_global_initCell_val`; a grep of that file
shows no use of `step_ldv_global` or `step_ldv_generic`,
which is consistent with the value-level route being the
load-bearing one. If that is the
intended architecture, marking the symbolic `step_sound` as
superseded (or listing the four owed sorrys in the README's
verification section) would make the repo's stated guarantees
match its axiom lists.

The sorry inventory in the original report was reproduced
independently on a second clone at the pinned commit; the
axiom lists are from the CI run cited in the reproduction
comment.

## Part 3 — the reproduction (comment)

For verification, a self-contained repro at the pinned commit
(prerequisite: elan with the repo's pinned toolchain):

```bash
git clone https://github.com/TensorLean/TensorLean.git
cd TensorLean
git checkout 84150a0d0a1e95e6b8c41c82310a048af23abf0a
git submodule update --init proofs
cd lean
lake exe cache get
lake build PtxSem.Symbolic.MetaTheory.GridSoundVal PtxSem.Symbolic.MetaTheory.LoopSound Reconstruct.StepVal
cat > AxiomPrint.lean << 'EOF'
import PtxSem.Symbolic.MetaTheory.StepSound
import PtxSem.Symbolic.MetaTheory.GridSoundVal
import PtxSem.Symbolic.MetaTheory.LoopSound
import Reconstruct.StepVal

#print axioms PtxSem.Symbolic.SymRegs.reads_globalLoadValue
#print axioms PtxSem.Symbolic.SymRegs.step_ldv_global
#print axioms PtxSem.Symbolic.SymRegs.reads_sreg
#print axioms PtxSem.Symbolic.SymRegs.step_sound
#print axioms PtxSem.Symbolic.GridSoundVal.sgrid_finished_finalMem_sound
#print axioms PtxSem.Symbolic.execSeq_sound_val
#print axioms PtxSem.Symbolic.LoopSound.doWhile_semiring_invariant
#print axioms PtxSem.Symbolic.Reconstruct.StepVal.step_ldv_global_initCell_val
#print axioms PtxSem.Symbolic.Reconstruct.StepVal.step_ld_global_initCell_val
EOF
lake env lean AxiomPrint.lean
```

Expect: nine "depends on axioms" lines. Four contain
`sorryAx`: the three controls (`reads_globalLoadValue`,
`step_ldv_global`, `reads_sreg`) and `step_sound`. The other
five list exactly [propext, Classical.choice, Quot.sound].

The contrast one-liner: the same script restricted to
`sgrid_finished_finalMem_sound` prints no `sorryAx`.

Provenance: reproduced on the auditor's runner in CI run
47583460375 of chokmah-me/fragile-proof-audit (workflow
tensorlean-axioms, commit 235fbe7), 2026-12-05; module build
11m06s, print step 4s, all legs exit 0.
