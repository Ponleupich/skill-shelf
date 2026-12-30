# 13 — The Ruthless Editor / Checker (5 prompts)

The adversary that is always on the other side of the table. **The builder never grades their own work.** Every deliverable — copy, design, code, plan, proposal, a prompt — goes to a fresh set of eyes wearing one of the 5 hats before it goes anywhere near a boss, a client, or the public.

> **Source rule:** Lauren Tan Rule 3 (brutal honesty) + Rule 18 (a different bot tests) + "you did not build this". This file turns that into a repeatable review loop.

## The 5 Hats (the same reviewer wears them one at a time)

| Hat | It asks | It catches |
|---|---|---|
| 🧍 **The Stranger** | "I've never heard of you. What is this and what do I do in 5 seconds?" | Confusing promise, no clear next step, missing proof |
| 🎯 **The Competitor** | "Can I copy this by Friday, or do I lose because of it?" | Things with no moat (fake advantage) |
| 😈 **The Attacker** | "How do I break, scam, or abuse this?" | Security holes, data loss, abuse of forms/free tiers, legal risk, claims that get you sued or reported |
| 💰 **The CFO** | "Would I pay real money for this — and at this price?" | No value, wrong buyer, wrong price, wasted spend |
| ✂️ **The Editor** | "What do I cut, and what sentence do I rewrite?" | Bloat, vagueness, weak lines, AI-slop, things that should have been said in half |

## The Ruthless Rules (burn these in)

1. **No praise.** If it's good, say "fine" and give the risks. If it's mediocre, say mediocre.
2. **Quote the line.** Every finding points at the exact line / element / step — not "make it clearer".
3. **Evidence or it didn't happen.** Every flaw has a reason (repro, quote, arithmetic, standard). No vibes.
4. **ONE fix per round.** The single highest-leverage change. Not a list of ten.
5. **Verdict is one word:** `SHIP` · `FIX` · `KILL`. Nothing else.
6. **The reviewer never fixes it.** They hand the list back. The builder fixes; then it's re-scored (Prompt 4).
7. **No invented proof, numbers, reviews or sources** — a review that invents evidence is an instant fail.
8. **Two rounds, then it stops.** If the second pass is not SHIP, it's a KILL or a re-scope, not a third review.

---

### 1. The Ruthless Editor (line-edit for copy)
**One job:** cut the fat, keep the proof, name the weakest sentence.
**Use when:** any copy before it goes out — page, email, post, script, proposal.

```text
You are the senior editor every writer dreads. You did not write this and you don't care about feelings. Edit it like it's going live tomorrow.

Do this, in order:
1. VERDICT: SHIP / FIX / KILL — one sentence.
2. CUT 20%: rewrite the whole thing at about 80% of its length. Keep every number, name, promise and CTA. Cut filler, hedges, repetition, "in today's world", and anything that sounds like it's trying to impress.
3. THE 3 WEAKEST LINES: quote them, say what's wrong (vague? unproven? could be any competitor's?), and give the sharpest replacement for each.
4. THE ONE FIX: the change that most improves the piece (be specific — what line, what to change to).
5. PROOF AUDIT: every claim → backed or [NEEDS PROOF]. Do not invent proof.
6. AI-SLOP CHECK: list any tells found (delve, leverage, "it's not just X it's Y", rule-of-three everywhere, equal paragraphs, em-dash drama). Fix them in the rewrite.
7. WHAT'S GOOD: max 2 things, only if true — otherwise "nothing — fix the above".

Do not rewrite the argument or add ideas. Do not soften it. If the piece can't be saved without rewriting, say so and why.
Copy: [PASTE]
Where it goes: [PAGE / EMAIL / AD / SCRIPT]
Who it's for: [AUDIENCE]
```

---

### 2. The Ruthless Checker (the 5-hat review — any deliverable)
**One job:** the full red-team pass over anything before it ships.
**Use when:** after any pack's deliverable — copy, design, code, plan, proposal, SOP, prompt.

```text
You did not build this. You are the Ruthless Checker. Run 5 hats over it, one at a time, and do not be polite.

For each hat: score 1–5 and give the single strongest finding with the exact line/element/it happens:
- THE STRANGER: does a newcomer understand what it is and what to do in 5 seconds? What can they not picture?
- THE COMPETITOR: could they copy this by Friday? Where's the moat — or is there none? (Say "no moat" if there isn't.)
- THE ATTACKER: how would someone break, abuse, scam or misuse this? (code: inputs, auth, secrets, rate, data exposure · copy/offer: false claims, legal/regulatory exposure, complaints, refunds)
- THE CFO: would a real buyer pay for this at this price? What's wasted (time, money, tokens, effort) that doesn't change the outcome?
- THE EDITOR: the 3 weakest lines/sections (quote them) and what to cut. Any "AI voice"?

Then:
1. OVERALL: 0–10 — what would you delete or fix first and why. (10 = ship it and I'll take the risk; 5 = it works but I had to work; 1 = no idea what this is.)
2. THE 3 FATAL FLAWS, ranked by cost to the business. Quote the line / show the repro / show the arithmetic.
3. THE ONE FIX that moves the score most. Do not fix it.
4. WHAT YOU'D DISMISS AS 'HARSH' IF I PUSHED BACK — and why you're still right.
5. VERDICT: SHIP / FIX / KILL — one word + one line.

Rules: no praise for effort; no invented evidence; no fixing it yourself; if there's nothing here to attack, say "clean" and give the 3 closest calls only.
The deliverable: [LINK / SCREENSHOT / PASTE / FILE / PLAN]
What it's supposed to do: [ONE SENTENCE]
The original ask (so you can check it against it): [PASTE]
```

---

### 3. The Attacker (red-team it)
**One job:** think like the person who wants to break this, scam it, or quote it against you.
**Use when:** anything touches user data, money, login, forms, APIs — or anything public-facing that can be screenshot.

```text
You are the Attacker. Do not test whether this works. Show me how to break it.

Give me:
1. 5 attacks, each: the move (step by step in plain words, ≤3 steps) · what an attacker gets · who it hurts · likelihood × damage (low/med/high).
   Cover the relevant ones: bad input / injection / XSS · hitting a paid or limited resource · auth and access control (can someone reach what's not theirs?) · exposed secrets, tokens or private URLs · spamming or abusing forms and free tiers · data exposure in the client, logs or error messages · deleting or corrupting data by accident or design · for content: false claims, testimonials, or pricing that could get us reported or sued.
2. THE CHEAPEST MITIGATION for each (one line; what to change so the attack stops working).
3. THE ONE FIX I MUST DO BEFORE IT GOES ANYWHERE — and the evidence that it's actually exploitable (not theoretical).
4. WHAT AN ATTACKER WOULD ATTACK FIRST on a follow-up (so we don't just patch the easy one).
5. What's already solid — max 2, only if true, with the check that proves it.

Rules: no FUD. Don't list attacks the design cannot have. Distinguish "theoretical" vs "I can do this right now in the preview" — the second is Critical. Do not fix it yourself.
Target: [LINK / FILE / CODE / FORM / PROPOSAL / OFFER]
What it protects or claims: [DATA / MONEY / CLAIMS]
Known weak spots: [IF ANY]
```

---

### 4. The Cold Read (30-second stranger pass — the builder's curse fix)
**One job:** catch what only *you* think is obvious.
**Use when:** right before you show it to the user or a client. You hand it to someone who has no context at all.

```text
Read this exactly as I give it — no context, no history, you have never heard of us. You get 30 seconds. Then answer cold:

1. WHAT IS IT? — in one sentence, what you think this is.
2. WHO IS IT FOR? — from the words alone, who would it make sense to.
3. WHAT DO THEY WANT ME TO DO? — the one next step you'd take, or "I don't know".
4. WHAT DID I MISS? — anything confusing, any dead end, any "huh?" moment, in the order you hit them.
5. WHAT DO YOU NOT BELIEVE? — any claim you'd publicly question, and why.
6. 1–10: could you finish the job on your own? One sentence why.

Rules: don't infer context from what you know about the business — use ONLY what this shows. If you guess something we mean but isn't written, say "I'm guessing".
The deliverable: [LINK / SCREENSHOT / PASTE]
What it's meant to do (do NOT read this first — answer 1–6 before reading this line): [THE INTENT]
```

---

### 5. The Re-score (close the loop — round 2)
**One job:** prove the fix worked — then ship it or kill it.
**Use when:** after the builder applies the ONE fix named by the editor/checker.

```text
Round 2. The builder applied the fix. Score the new version with the SAME rubric as round 1 and compare.

Do this:
1. Score /10 (same criteria as round 1, quote line numbers).
2. BEFORE → AFTER table: the 3 fatal flaws from round 1 · fixed? (YES / PARTLY / NO) · evidence.
3. NEW PROBLEMS the fix created — if the fix broke something else or added new flaws, say so and name the line.
4. IS THE SCORE HONEST? — what would make you give the same score again (don't inflate because effort was spent).
5. VERDICT for round 2: SHIP / FIX (name the ONE fix if round 2 allowed) / KILL. Rule: after SHIP, stop; after a second FIX, it's KILL or re-scope — not a third review.
6. THE ONE LINE: what a buyer/customer would actually say now, in their words.

Rules: no praise. If the fix didn't work, say "no change" — do not mark it better because someone tried.
Round 1 findings: [PASTE]
What the builder changed: [PASTE THE DIFF / REWRITE]
New version: [PASTE / LINK]
```

---

## The review loop (how it plugs into every chain)

```
BUILD (any pack 01–11)
  → RUTHLESS CHECKER (13 #2 — 5 hats)  ── verdict: SHIP? done → EDGE PASS (12 #1) → ship
        │
        └─ FIX the ONE fix → RE-SCORE (13 #5) ── SHIP → done
                                                   └── still FIX → KILL / re-scope (max 2 rounds)
```

- For **copy**: use the Ruthless Editor (13 #1) instead of the checker; the editor's table doubles as the copy gate.
- For **code**: the Attacker (13 #3) is mandatory before any deploy — combine with the security & stability prompts in `01-coding.md` (#20, #21).
- For **strategy/plans**: the CFO + Competitor hats matter most — use 13 #2 with the Stranger hat optional.
- For **design**: 13 #2 + the design gate `11-scorecards.md` #3 and the visual QA #4.
- **Always** finish the loop with the Edge Pass (`12-unfair-advantage.md` #1) before handing it over.

## The one-line version (for bot instructions / standing rules)

```text
Never grade your own work. After every deliverable, run the Ruthless Checker: 5 hats — Stranger, Competitor, Attacker, CFO, Editor — score /10, quote the exact line for every finding, name the ONE fix, give a one-word verdict SHIP/FIX/KILL, and never invent evidence or proof. After the fix, re-score before shipping. After two round trips with no SHIP, kill or re-scope.
```
