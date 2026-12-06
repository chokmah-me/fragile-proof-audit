# DRAFT — NOT FILED. Prepared 2026-12-06. Send only at Daniyel's word.
# Target: github.com/TensorLean/TensorLean, new issue.
# Structure: three-fold template, scaled: this is an artifact
# availability question, not a behavioral defect; part 3 is a
# listing check, stated as such.

## Part 1 — the report (issue body)

Title: Liger Kernel artifacts (1,073 of 1,180 proved instances in the paper) are not in either public repo — are they available?

IYH

Found while replay-auditing the artifacts for arXiv:2612.05654
at commit 84150a0d0a1e95e6b8c41c82310a048af23abf0a (proofs
submodule d7e58644b5a0bd8d7fed7ea4d17a67541f092d65).

Per the paper's Table 4, the LinkedIn Liger Kernel accounts
for 1,762 of 2,078 checked instances, 1,073 of the 1,180
proved instances (91%), and 15 of the 66 unique bugs. At the
pinned commits, neither public repository contains any Liger
material: the proofs submodule's top level is DeepGEMM, FA2,
FA3, FA4, Lowered, tools; a text search for "liger" over
proofs/ and specs/ returns zero files, and the only hits in
the Lean sources are passing mentions inside framework code
(SymTerm, CertRules, CertTactic, the lowering modules). There
are no Liger kernels, specs, or generated proofs in either
repository.

Expected vs actual: a reader following the paper's artifact
links expects to be able to inspect or rebuild the evidence
for the largest share of the headline count. Actual: the
public corpus covers FlashAttention and DeepGEMM only.

Question: is the Liger corpus (kernels, specs, generated
proofs) published somewhere else, or planned for release? If
licensing prevents release, a note in the README saying so
would close the question for future readers.

Honest scope: what is public is in good shape. On the
auditor's runner the `lean/` core builds clean at this
commit, the documented example Goal builds with a
classical-only axiom list, and the generated corpus that is
present (1,062 files) contains no `sorry` and no `admit`.
This issue is only about the missing 91%.

## Part 2 — second-look follow-up (comment)

Follow-up detail from a second look (same commits as the
original report).

The second look found a smaller discrepancy next to the main
one. The proofs repository README states 174 verified
instances exported. The paper's Table 4 counts 107 proved
instances for FlashAttention and DeepGEMM combined (246 +
70 instances checked, of which 107 proved). 174 does not map
onto 107 under any split visible in the repositories: the
export may count instances the paper's table groups
differently, include Lowered instances, or come from a
different upstream snapshot than the paper's. A sentence of
provenance in the proofs README (which snapshot, what is
counted) would reconcile the two numbers.

Everything else in the original report reproduced a second
time exactly as written: no Liger material in either
repository at the pinned commits.

## Part 3 — the reproduction (comment)

For verification, a listing check at the pinned commits (this
is an absence claim, so the repro is a listing, not a run):

```bash
git clone https://github.com/TensorLean/TensorLean.git
cd TensorLean
git checkout 84150a0d0a1e95e6b8c41c82310a048af23abf0a
git submodule update --init proofs
ls proofs/
grep -ril liger proofs/ specs/
grep -ril liger lean/ | head
```

Expect: `ls proofs/` shows DeepGEMM, FA2, FA3, FA4, Lowered,
tools (plus lakefile.toml, lean-toolchain, README.md); the
first grep prints nothing; the second prints only framework
files (PtxSem/Symbolic/SymTerm.lean, Reconstruct/CertRules.lean,
Reconstruct/CertTactic.lean, Spec/Lowering/Binding.lean,
Spec/Lowering/Lower.lean), where the word appears in passing.

The contrast one-liner: `ls proofs/FA2 proofs/DeepGEMM` shows
the FlashAttention and DeepGEMM corpora present as the paper
describes.

Provenance: checked on the auditor's machine and runner,
2026-12-04 and 2026-12-05, at the commits above; the file
inventory behind this check is recorded in the audit notes of
chokmah-me/fragile-proof-audit (incoming/tensorlean-2612-05654).
