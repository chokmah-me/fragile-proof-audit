# Talmudic reasoning devices ↔ Trust, but Replay methodology

Cross-pollination map, drafted 2026-12-28 (Chokmah Research Engine, Map it /
cross-pol mode), against REP_DRAFT_v6 (Sec. 2 campaign design, Sec. 3
dispositions and polarity rule, Sec. 4 attack types, Sec. 5 evidentiary
disciplines). Status: ponder material, unadjudicated. No claim of historical
influence is made anywhere in this map. Companion note:
`dichuya-doctrine-note.md`.

## The generalizable core

Both systems are adversarial truth-procedures, built over long use, for the
same working conditions: fallible human provers, claims carried by texts,
high cost for a wrong verdict. And most devices on both sides are the same
kind of object: a limit-rule on inference. Each one says what a given move
does NOT establish. The dichuya says a rebuttal does not establish a shitah.
A gate BREAK says a refuted route does not establish a false theorem. The
shared meta-form is scope discipline for inferences.

## Sharpest objection (stated before the map, per house rule)

Analogy is not lineage, and retrofitting is the standing risk. The audit
campaign has a name for that failure: gating the paraphrase. A correspondence
map can commit the same error in reverse, mapping the paraphrase. Guard:
every row carries its pircha, the point where the analogy breaks. A row is
only as good as the pircha it survives. Rows graded REACH are kept because
they are interesting, not because they are load-bearing.

Venue note: REP 2027 is a double-blind experience report. This material
likely does not belong in the REP submission. Its natural homes are the full
methods report, a talk, or a blog post, in that order.

## Tier 1: strong structural matches

| Device | What it does in the Gemara | Paper counterpart | Pircha (where it breaks) |
|---|---|---|---|
| Dichuya be-alma | A rebuttal that closes one proof without being the speaker's shitah (Rav Ashi on tz'dadim; his shitah, Shabbos 155a, is asurin) | Polarity rule and routes-not-theorems: a BREAK closes a route, settles nothing about the theorem; arguendo premises in a gate are not adopted | In the Gemara the dichuya is a speech act inside a live sugya; a gate is an executable artifact. The match is in the logic, not the medium |
| Hazamah (edim zomemim) | Testimony is destroyed by refuting the witnesses' conveyance (you were with us elsewhere), not by contradicting the events testified. The claim itself may still be true and provable by others | Route refutation as such: the proof route dies, the theorem is untouched. Also the GAP standard, where the diagnosis attacks the inference, not the statement | Hazamah carries penalties for the witnesses (ka-asher zamam); an audit BREAK penalizes no one. The legal consequence has no counterpart, and should not get one |
| Separate interrogation (drishot ve-chakirot) | Witnesses are examined separately; agreement counts because neither heard the other. A witness who read the other's testimony is not independent | Two places at once: dual implementation (second implementation written without reading the first, Sec. 5.5) and the blinded GAP re-derivation (re-deriver gets the paper and the quoted sentence, not the diagnosis, Sec. 3) | Witnesses report events; implementations compute. Collusion and shared-bug correlation differ. The paper already names the residual risk itself: a fresh instance of the same pipeline is correlation, not confirmation |
| Teiku | A question the sugya cannot settle is left standing as teiku, unresolved, on the record. Not forced, not papered over | UNKNOWN (and in part SKIP): the honest disposition when the decisive step cannot be replayed on the available toolchain. A taxonomy that has a word for unresolved can afford to use it | Teiku defers to a future resolver (Tishbi); an UNKNOWN defers to a future toolchain. Deferral targets differ, the honesty function is the same |
| Masorah counts | The soferim counted letters, words, and verses, and marked midpoints, so copy drift would be caught against the count. The count detects change; it never proved the text correct | Hash pinning (SHA-256 and byte count, Sec. 5.1) and the verdict lock (Sec. 3): drift in either direction fails loud. The paper itself states the lock's limit in masoretic terms: it detects a changed outcome, it cannot detect a wrong gate | The masorah guards a fixed received text; the lock guards verdicts the campaign itself produced. Self-guarding is weaker than guarding a received text, and the paper says so |
| Lo ba-shamayim hi (Bava Metzia 59b) | A heavenly voice is refused as evidence. The matter is decided by the human procedure, on what is before the court | The hostile prior and the paper's first premise: trust is not a verification method. Author stature, venue, and consensus are not receipts; the replay is | In Bava Metzia the winning procedure is majority vote, and the majority can be wrong. In the audit the procedure is evidence production, which can also fail. The match is the refusal of uncheckable authority, not the reliability of what replaces it |

## Tier 2: good partial matches

| Device | Paper counterpart | Pircha |
|---|---|---|
| Safek de-oraisa le-chumra | Fail-closed replay (Sec. 5.4): under unresolved doubt the disposition defaults to the restrictive side. No PASS on doubt; a checksum mismatch fails the lane, no partial passes | Le-chumra is a rule for practice (how to act), not a claim about truth. Fail-closed is epistemic. The shared piece is asymmetric error cost: the two errors are not priced the same |
| Dayo (the cap on kal va-chomer) | Scope discipline on PASS (Sec. 3): a gate confirms only within the scope its note records; the conclusion may not exceed what the check established. Dayo says an a fortiori inference may not yield more than its source case warrants | Dayo is contested inside the system itself (where it applies is a machloket). The paper's scope rule is not contested, it is definitional. Match is in the capping function only |
| Gezeirah shavah, ein adam dan me-atzmo | Statement fidelity (M1 in the campaign checklist; Sec. 5.1 paper-first): a correspondence between two texts may not be asserted from resemblance. A gezeirah shavah must be received, not invented. A formal statement is the paper's statement only when the chain back to the pinned source is shown | A gezeirah shavah links two verses by a shared word under tradition; statement fidelity links a formalization to a prose claim under reading. The authority source differs (tradition vs the pinned paper). The ban on self-invented correspondence is the shared rule |
| Ein le-dayan ela ma she-einav ro'ot | Paper-first and no verdict without a receipt: the judge rules on what is before his eyes, not on reputation or report. The campaign's Sec. 6 failures (dossier described the wrong author, the wrong version, the wrong theorem number) are exactly rulings attempted on someone else's eyes | A dayan may also rely on testimony, which is second-hand by design. The audit tries to eliminate the second hand entirely. The audit is stricter than its counterpart |
| Kavua vs parish (the fixed-set rule for rov) | Stratification (Sec. 3): the 32 gates are not pooled. A majority drawn from a fixed, known set (kavua) is treated as half-and-half, not as rov. Counts from the historical, live, and low-stakes strata may not be merged into a base rate | Rov is a decision rule under uncertainty; stratification is a reporting rule about what the sample was. The match is the refusal to pool unlike sets, which is the load-bearing move in both |

## Tier 3: reaches, kept for interest, not load-bearing

| Device | Claimed counterpart | Why it is only a reach |
|---|---|---|
| Migo | Discrimination control (Sec. 5.2): credibility from a stronger move that was available and not taken; a gate that could have fired and declined | Migo prices a litigant's incentives. A control calibrates an instrument. Different mechanisms, similar silhouette |
| Puk chazi mai ama devar (go out and see what the people do) | Brute-force anchors (Sec. 5.5, first layer): settle it against small cases in the world before trusting the machinery | Puk chazi settles practice by observed custom, not truth by computation. The direction (out of the study hall, into the checkable) matches; the epistemics do not |
| Hoda-at ba-al din (admission against interest, as a hundred witnesses) | Weight given to a paper's own concessions: the Legendre-Newman paper itself concedes the Gamma decay exactly balances; authors supplying the missing coefficients (the q-TSPP line) | An admission binds the admitter in court. A concession in a paper is evidence about the argument, and authors can concede too much or too little. Evidentiary weight differs in kind |
| Binyan av and its pircha | Attack-type taxonomy (Sec. 4): a mechanism found in one case is proposed as a class, and transfer to a new case stands only until a pircha names the feature that breaks it. New mechanism, new letter is the taxonomy's append-only version of the same discipline | Binyan av generalizes a law; the taxonomy classifies failure mechanisms. Generalization and classification are cousins, not twins |

## What this implies, if it holds

1. The dichuya is not a one-off curiosity. It is one row of a table, and the
   table's organizing principle (limit-rules on inference) is already the
   paper's organizing principle, stated in Sec. 3 and Sec. 5 without the
   Talmudic vocabulary.
2. The strongest rows (hazamah, separate interrogation, masorah) attach to
   the paper's most distinctive moves, not to generic good practice. That is
   what makes the map worth keeping: generic rows would prove nothing.
3. Candidate artifact: a short correspondences appendix for the full methods
   report, five to seven Tier 1 and Tier 2 rows, each with its pircha
   printed beside it. Printing the pircha is what keeps the appendix honest,
   and it is itself a Talmudic habit worth borrowing outright.

Self-check (per skill): objection stated first, yes. Every row falsifiable
in the weak sense that its pircha can be widened until the row collapses,
yes. No prose here is verified; the Talmudic summaries are from working
knowledge and should be checked against the sugyot before any of this is
published.

Landed in `docs/` on 2026-12-28 at Daniyel's word, as companion to
`docs/dichuya-doctrine-note.md`. The adjudication section at the end is
part of the landed text and supersedes the tier assignments in the body
where they conflict. The map still owes the discrimination control its
final section describes; that control has not been run. Verdict lock
untouched.


---

## Adjudication, 2026-12-28 (Sonnet 5.6 second opinion, checked against sources)

Reviewer: anthropic/claude-sonnet-5.6 via OpenRouter, effort medium, one
call, $0.117556, finish stop. Input: this map plus REP_DRAFT_v6 Secs. 3
and 5 verbatim. Working files:
`~/workspace/dichuya-correspondences-2026-12-28/` (payload, raw response,
review text). Adjudicated by the main agent against primary sources
(Kiddushin 30a, Pesachim 66a with Rashi, Bava Kamma 25a, Ketubot 15a
checked directly) and against the paper text. This section supersedes the
tier assignments above where they conflict. The rows above are not edited;
the corrections stand here, append-only, the way the campaign keeps its
own history.

### Where Sonnet was right, verified

- **Kavua: REJECT, upheld.** Ketubot 15a turns on where the doubt arose
  (in the store, the item's fixed place, vs meat found outside), inside
  one mixed population. Stratification is about not merging different
  populations. The row rested on a wrong description of the device. Out.
- **Ein le-dayan: REJECT as described, upheld.** The phrase (Bava Batra
  131a) is about a judge relying on his own assessment of the case before
  him, not a bar on second-hand report. Replaced by ed mipi ed, below.
- **Gezeirah shavah: REJECT as a correspondence, upheld, kept as a
  contrast.** The pircha is decisive: a gezeirah shavah may NOT be
  established by one's own argument, however good (Pesachim 66a, Rashi ad
  loc.); statement fidelity may ONLY be established by inspection anyone
  can redo. Authority-gated vs inspection-gated correspondence. The row
  survives only as an anti-example.
- **Dayo: DOWNGRADE to Tier 3, upheld.** Bava Kamma 25a verified, dayo is
  de-oraisa and itself disputed (R. Tarfon: not where it would nullify the
  inference). It caps a licensed ampliative inference; a gate licenses
  none. Silhouette only.
- **Safek le-chumra: DOWNGRADE to Tier 3, upheld.** Its own status is
  contested (Rambam: the stringency is rabbinic in origin), and the
  campaign is not uniformly fail-closed: Sec. 5.2 control failures are
  report-only and do not fail the build. The map's row hid both facts.
- **Masorah: DOWNGRADE, hash pinning only.** Two wording defects in the
  row above are corrected here: the paper does NOT state the lock's limit
  "in masoretic terms," and does NOT say self-guarding is weaker; both
  were the map's gloss dressed as the paper's words. Kiddushin 30a
  verified, including the passage's own concession (Rav Yosef: we are not
  experts in plene and defective spellings, so we cannot settle it by
  counting), which is itself the honest-limit move the row should have
  carried. The lock half of the row is rejected: the lock is a regression
  test on re-executed gates, not a count.
- **Teiku: DOWNGRADE to Tier 2.** Teiku marks a question the arguments did
  not decide; UNKNOWN marks a check not yet run (in the paper's instance,
  a checker that had not been run). Also corrected: "Tishbi will resolve
  it" is a later folk acronym; teiku means "let it stand."
- **Separate examination: STANDS for dual implementation only.** Two
  fixes: derishot va-chakirot are the required questions (Sanhedrin 40a);
  examining witnesses one at a time is a separate procedure, and the row
  is renamed accordingly. The GAP half is downgraded by Sonnet's best
  catch in that row: the blinded re-deriver receives the quoted failing
  sentence, which is a leading question. The re-derivation tests whether
  that sentence can be faulted, not whether an independent reader would
  find the fault. Partially blind, and the map now says so.

### Where Sonnet overreached (adjudicated, not relayed)

- **Dichuya: Sonnet said REJECT; adjudicated DOWNGRADE and reframe.** He
  is right that a dichuya can work by offering a mere possibility, while a
  BREAK needs an exhibited false instance, so dichuya does not map to
  BREAK mechanics. But the row's real target was Sec. 3's stated purpose
  for the whole taxonomy: verdicts drift in retelling ("the proof has a
  gap" quietly becomes "the theorem is false"). Dichuya is the citation
  discipline against exactly that drift. It stands as the map's framing
  row, Tier 2, scoped to anti-drift, not Tier 1. One Sonnet point stands
  against the original note: Secs. 3 and 5 nowhere mention arguendo
  premises in gates; that half of the dichuya mapping is the note's
  extrapolation, now labeled as such.
- **Hazamah: Sonnet said REJECT (fit inverted); adjudicated DOWNGRADE
  and re-scope.** He is right that a BREAK exhibits content false, which
  hazamah never does. But hazamah was never only about BREAK: it is the
  pure form of killing the conveyance while the claim survives, which is
  the route-level disposition family (GAP above all). Re-scoped to that,
  Tier 2, with his pircha added: hazamah is person-directed and
  scripturally forced, not evidentially earned.
- **Lo ba-shamayim hi: Sonnet said REJECT; adjudicated DOWNGRADE to
  Tier 3.** His pircha is real and now carried in the row: the procedure
  that replaces the bat kol is majority rule (and Eruvin 13b lets a bat
  kol settle Hillel vs Shammai), so the sugya is a charter for consensus
  in a way the audit is not. What survives is thin: a non-procedural
  authority refused as evidence. Tier 3, no more.

### The new row Sonnet found, which beats several of mine

**Edut she-i attah yakhol le-hazimah: testimony that cannot in principle
be exposed to refutation is not admissible testimony** (the principle
behind the Sanhedrin 41a-b requirement that witnesses state time and
place; exact locus to be verified before publication). Counterpart: Sec.
5.2 and the campaign's standing rule, a gate that cannot fail is not run;
a PASS from an unfalsifiable check is not evidence. This is the
discrimination-control row the map was reaching for with migo, and it is
stronger than migo by a wide margin. **Tier 1 candidate**, pending the
source check. Its pircha, from Sonnet, kept: the principle exposes the
witnesses to refutation, it does not run the instrument in the opposite
direction, and the campaign accepts GAPs no gate can check.

Second addition: **ed mipi ed** (hearsay is not testimony) as the correct
device for paper-first and gating the paraphrase, replacing ein le-dayan.
Tier 2 candidate, citation to be verified (Sonnet's Sanhedrin 4:5 cite
looks wrong; the rule is real, its locus needs the text opened).

### The organizing thesis: rejected as stated

"Limit-rules on inference" does not cover masorah (integrity), separate
examination (procedure), or safek (a decision rule). Replaced by the
weaker, true claim: the surviving rows cluster in three families,
admissibility (what may enter as evidence), scope (how far a conclusion
may travel), and integrity (how drift is caught). Implication 2 above
also falls: hashing and independent reimplementation ARE generic good
practice. The distinctive rows are the admissibility ones.

### Revised shortlist for any future appendix

Separate examination (dual implementation), edut she-i attah yakhol
le-hazimah (discrimination control), teiku (UNKNOWN, Tier 2 form),
masorah counts (hash pinning only), dichuya (anti-drift framing),
hazamah re-scoped (route-level dispositions). Six rows, each with its
pircha, none above Tier 1 except separate examination and, pending
verification, edut she-i attah yakhol.

### The control this map now owes (Sonnet's closing objection, adopted)

The map as drafted was a gate that cannot fail: rows were admitted on
resemblance, pirchas printed beside them, with no stated condition under
which a pircha defeats a row. Before any appendix use: state in advance
what a match requires (same input, same licensed conclusion, same
forbidden conclusion), mix the surviving pairs with shuffled and
deliberately false pairs, and have a blinded Talmudist grade them. If the
grader cannot separate real rows from shuffled ones, the map shows only
that two large toolkits can always be paired. That is the discrimination
control, applied to the map itself. Not yet run.
