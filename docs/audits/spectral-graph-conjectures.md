# Audit note — spectral-graph conjectures, Lean-verified count (Cazenave, arXiv:2611.03879, harvest 2026-11-09)

**Disposition: PARTIAL, closed 2026-12-02 at the user's word.**
The statement-level audit (M1) is complete and clean. The kernel
receipt is partial: of the 3,650 Preuves proof files, 716 were
compiled by us, all exit 0, all in Lot01, in the one run that
produced evidence (run 3, 42714241902). The remaining 2,934 files
were never compiled on our runners: runs 4 and 5 both died inside
the per-file compile step with no evidence artifact. The headline
count of 79,505 Lean-verified conjectures is therefore NOT
kernel-verified end to end by this audit. It is not refuted
either: no compiled file failed, no axiom sample showed anything
outside the standard three, and no sampled statement was
unfaithful. PARTIAL is the fail-closed grade for a clean partial
receipt; the full claim stays unjudged.

**Claim:** Tristan Cazenave, arXiv:2611.03879 (HAL
hal-05372716), single author, pipeline built with Claude Code.
From 305,755 auto-generated spectral-graph conjectures, the
pipeline refuted 162,964 and proved 117,390 with no unproved
hypothesis, of which 79,505 are "verified end to end in Lean"
(verifiee = oui): a machine-generated Lean theorem for every
connected graph, quantifying over Mathlib's SimpleGraph with
invariants (Laplacian / adjacency eigenvalue extrema, Zagreb and
Randic indices, rank, trace, diameter, radius, degree extrema).
**Campaign objects:**
`incoming/spectral-graph-conjectures-2611-03879/PIN.md`
(registered main@df141c5).

**Canonical artifact (full detail in `PIN.md`):** no git
repository; the author's archive `preuves_spectrales.zip`,
18,212,753 bytes, sha256
`aa113f4a64c0a05260e381987de19c8ad7d66f8c372639f2543f1dd08c6ed500`,
downloaded and hash-verified fail-closed at the start of every
forge run. Toolchain `leanprover/lean4:v4.36.0-rc1`, Mathlib
`v4.36.0-rc1`. Tree: 3,673 `.lean` files = the 23-file
SpectralLean library plus exactly 3,650 Preuves proof files in
10 lot directories, carrying 80,179 `g` theorem signatures. The
author's own `verification.log` in the archive shows 3,650 OK /
0 fail on his machine; that log is author-reported, not our
receipt.

**Agent provenance:** Muse (Meta) · model `Muse Spark 1.3` ·
skills: harvest-loop M1–M4 standard, lean-proof-forge pattern ·
probe and registration 2026-11-09, forge runs 2026-11-09 to
2026-11-11, close-out 2026-12-02. The forge workflow
(`.github/workflows/spectral-graph-forge.yml`) was written by
the main agent and passed the pre-dispatch gate before every
dispatch. The workflow file stays in the repo; no run is
dispatched by this close-out.

## What was verified

**M1, statement level (probe 2026-11-09, no build).**
`SpectralLean/Invariants.lean` matches the standard definitions
(Laplacian L = D − A; eigenvalues as the sorted spectrum of the
Hermitian matrices; Zagreb M1/M2, Randic, energy as the sum of
|eigenvalues| of A). The 79,505 verifiee = oui ids are set-equal
to the `theorem g<id>` declarations on disk. Every one of the
80,179 g signatures ranges over connected graphs only (`2 <= n`
and `G.Connected`, zero exceptions). The CSV-to-Lean exporter
applies exactly three translation atoms (rank(L) → n − 1,
tr(L) → 2m, tr(A) → 0), all standard identities for a connected
graph, never proved in Lean: the verified count reads
"statements modulo these three rewrites"; tr(A) carries zero
verified rows. A 20-row statement sample across all lots was
faithful modulo the rewrites and the generator's definedness
conjuncts. Static hygiene over the whole `lean/` tree: `sorry`,
`admit`, `native_decide`, declared `axiom` — 0 hits. Bookkeeping
GAP, author's side: 22 Lot07_fms rows carry statut ouverte with
verifiee = oui; their theorems exist on disk and are faithful.
The CSV lags the Lean tree, not the reverse.

**Kernel receipt (run 3, 42714241902, 2026-11-10).** Evidence
artifact `spectral-graph-forge-evidence`, 35,101,604 bytes,
sha256
`8e8557e776a3dc1a3be53a383317e91e82aae1e0e67a046bf918e0489a994b7e`,
read firsthand. verdict.txt: ROUTE cache, LIB-EXIT 0,
PREUVES-OK 716 / FAIL 0, SAMPLE-FILES 9, VERDICT FAIL,
preuves-exit 124. In full:

- The SpectralLean library builds from source, exit 0.
- 716 of 3,650 Preuves files compiled, each by the toolchain's
  Lean from an empty environment against the built library,
  counted only on exit 0 with no "error" in its log: 716 OK,
  0 FAIL. All 716 are Lot01; the compile step hit its 10,800 s
  box before Lot02. The box was the main agent's own time-box
  error, not a claim failure: the measured rate on
  DESKTOP-7HDI2D1 is about 716 files per 10,800 s (each
  `lake env lean` loads the whole Mathlib + SpectralLean olean
  set), projecting to about 55,000 s for all 3,650 files.
- Axiom sample, 9 files (one per lot with g theorems, Lot07's
  pick covering the anomaly theorem g18099): every listing
  within the standard three (propext, Classical.choice,
  Quot.sound), no sorryAx.

## What was not verified

- 2,934 Preuves files (Lots 02–10 apart from the 9 sampled
  files) were never compiled by us. The 79,505 count rests, for
  those files, on the author's verification.log and on the M1
  set-equality and sampling above.
- No comparator configuration exists in this artifact, so there
  is no comparator tier; the per-file compile is the top tier
  this audit design has, and it completed for 19.6% of the
  files.

## Run record

- Run 1–2 (2026-11-09): failed environmentally (Mathlib cache
  timeout; runner loss) before any compile judgment.
- Run 3 (42714241902, main@b23ecf4): the evidence run above.
  Forge failed only at step 13, "Verdict (fail-closed)", on the
  preuves timeout. Wall 13h 19m including about 10h queued.
- Run 4 (42820128805, main@8fcae9e, preuves box raised to
  72,000 s, job cap 1,680 min): died at step 11, "Compile every
  Preuves file", after 15h 52m, step left in_progress, no
  evidence artifact. The user states the desktop box rebooted
  for an OS update mid-step, which fits the runner-loss
  signature; the kill cause is not independently proven.
- Run 5 (42984384802, main@8fcae9e, straight re-dispatch):
  steps 1–10 success (archive pin, source policy scan, cache,
  library build), step 11 in_progress when the forge job failed
  at 2026-11-11T09:10:57Z, about 55 minutes into the compile
  step; steps 12–15 never ran; 0 artifacts.

## Close-out

Closed as PARTIAL at the user's word on 2026-12-02, over the
alternatives of a sixth run, retirement with no verdict, and
leaving the audit parked. The forge guard
(`spectral-graph-forge-guard`, polling run 5 every 30 minutes
since 2026-11-11) was disabled the same day at the user's tap;
disabling it stops the polling only and is not part of this
grade. The audit can reopen at the same pin if the archive is
unchanged at its pinned sha256 and a lane or a resumable
per-lot compile design can carry the remaining 2,934 files;
a reopened run grades the files it compiles and this note is
superseded only by a fuller receipt.
