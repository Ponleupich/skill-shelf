# 00 — The Moves, Power-Ups, Skeleton, Chains & Prompt Compiler

The engine behind every prompt in packs 01–10. Read this once; then every prompt in the library reads as a variation of these eight moves — six from Lauren Tan, two added in v2 (the Edge and the Ruthless Checker).

**Source:** Lauren Tan (@poteto) — 20 rules livestream (19 Dec 2026). The 20 rules are summarised in the moves table below.

---

## The 8 Moves (what every good prompt is actually doing)

| # | Move | The line | What it stops |
|---|---|---|---|
| 1 | **Restate** | "Restate what I want in 5 short points. Do not start. End with: Did I get that right?" | Building the wrong thing from a long ramble |
| 2 | **Grill** | "Interview me. One question at a time, with your recommended answer. Do not build until I say aligned." | Vague asks, hidden assumptions |
| 3 | **Vocabulary** | "Give me the terms a professional would use for this." | You describing the problem in the wrong words |
| 4 | **Stranger** | "You did not build this. Score it out of 10 as a first-time customer. No praise." | Polite scores from the builder |
| 5 | **Scope-lock** | "Fix only this. Do not rewrite unrelated work." | The correction spiral |
| 6 | **Handoff** | "Write a handoff note: done, decided, tried-and-failed, first step, links." | Fresh chats re-trying dead ends |
| 7 | **The Edge** | "Where's the unfair advantage? One sentence or say NO EDGE." → `12-unfair-advantage.md` | Busywork that is correct and worth nothing |
| 8 | **The Ruthless Checker** | "You did not build this. 5 hats. Score /10. Quote the line. ONE fix. SHIP/FIX/KILL." → `13-ruthless-checker.md` | Polite reviews, blind builders, shipped slop |

## The 5 Power-Ups (one line, end of any prompt)

1. **NO-PRAISE** — `Do not praise anything weak. If it is mediocre, say mediocre.` → reviews, critiques, scores.
2. **SCOPE-LOCK** — `Fix only this. Do not rewrite unrelated work.` → every correction, every fix.
3. **ASSUMPTIONS** — `List every assumption you made, marked VERIFIED or UNVERIFIED, before your answer.` → briefs, numbers, research.
4. **10X** — `Show me the 10x version next to the safe version — same effort, bigger swing.` → creative + strategic work.
5. **KILL-IT** — `Argue the case for doing nothing. If doing nothing wins, say so.` → big decisions, new features, new spend.

**Rule:** one power-up per prompt, two max. Five = the model starts negotiating with you.

## The Universal Skeleton

```text
[ROLE] You are [senior X who has done Y]. You did not build this and you owe me no politeness.
[INPUT] Here is what I have: [PASTE].
[RULES] Ask me at most 3 questions, one at a time, each with your recommended answer, before working.
        Do not invent facts, numbers, reviews or proof. If something is missing, say it is missing and mark it.
[OUTPUT] Give me exactly: [SHAPE — 5 bullets / table / one section / JSON / file].
[STAKES] If this is wrong, the cost is [WHAT BREAKS — lost client, wrong price on a live page, broken deploy].
```

If a prompt you write lacks **INPUT** or **OUTPUT**, it will come back generic. If it lacks **STAKES**, it comes back soft.

## The 10 Chains (multi-prompt recipes)

Each chain is a short sequence. Each step is one prompt, one job. Don't skip steps 1 and last. **Every chain ends the same way:** Ruthless Checker (13 #2) → fix the ONE fix → re-score (13 #5) → Edge Pass (12 #1).

### 1. Ship a landing page
1. **Grill the offer** (04 #1) — align on what we sell, to whom, promise, proof.
2. **Research brief only** (05 #1) — what the customer searches, what proof exists, what's missing.
3. **3 angles** (02 #3) → pick one.
4. **Hero copy only** (02 #5) — one section at a time.
5. **Design brief before pixels** (03 #1) → **art direction locked** (03 #3).
6. **Stranger score** (11 #1) → fix the ONE thing named.

### 2. Ship a feature (code)
1. **Grill the spec** (01 #1).
2. **Map the codebase** (01 #2) — files, entry points, data, where the change goes.
3. **Plan + rollback** (01 #3) → **Scope-lock build** (01 #4).
4. **Verify in the browser** (11 #5 gate).
5. **Fresh code review** (01 #10).
6. **Handoff note** (00 — Handoff prompt below).

### 3. Publish a winning article
1. **Search intent brief** (02 #15).
2. **Outline** (02 #15) → **draft in sections** (02 #5 pattern).
3. **Humanizer pass** (02 #8).
4. **Fact-check my draft** (05 #3).
5. **Title / meta** (02 #4).

### 4. Design a deck
1. **Message grill** (04 #1, one-page version) → one sentence: the deck's one job.
2. **Slide map** (03 #11) — 1 idea, 1 visual, ≤7 words per slide.
3. **Design brief** (03 #1) → **tokens** (03 #10).
4. **Visual QA scorecard** (11 #4).

### 5. Launch an offer
1. **Offer surgery** (04 #5).
2. **Proof hunt** (05 #4 — what customers actually say / what proof we have).
3. **Pricing stress test** (04 #6).
4. **Page copy** (02 #5) → **Stranger score** (11 #1).

### 6. Fix anything broken (site, bot, workflow, deal)
1. **Restate the problem** (Move 1).
2. **Reproduce → 5 whys** (01 #7, #8).
3. **Scope-lock fix** (01 #4).
4. **Verify** (11 gate).
5. **One-line postmortem** (below).

### 7. Hire an agent for a job
1. **One-job design** (07 #7).
2. **Write a skill from a transcript** (10 #1).
3. **Delegation brief** (10 #4).
4. **Check the work** (11 #1 / #5).
5. **Performance review** (10 #7).

### 8. Weekly review
1. **Numbers on the table** (08 #1 or #5).
2. **Kill list** (04 #12).
3. **3 next moves** (04 #2 micro-memo).
4. **Handoff note** (below).

### 9. Zero-to-Hero (the whole project, 0 → shipped)
1. **Zero-to-Hero protocol** (01 #16) — grill → map → plan+rollback → threat model → scaffold → slices → verify → Ruthless Checker → ship gate → edge pass + handoff.
2. **Threat model** (01 #21) — mandatory when it touches auth, money, user data or anything public.
3. **Definition of Done** (01 #22, Mode A) — written before code.
4. If it splits: **Swarm decision** (01 #17) → **swarm brief pack** (01 #18) → **integration & proof** (01 #19).
5. **Stability review** (01 #20) + **Ruthless Checker** (13 #2) → fix ONE → re-score (13 #5) → **ship gate** (11 #5).
6. **Edge Pass** (12 #1) + **handoff note** (below).

### 10. Swarm a big build (parallel workers, one integrator)
1. **Swarm decision** (01 #17) — only if 3+ independent slices with separate files and separate checks.
2. **Swarm brief pack** (01 #18) — contract + one brief per slice, each with a grep-able completion symbol.
3. Workers build in parallel; the coordinator does not do their work.
4. **Integration & proof** (01 #19) — grep every symbol; never trust "done"; re-post dead slices.
5. **Ruthless Checker** (13 #2) → fix ONE → re-score (13 #5) → **ship gate** (11 #5) → **Edge Pass** (12 #1).

---

## Standing prompts you can keep in a bot's instructions

### Handoff note (end of any session)
```text
Stop here. Write a handoff note for the next session. Include only:
- Done:
- Decided:
- Tried and failed (do not repeat):
- First step next session:
- Exact links, files or IDs that must not be guessed:

No new ideas, no pep talk. Short enough to paste at the top of tomorrow's chat.
```

### One-line postmortem (after any fix)
```text
One line each, no story: what broke, root cause, what changed, what stops it coming back.
```

### Standing modes (Rule 10)
```text
Use normal effort for drafts, summaries and lookups. Use max effort only for code, hard decisions, or long research briefs. Tell me in one line which you used and why.
```

### The secret break (Rule 19)
```text
Stop. This thread is looping. Write the handoff note, and I will start a fresh chat with it.
```

---

## The 60-second Prompt Compiler (write a NEW prompt from nothing)

Answer 7 fill-ins → you have a prompt worth keeping:

```text
1. JOB: one sentence a stranger could repeat → ______________________
2. ROLE: who is talking to me → a senior ______ who has ______
3. INPUT: what I paste → ______________________ (bracketed)
4. FIRST MOVE: grill / restate / research-first / draft-now → ______
5. RULES (3–6): what bad work looks like here → no ______, no ______, no ______
6. OUTPUT SHAPE: lines / bullets / table columns / file → ____________
7. STAKES: if wrong, what breaks → ______________________
```

Then run it through the **Prompt Quality Gate** (`11-scorecards.md` #8) before keeping it.

## Prompt hygiene (what to do when a prompt misbehaves)

| Symptom | Fix |
|---|---|
| Answer is generic | Add INPUT or stakes. Role alone never saves a prompt. |
| Model asks 15 questions | "Ask me at most 3 questions, one at a time, each with your recommended answer." |
| It built before you said go | Add: "Do not build, write code, or decide rules until I say aligned." |
| It praised weak work | Add NO-PRAISE power-up. |
| It rewrote everything | Add SCOPE-LOCK power-up. |
| It invented facts | Add: "Do not invent facts, numbers, reviews or proof. If missing, say missing and mark it." |
| It looped | Secret break + handoff note. |
| Same miss 3 times | Rule 15: narrow the job, or replace the prompt/agent — never keep patching. |
| It got slower/verbose | "Give me the summary in three lines. Pretend my brain is tired." |
