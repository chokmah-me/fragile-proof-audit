# Formal Papers statement-fidelity pilot

Bounded 5-paper pilot, authorized by the user 2026-12-07 at his tap
("run the bounded", then "go", then "Run the pilot with the fixes"
after a DeepSeek V4 Pro + Hydrogen adversarial review, both adjudicated
by the main agent). Pilot pack, worksheets and the pilot note live in
the agent workspace (~/workspace/formal-papers-pilot-2026-12-07/);
this directory holds the forge workflow's audit record in-repo.

Scope, as fixed by the adversarial-review fixes:

- The pilot tests EXISTENCE of unreported statement divergences and
  NOTES COMPLETENESS on a sample. It does NOT estimate corpus
  prevalence (true random sample is 2 papers).
- Only qualified commercial inbound counts as external signal for the
  stop rule. Zero unreported divergences AND zero commercial signal
  within 30 days of the public artifact parks the line.
- A clean result on the two random papers reads "no divergence found
  at probe depth by a non-specialist read", never "notes complete".
- Upstream filings only for probe-backed UNREPORTED divergences, and
  only at the user's separate tap after he reads the pilot note.

The five papers:

1. arXiv:2407.14091 (formal-papers-2024) — clean control.
   PIN (from the paper, arXiv:2407.14091v1 abstract): for integers
   k > d >= 2 and n >= 2k + 2d - 3, any intersecting family of
   k-subsets of [n] has a d-subset contained in at most
   C(n-d-1, k-d-1) members. Headline decl:
   Papers.arxiv_2407_14091.minDegreeAt_le_choose_of_sized_intersecting,
   module Papers.arxiv_2407_14091.MainTheorem.
2. arXiv:2301.01466 (formal-papers-2023) — known-divergence
   calibration (7 discrepancies in DeepMind's own notes; completeness
   on headline theorems is the test).
3. arXiv:2503.22779 (formal-papers-2025) — random draw 1
   (seed 20261207 over the repo listing, drawn before reading).
4. arXiv:2501.10826 (formal-papers-2025) — random draw 2, same draw.
5. Slot 5 — SELECTED at execution: arXiv:2501.03754 (Merca, Ono & Tsai, "Do perfect powers repel partition numbers?", formal-papers-2025), first hit in enumeration order of 2,000 real yaml files (18 megatheorem-dependent found, about 0.9%). Megatheorem: PaperLib.Nat.bennett_siksek_prime_power_gap. Headline decl: Nat.Partition.card_partition_ne_pow_of_mem_primePowerGapSet, module Papers.arxiv_2501_03754.SunTheorem. Fallback was: a megatheorem-dependent paper selected by enumerating
   real repo entries and filtering formalization.yaml axiom lists;
   fallback: a "Refuted Key Results" paper, substitution recorded.
   (The first guessed-ID scan is discarded as evidence: 360 IDs
   tried, 6 valid.)

Forge leg: .github/workflows/formal-papers-pilot-forge.yml, one paper
per dispatch on [self-hosted, desktop], Layer A only. Statement-layer
grading lives in the pilot note, never in the workflow verdict.
