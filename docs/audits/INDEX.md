# Audit notes index

Per-target audit notes: claim artifact, gates, controls, and disposition.

Receipt hashes for the gate notes (script + output sha256, backfilled 2026-10-09): [`receipt-hashes.json`](receipt-hashes.json).

| Note | Date |
|---|---|
| [Aaronson-Ambainis conjecture, Lean formalization (PSI, 2026-11-06) — PASS for the three unconditional endpoints (own comparator run 45219404757: nanoda and Lean kernels accept, standard three axioms, replays and ST-1 to ST-5 probes green); PARTIAL for the fourth endpoint, conditional on the unformalized FbsDegreeBound (ST-5 cap)](aaronson-ambainis-psi.md) | 2026-11-23 |
| [ab-fluid audit — Alpöge–Buckmaster forced blowup (Euler / Boussinesq / IPM)](ab-fluid.md) |  |
| [Agoh–Giuga oracle (Phase 3(h) first milestone)](agoh-giuga.md) |  |
| [Anthropic Note 000007, ML-DSA with a security proof on the machine code (anthropics/crypto-notes @a9d52cd) — BREAK candidate for the concrete-security claim: the Lean statements (unforgeable, unforgeableQ, unforgeableC) bound only the reductions' oracle-query counts, no theorem bounds total running time, and the note's own priced quantum reduction at ML-DSA-44 (2^165 field multiplications) exceeds its direct-break estimates (MLWE 2^112, MSIS 2^107.6); side gaps confirmed at statement level (MSIS 445,441 vs KLS18 380,930 at -44; no unforgeability/zeroization claim for generated C; no theorem composing binary calls with Sail runs); bare logical implications true-but-vacuous as a separate line; PARTIAL the named fallback on the disclosure reading; scoped statement-level audit, no lake build](anthropic-mldsa-note-000007.md) | 2026-12-24 |
| [Baste–Fürst–Henning–Mohr–Rautenbach domination inequality (Track D#2)](baste-domination.md) |  |
| [Binder–Ivrii–Prause–Smirnov Brennan / universal integral means spectrum (arXiv:2610.23853) — V-A non-strict bound PASS, V-B strictness GAP (proof deferred by the authors)](brennan-integral-means.md) | 2026-10-25 |
| [Zhang–Jing–Zhao–Liu–Wang Lean-QuantumAlg (arXiv:2610.30216) — V-A build + axioms PASS (run 40323638441), V-B statement fidelity PASS at the contract layer, Table 1 measurement scripts GAP](lean-quantumalg.md) | 2026-10-26 |
| [biplanar graphs with independence number two are 9-colorable](biplanar-alpha2-9-colorable.md) | 2026-09-28 |
| [Borsuk dimension 63 (Grinsztajn 2026)](borsuk-63.md) |  |
| [Block Anderson model localization scale in 1D (Yin, arXiv:2611.09776), Lean formalization — PASS: full build from source at the pinned commit (run 42727661807, build exit 0), all 12 headline declarations on the standard three axioms alone; 32 paper-to-Lean divergences graded at probe, zero load-bearing at headline, intermediate SCOPE items cataloged (Lemma 9.3 existential weakening first)](block-anderson-localization.md) | 2026-11-11 |
| [CAT-G polynomial claim between (2.3) and (2.4) — BREAK](cat-g.md) |  |
| [CFSG two-generation corollary, Lean formalization (AxiomMath/CFSGCorollary @161b0c2) — RETIRED, no verdict: 12 forge runs produced no kernel judgment; decisive run 12 (43683817213) timed out on all three build legs (exit 124, each at 99% of targets) and the comparator kernel check never started](cfsg-two-generators-corollary.md) | 2026-11-16 |
| [Chung–Graham–Spiro gap-set conjecture (Track D#6)](chung-graham-spiro.md) |  |
| [Cohen's subadditivity conjecture (Track D#1)](cohen-subadditivity.md) |  |
| [Audit: Erdos-Straus gate — arXiv:2404.01508v3 (Lopez)](erdos-straus-gate.md) |  |
| [Erdős–Straus covering (Phase 2(e))](es-covering.md) |  |
| [ES-5 Ghermoul equation (35) — BREAK](es5-eq35.md) |  |
| [F2^9 tiling with no subspace complement (Ferguson–Iosevich, arXiv:2610.42005) — PASS, 512 complements / 64 spectra reproduced by two routes; d <= 8 leg cited, not verified](f2-9-tiling-no-subspace-complement.md) | 2026-11-05 |
| [Hibi–Li (2016) conjecture fully resolved, Lean formalization (Goel, arXiv:2610.40703v2) — PASS (conditional): 177-claim table reproduced (158 PROVED / 19 PROVED-FROM-CITED); headline conditional on the single unrefereed axiom fourier_prop_5_2 (Fourier Prop 5.2, arXiv:2609.23629v1)](hibi-li-conjecture-lean.md) | 2026-11-05 |
| [Cranston–Li–Su–Wang–Xu (2026) conjecture is true, Lean formalization (Goel, arXiv:2610.40863) — PASS: 106-claim table reproduced byte-identical (106 PROVED / 0 cited); headline theorems on the standard three axioms alone, no Cited folder, no project axiom (forge run 42148721865)](cranston-li-su-wang-xu.md) | 2026-11-06 |
| [Ono — An asymptotic Jensen-Polya criterion for GRH, Lean formalization (AxiomMath/RiemannJensen, arXiv:2610.38870) — PASS: author's comparator configuration reproduced with the core lake comparator (exit 0, "Your solution is okay!", nanoda and Lean kernels accept); all four comparator theorems on the standard three axioms alone, epsilon non-vacuity pair included (forge run 42245414733)](ono-jensen-polya-grh.md) | 2026-11-06 |
| [FR-05 phase-retrieval injectivity, Lean formalization](fr-05-phase-retrieval-injectivity.md) | 2026-09-29 |
| [five new strongly regular graphs (Kovaľ, Zenodo 23296158) — PASS; prior-"?" confirmed via SageMath DB](koval-strongly-regular-graphs.md) | 2026-10-12 |
| [FRK-UC Demontis union-closed — proof GAP (type G)](frankl-uc-gap.md) |  |
| [Audit: AEjonanonymous / Euler-Mascheroni (γ irrationality Lean claim)](gamma-aejonanonymous.md) |  |
| [Goldbach semi-continuous (S.C.E.) model (arXiv:1909.13230v5)](gb-sce.md) |  |
| [GW biased-random-walk speed monotonicity](gw-speed.md) | 2026-09-28 |
| [Kimura class number ≤ 2000 (arXiv:2610.21511), Lean formalization — M1 PASS, M2 qualified, M3 PASS, M4 catalog](class-number-imq-2000.md) | 2026-10-16 |
| [Planat de Bruijn–Newman Λ ≤ 0.148611789321711 (arXiv:2610.18214), conditional on (A1)–(A3) — M1 PASS, M2 qualified, M3 PASS, M4 catalog](de-bruijn-newman-planat.md) | 2026-10-18 |
| [Frei–Sofos–Widmer quasi-Riemann applications (arXiv:2610.18491v2) — V-A conditional core PARTIAL, V-B unconditional instantiation PARTIAL, Lean build GAP](frei-sofos-widmer.md) | 2026-10-20 |
| [quantum Hedetniemi (Zeiss arXiv:2609.20690)](hedetniemi-q.md) |  |
| [JAC-2D Yucai Su 2D Jacobian proof — Type-G prose/logical-gap audit: PASS](jac-2d-typeg.md) |  |
| [JAC-2D (Su's claimed 2D Jacobian conjecture proof)](jac-2d.md) |  |
| [COL-FP Kawasaki Collatz — VACUOUS](kawasaki-collatz.md) |  |
| [Kempe's 1879 four color "proof" (Fritsch & Fritsch, via Gethner et al. 2009)](kempe-fritsch.md) |  |
| [KRR-CL composition-lemma congruence — BREAK](krr-cl.md) |  |
| [k-wise independent bits reflection](kwise-reflection.md) | 2026-09-28 |
| [Lamé 1847 class-number gate (Phase 3(i) first milestone)](lame-1847.md) |  |
| [LEG-NS Ferreira prime gaps — proof GAP (type G)](leg-ns.md) |  |
| [MAH-3 (Chen–Li–Xi–Xu, 3D Mahler conjecture)](mah-3.md) |  |
| [NCI conjecture (Track D#7) — SKIPPED, no finite gate](nci-conjecture.md) |  |
| [NLA-IE16 Holden GMRES subset-bound counterexample — Type-A replay: PASS; Type-G verification-credit scan: GAP](nla-ie16.md) |  |
| [NLA-MF14 Webb "The exact seven-product closure degree is forty-seven" — Type-E replay: PASS; Type-G verification-credit scan: no discrepancy](nla-mf14.md) |  |
| [NLA-MF24 Maierhofer "Unbounded polynomial norm ratios for super-identical pseudospectra" — Type-A replay: PASS; Type-G verification-credit scan: no discrepancy](nla-mf24.md) |  |
| [NLA-MI32 Heidary "Upper comparison for Latała–Świątkowski inequality" — Type-A replay: PASS; Type-G verification-credit scan: no discrepancy (catalog vindicated)](nla-mi32.md) |  |
| [NLA-NR03 Holden 127-term nonnegative factorization of C7 — Type-E replay: PASS; Type-G verification-credit scan: GAP](nla-nr03.md) |  |
| [odd-zeta preprint 202601.1609 (Phase 2(d), corrected 2026-09-20)](odd-zeta-202601.md) |  |
| [PDN1 congruences (Phase 2(g))](pdn1.md) |  |
| [Pólya's conjecture counterexample (canonization, not refutation)](polya.md) |  |
| [QCryptLean BB84 (Ben Shahar–Morag–Englund–Sulimany, arXiv:2610.17286), Lean formalization: PASS, M1/M2 qualified, M3 PASS, M4 catalog with provenance GAP (re-landed 2026-10-21; original 2026-10-18)](qcryptlean-bb84.md) | 2026-10-18 |
| [RR / HJO q-expansion (Phase 2(f))](rr-qexpand.md) |  |
| [Salez–Youssef log-Sobolev conjecture (Track D#8)](salez-youssef-logsobolev.md) |  |
| [Sárközy's mod-`p` sum-product conjecture (Track D#3)](sarkozy-sum-product.md) |  |
| [simplex Gaussian maxima, Lean formalization](simplex-gaussian-maxima.md) | 2026-09-28 |
| [shuffle squares in smooth binary words (arXiv:2610.02262) — PASS, "exactly 34" reproduced](shuffle-squares-smooth-words.md) | 2026-10-12 |
| [spectral-graph conjectures, Lean-verified count (Cazenave, arXiv:2611.03879) — PARTIAL, closed 2026-12-02: M1 statement audit complete and clean; kernel receipt 716 of 3,650 Preuves files compiled, all exit 0 (run 3, 42714241902), library built, 9-file axiom sample on the standard three; the 79,505 headline count not kernel-verified end to end, runs 4 and 5 died in the compile step with no evidence](spectral-graph-conjectures.md) | 2026-12-02 |
| [SSS trace lower bound λ ≥ 1.80220](sss-trace-lower-bound.md) | 2026-09-28 |
| [Suman ζ(5) (Phase 1(b))](suman-zeta5.md) |  |
| [Tait's 1884 Hamiltonian conjecture (Tutte 1946)](tait-tutte.md) |  |
| [Tang–Zhang Schatten-norm constant (Track D#4)](tang-zhang-schatten.md) |  |
| [tetrahedron Turán upper bound](tetrahedron-turan.md) | 2026-09-28 |
| [truly subquadratic 3SUM / truly subcubic APSP, Lean formalization — M1 PASS](three-sum-apsp-subquadratic.md) | 2026-10-13 |
| [Thakur's Carlitz–Wieferich degree conjecture (Track D#5)](thakur-carlitz.md) |  |
| [TPC-AREA Agama Theorem 2.3 — BREAK](tpc-area.md) |  |
| [TPC-GN evaluation display — BREAK](tpc-gn.md) |  |
| [simple symmetric Venn diagrams, 17 and 19 curves](venn-simple-symmetric.md) | 2026-09-28 |

_53 notes. Dispositions (BREAK / PASS / GAP / SKIP) live in the notes themselves; gates refute routes, not theorems._
