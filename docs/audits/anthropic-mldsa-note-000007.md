# Audit: Anthropic Note 000007, ML-DSA with a security proof on the machine code — BREAK candidate (concrete-security claim)

Board note prepared 2026-12-24 at the user's tap. Status at
preparation: local package only, not committed, not pushed; the
push is held for the user's morning confirmation under the
after-midnight rule. Verdict lock 17 BREAK / 15 PASS untouched by
this note; any lock change is a separate decision at his word.

Date: 2026-12-24. Scoped audit, statement level only. No lake build, no repo
writes, nothing filed or posted. Skills driving: local-lean-proof-forge
(statement-fidelity family) with local-manuscript-integrity-gate for claim
vs source.

## Pin

- Repo: https://github.com/anthropics/crypto-notes
- Commit: a9d52cd52f439085d5bcb306a8c318cd258878e9 (HEAD, "Initial release",
  2026-12-22 18:49:43 +0000; the repo's single release commit)
- Note directory: notes/000007-verified-ml-dsa (1,704 tree entries; 1,349
  Lean files, 8,915,014 bytes of Lean; every file's git blob SHA is in
  tree.json in this folder, which pins the whole note)
- SHA-256 of the load-bearing files, as fetched at the pin:
  - SOUNDNESS.md d0ddd8148e9fbb621f98c3e909c72ff24659c98d86e23ce242212fc030d41184
  - README.md f24ad9466dd52e10a9ae4067d22e52c3586566e9add54633b69db23f1b5589a4
  - writeup/1-intro.tex d7049fd0cb85ae12e4665d3c0555d0faf00128b636542ce138423b30972a2064
  - writeup/2-theorems.tex 0a999579eed2a007a1575d2d9ed63fd33e741b3c0fd7944983a2ee1dab3d26e1
  - lean/common/Challenge.lean b68cb738de86ae3a3b89d949ae5add00513f55d6c090d1ca848604032893c4d2
  - lean/44/Signer/Stmt.lean 0f8b095d69e783aedda428f3e11cf0a17166b5c52cc1843b11a97e59e0b5074e
  - lean/65/Signer/Stmt.lean c760a38dcc9678d4568911529adfb2d6cf2aba4d2d04de19da412d0c3da71e64
  - lean/87/Signer/Stmt.lean 3e12cc405bc70a8e679abc6a96d534c24dadd87641a798fb9859111e6d139fed
  - lean/common/Signer/ComplexDef.lean 6bcae071837d6d15c66f2ad0b2a5fd18f90005d2a415ecbf7255fc725818af33
  - lean/common/Pins.lean e4ffd827ae9b0c4fdb1693bac11e1bdb592618b6208f3f1539d7090529ec864f

## The claim as advertised

README.md: "We implement ML-DSA-44, -65 and -87 (FIPS 204) and give a
security proof in Lean that is stated for the bytes of the x86-64 and
AArch64 binaries."

writeup/1-intro.tex: "We implement ML-DSA-44, -65 and -87 in a small
language defined in Lean 4, compile the program to x86-64 and AArch64,
and give a security proof for the binaries as byte strings."

## The theorem statements, verbatim (the settling extraction)

lean/common/Challenge.lean, lines 22-35:

    def unforgeable : Prop := ∀ X, Plays (signer entry) entry X →
      Secure X (unfit (signer entry) entry) (reduceM entry (binShows entry))
    def unforgeableQ : Prop := ∀ X, Plays (signer entry) entry X →
      SecureQ X (unfit (signer entry) entry) (reduceMQ entry (binShows entry))
    def unforgeableC : Prop := (∀ X, Plays (signer entry) entry X →
        SecureC X (unfit (signer entry) entry) (Real.reduceM entry (binShows entry))) ∧
      SecureC (fun _ : Unit => Leaky.exec) (fun _ _ => 0) Real.reduceLeaky ∧
      Target.Real.Tight Params.factor (Target.Real.reduce (Target.small Target.known)) ∧
      ∀ (B : RRed) s, (∀ sb M t, (B.solve sb M t).Budget (fun _ => 0) 1 s) →
        ∀ A, (Target.Real.reduce (Target.small Target.known) B A).Budget (fun _ => 0) 1 (2 * s)

lean/65/Signer/Stmt.lean (44 and 87 are identical except the MSIS bound
and the dimension constants):

    def Bound (ε : ...) (P : ...) : Prop :=
      ∀ strong A (q k n : Nat), A.Budget (fun c => off c.2 c.1) 0 → A.Budget (·.1.isXof) q → A.Budget (·.1.isMake) k →
        A.Budget (·.1.isSign) n → let c := all q k n
        succ run strong A ≤ lsum (List.range k) (fun g => ε A g c strong + (c : Rat) / 2 ^ 255 + (c : Rat) ^ 2 / 2 ^ 510) ∧ ∀ g, P A g c
    def Secure (red : Prog (Cmd × X) Ans Forgery → Nat → Red) : Prop :=
      Bound run off (fun A g _ => (red A g).adv) fun A g c => ∀ sb M t, Prog.Budget (fun _ => 1) ((red A g).solve sb M t) c
    def SecureQ (red : ...) : Prop :=
      BoundQ run off (fun G A g _ => (red G A g).den.adv) fun G A g c =>
        ∀ M, ((red G A g).short M).Budget (fun _ => 1) 1 c ∧ ∀ t, ((red G A g).dist M t).Budget (fun _ => 1) 1 c ∧
          ∀ sb, ((red G A g).solve sb M t).Budget (fun _ => 1) 1 c

    where all (q k n : Nat) : Nat := q + 2 ^ 18 * (k + n + 1)

lean/common/Signer/ComplexDef.lean:

    /-- The three solvers of B make at most n queries, where a classical one counts a and a call in superposition counts 1. -/
    def RRed.Within (B : RRed) (a n : Nat) : Prop :=
      ∀ M, (B.short M).Budget (fun _ => a) 1 n ∧ ∀ t, (B.dist M t).Budget (fun _ => a) 1 n ∧ ∀ sb, (B.solve sb M t).Budget (fun _ => a) 1 n
    def SecureC ... := ... ∀ g, (red _ T.real g).Within 1 c ∧ (red _ T.real g).Within 0 s

Every budget in Secure, SecureQ and SecureC is a Budget over oracle
queries: in Secure and SecureQ with cost function (fun _ => 1), capped
at c = all q k n, a function of the adversary's query, key and signing
counts only; in SecureC additionally Within 0 s, with cost
(fun _ => 0), which counts only calls in superposition against the
cap s, and unforgeableC's fourth conjunct uses
.Budget (fun _ => 0) 1 (2 * s) in the same superposition-counting
sense. No budget in any of the three uses a cost function that counts
steps, gates, field operations or time. The Pins.lean instantiations
have the same shape; levels and countedQ, verbatim:

    def levels : Prop := ∀ X, Plays (signer entry) entry X → ∀ strong A, ...
      succ X strong A ≤ lsum (List.range (2 ^ 10)) (fun g => (reduceM entry (binShows entry) A g).adv strong + 1 / 2 ^ Params.level) ∧
        ∀ g sb M t, ((reduceM entry (binShows entry) A g).solve sb M t).Budget (fun _ => 1) (2 ^ 84)
    def countedQ : Prop :=
      (∀ {X : Type} (run : X → Exec) off red (x : X), SecureQ run off red →
        (∀ G q g M t sb, let B := red G (Quant.calls (.ofProg .fail) q) g
          (B.short M).Budget (fun _ => 1) 1 (q + 2 ^ 19) ∧ (B.dist M t).Budget (fun _ => 1) 1 (q + 2 ^ 19) ∧
            (B.solve sb M t).Budget (fun _ => 1) 1 (q + 2 ^ 19)) ∧ ...)

unforgeableC's third conjunct, Target.Real.Tight, is a statement about
the one-oracle reduction's factor; the verdict does not rest on it and
it is not quoted here.

## Finding 1 (the settling question): time bound ABSENT

No hypothesis and no conclusion of unforgeable, unforgeableQ or
unforgeableC bounds the total running time, step count, gate count or
field-operation count of the reductions or of their solvers. The only
resource bounded is oracle-query count. A solver whose only limit is a
query count can spend unbounded computation between queries, so the
statements, read as concrete security, do not exclude a reduction that
solves the lattice problems by brute force on its own.

The note says this itself, in three places at the pin:
- README.md: "The reductions are explicit; the theorems count their
  oracle queries but give no bound on their total running time."
- writeup/1-intro.tex: "The theorems count the oracle queries of the
  reductions and do not bound their total running time."
- SOUNDNESS.md, "Running time of the reductions": "A solver without a
  bound on its time solves the lattice problems. The claims therefore
  name their reductions, and their content depends on these reductions
  being efficient. No theorem bounds the total running time."

The headline therefore does NOT collapse: no time bound was found in
the statements, so the Symbolic Software headline survives primary
checking.

## The note's own priced costs (admissions, not recomputed)

SOUNDNESS.md, table at 2^64 queries and calls, core-SVP estimates for
comparison: MLWE quantum 2^112 / 2^165 / 2^229 (44/65/87); MSIS quantum
2^107.6 / 2^159.8 / 2^230.0.

- sampledQ polynomials (quantum reduction): "up to 2^165 field
  multiplications (2^167 at ML-DSA-87) for one polynomial, quadratic in
  q-hat"; the table's own consequence column: above the MLWE quantum
  estimate at ML-DSA-44, equal at -65, above MSIS at both.
- Scans of programmed points without QRAM: 2^130 to 2^138 comparisons,
  "above every estimate at ML-DSA-44".
- Shuffle with every query superposed: 2^119.5 gates at ML-DSA-44,
  above the 2^112 quantum estimate.
- Erased runs: 2^103 units by erasedCost; in the proportional reading
  the quantum bound over 2^10 keys at ML-DSA-44 exceeds 1.

So at ML-DSA-44 the priced quantum reduction costs more than directly
breaking either underlying problem. At -65 it ties MLWE and loses to
MSIS. Only at -87 does it sit below both estimates, and there it is
still a cost argued in prose (Argued / Scanned / Tested in SOUNDNESS),
not a theorem bound.

## Finding 2: MSIS norm bound at ML-DSA-44 (side gap a) CONFIRMED

lean/44/Signer/Stmt.lean, succMSIS verbatim:

    noncomputable def succMSIS (B : Mat → Dist (Nat → Int)) : Rat := matLaw.E fun A => (B A).Pr fun x =>
      decide ((∃ n < 2048, x n ≠ 0) ∧ (∀ n < 2048, (x n).natAbs ≤ 445441) ∧ ∀ i < 4, abar A (polysQ x) i = 0)

445,441 in the statement, against the KLS18 bound 380,930 the note
itself names. 445441 / 380930 = 1.169, a 17% relaxation. The note
admits it in SOUNDNESS.md ("The strong form at ML-DSA-44 assumes MSIS
at the bound 445,441, not 380,930"), in the intro ("our norm bound for
MSIS is 17% larger than that of Kiltz, Lyubashevsky and Schaffner")
and in the README (about 3 bits of core-SVP block size, 417 to 406).
For comparison, the -65 and -87 statements carry 1,048,184 and
1,048,336 in the same position. Caveat on framing: 380,930 is the
KLS18 paper bound, not a number printed in FIPS 204 itself; FIPS 204
does not state an MSIS hardness bound. The relaxation is real against
the standard literature bound the note compares itself to.

## Finding 3: generated C claims (side gap b) ABSENT, as claimed

SOUNDNESS.md, "Generated C": "Unforgeability and zeroization are not
claimed for the generated C." The proved C claims in Challenge.lean
(printed, printedVerify, printedTime) are about the syntax trees in a
semantics of a fragment of C: correctness and constant time, not
unforgeability of the generated C, and not secret-wiping / zeroization
of the compiled code. SOUNDNESS chain step 7: "The C text in code/, as
clang reads it, equals its trees. Checked. The compiled code is
tested." So: no unforgeability claim and no secret-wiping claim for
the generated C. Present in the note only as an explicit non-claim.

## Finding 4: binary call model to Sail (side gap c) ABSENT, as claimed

SOUNDNESS.md line 5: "Note 000015 proves, under conditions, that steps
of its model are steps of the Sail models. Our definition of a call on
the model, however, is only tested, and no theorem composes such calls
with runs of Sail."
SOUNDNESS.md chain step 5: "In our calls, callbacks and hash calls are
separate steps, and the composition with runs of Sail is not proved."
So a step-level refinement (in note 000015, under conditions Call.Ready
does not require) exists; a theorem connecting this note's binary call
model (whole calls, with callbacks) to the Sail processor specs does
not. Absent at statement level.

## Draft verdict

BREAK candidate, for the concrete-security claim of Note 000007.

- The advertised claim is a Lean security proof for ML-DSA stated for
  the binary bytes, classical and quantum. The proved statements bound
  only the reductions' oracle-query counts. With no bound on total
  running time anywhere in the statements, and the note's own priced
  quantum reduction at ML-DSA-44 costing 2^165 field multiplications
  against a 2^112 direct MLWE break and 2^107.6 MSIS break, the
  reduction is slower than breaking the scheme directly at the
  smallest parameter set. That is the central case of the claim, not
  an excluded edge case: ML-DSA-44 is one of the three sets the title
  covers, and the missing bound is missing for all three.
- Separate line, stated plainly: the bare logical implications
  (unforgeable, unforgeableQ, unforgeableC as Props) are not shown
  false. They are true-but-vacuous as concrete security: they relate
  forgery probability to the advantages of named reductions whose
  efficiency is asserted in prose, scanned and tested, never proved.
- PARTIAL is the fallback classification, and it turns on one reading:
  the note discloses the gap itself, in the README, the intro and
  SOUNDNESS.md, in plain words. If the claim is read as including its
  own disclosures, the note is an honest statement of a weaker result
  than its title and index packaging advertise, which is PARTIAL
  territory (weakened statement, disclosed). If the claim is read as
  the advertised concrete-security guarantee, it is BREAK. My
  adjudication: BREAK for the concrete-security claim, because the
  disclosure does not repair the statement; a reader who stops at the
  title, the index line or the theorem names gets a guarantee the
  theorems do not contain, and the missing bound is what makes a
  reduction a security proof at all.
- Side gaps: all three confirmed at statement level (MSIS 445,441 vs
  380,930 at -44; no C unforgeability or zeroization claim; no
  call-to-Sail composition theorem). Each is disclosed in the note;
  each narrows what the headline promises.
- Verdict lock 17 BREAK / 15 PASS: untouched by this draft. Any board
  change waits for Daniyel's word after he sees this note.
- Scope limits of this audit: statement extraction and hash pinning
  only; no lake build was run, so kernel acceptance of the proofs is
  taken from the note's own check records, not independently replayed.
  Lattice attack costs were not recomputed; every cost figure above
  is the note's own, from SOUNDNESS.md at the pin.

## Extra statement-level detail (found in adjudication, verified in source)

The classical Secure is weaker than the quantum SecureQ in one more
way: its predicate P bounds only the SelfTargetMSIS solver,

    fun A g c => ∀ sb M t, Prog.Budget (fun _ => 1) ((red A g).solve sb M t) c

It places no Budget bound at all on (red A g).dist (the MLWE
distinguisher) or on (red A g).short (the MSIS solver). SecureQ bounds
all three. So in the classical headline theorem, two of the three
reductions are not even query-counted, let alone time-bounded. The
Pins.lean `levels` instantiation has the same shape (only .solve, at
2^84). This strengthens Finding 1; it does not change the verdict.

## Hydrogen second opinion (verdict-grade, 2026-12-24, at Daniyel's tap)

google/gemini-4-hydrogen, effort medium, no token cap. Cost
$0.0638385 (7,084 in / 7,095 out). Cumulative OpenRouter spend about
$23.93 of the $25 cap; the $24.90 stop line was not approached.
Hydrogen was given the full audit draft plus ComplexDef.lean in full,
the file Helium never saw, and was asked to break the verdict.

Hydrogen: CONFIRM. (1) No running-time or total-cost bound is a
hypothesis or conclusion of unforgeable, unforgeableQ or
unforgeableC, with SecureC checked directly this time: Within bounds
only oracle queries, at cost 1 capped at c and at cost 0 capped at s
for superposition calls. (2) BREAK is the stronger reading: lattice
problems are not information-theoretically hard, so a reduction with
no time bound is vacuous as concrete security, and the note's own
priced costs at ML-DSA-44 exceed its own direct-break estimates
anyway. PARTIAL is the weaker fallback on the disclosure reading.
(3) The classical-Secure asymmetry reading is correct and matters as
a secondary finding; it does not independently drive the verdict.
(4) Two precision gaps in the draft, neither moving the verdict.

Adjudication: I accept (1), (2) and (3); all three match the pinned
sources, and (1) now rests on two independent direct reads of
ComplexDef.lean (mine and Hydrogen's). I accept both (4) gaps and
fixed them in the draft above: the budget sentence now states the
Within 0 s and (fun _ => 0) superposition budgets explicitly, and the
levels / countedQ instantiations are now quoted verbatim, with
Target.Real.Tight named as not relied on. No claim of Hydrogen's was
rejected. The draft verdict stands, hardened: BREAK candidate for the
concrete-security claim, PARTIAL as the named fallback.

## Helium second opinion

google/gemini-helium, effort minimal, no token cap. Cost $0.0162405.
Cumulative OpenRouter spend about $23.87 of the $25 cap (was about
$23.85 after the take-on call); the $24.90 stop line was not
approached. Key balance checked live before the call: $3.04 used of
$50, $46.96 remaining.

Helium's answers: (1) No running-time or total-cost bound is a
hypothesis or conclusion of Secure or SecureQ; both constrain only
oracle-query and call counts. (2) The BREAK-for-concrete-security /
PARTIAL-as-fallback verdict holds up: without a time bound the
theorem is an information-theoretic query-count reduction, not a
concrete-security bound. (3) It flagged the classical-Secure asymmetry
above, and noted SecureC was not in its excerpt so it could not
verify that definition directly.

Adjudication: I accept (1) and (2); they match the primary artifacts.
I accept (3)'s asymmetry finding after verifying it in Stmt.lean
myself (recorded above). I reject Helium's SecureC caveat as a gap in
this audit: SecureC was checked directly here in
lean/common/Signer/ComplexDef.lean before the call, and its Within
predicate is query budgets only ("The three solvers of B make at most
n queries"). Helium simply was not given that file; the finding stands
on the pinned source, not on Helium's word.
