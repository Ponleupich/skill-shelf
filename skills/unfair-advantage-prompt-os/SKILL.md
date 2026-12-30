---
name: unfair-advantage-prompt-os
description: "Use when writing, picking or stress-testing a prompt for any job — coding, copywriting, design, strategy, research, sales, ops, money, learning, life, agent-building. v2 re-engineered: 139 prompts, 6 laws, 5 power-ups, 7 edge questions, 5-hat Ruthless Checker, security-first & stability-first coding, 0→Hero protocol, /swarm. Every deliverable ends with an unfair advantage + a ruthless check."
---

# Lauren Tan Prompt OS — v2 (handover edition)

Built on Lauren Tan (@poteto)'s 20 rules (the rules themselves are summarised in `references/00-moves-chains.md`). **v2 re-engineers the method into three guarantees:**

1. **The work is right** — interview-first prompts, one job each, brutal stranger review.
2. **The work has an edge** — every deliverable ends with the Unfair Advantage layer (`12-unfair-advantage.md`).
3. **The work survives** — a Ruthless Editor/Checker (`13-ruthless-checker.md`) red-teams everything, and coding is security-first, stability-first, 0→Hero, with `/swarm` used only when it pays.

## Files (139 prompts + 10 gates)

| File | Contents |
|---|---|
| `references/00-moves-chains.md` | 8 moves · 5 power-ups · universal skeleton · 10 chains · 60-second prompt compiler · prompt hygiene |
| `references/01-coding.md` | **22** — security-first & stability-first, Zero-to-Hero, `/swarm` decision/briefs/integration, threat model, DoD audit |
| `references/02-content-copy.md` | 16 — copy, SEO, emails, social, scripts |
| `references/03-design.md` | 13 — design briefs, art direction, critique, tokens, decks |
| `references/04-strategy-offers.md` | 13 — decisions, positioning, offers, pricing, kill list |
| `references/05-research.md` | 8 — briefs, market scan, fact-check, triangulate |
| `references/06-sales-client.md` | 10 — discovery, proposals, objections, bad news, negotiate |
| `references/07-ops-automation.md` | 11 — SOPs, automation, delegations, weekly review |
| `references/08-money-finance.md` | 8 — unit economics, pricing math, budgets, scenarios |
| `references/09-learning-career.md` | 8 — learn fast, quiz, teach back, career moves |
| `references/10-agent-wrangling.md` | 12 — skill files, agent briefs, guardrails, reviews, prompt A/B |
| `references/11-scorecards.md` | **10 gates** — stranger score, copy gate, design gate, visual QA, ship gate, code review, verdict, prompt quality, **security & stability gate (#9)**, **completion certificate (#10)** |
| `references/12-unfair-advantage.md` | **5 — the Edge layer:** Edge Pass (bolt-on), Unfair Advantage Audit, Arbitrage scan, Leverage Ladder, Edge Sentence |
| `references/13-ruthless-checker.md` | **5 — the Ruthless Editor/Checker:** Ruthless Editor (copy), 5-hat Checker, Attacker red-team, Cold Read, Re-score (round 2) |
| `references/14-life-unfair-advantage.md` | **8 — the Life layer (for one person):** Life Edge Audit, Time leverage audit, Skill stacking, Habit system, The ask (raise/rate/referral), Life decision memo, Network ask ladder, Life admin audit |

## The 6 Laws (never break)

1. **Never prompt cold.** First prompt is a conversation: "Grill me" or "Restate my ramble". Build later.
2. **Builder never grades.** A fresh pair of eyes — the Ruthless Checker (5 hats) — before anything ships.
3. **One prompt, one job.** If it has two "and"s, split it.
4. **Always name the cost of being wrong.** Stakes raise quality more than any adjective.
5. **Every answer owes an edge.** Finish the Edge Sentence — *"This is unfair because we ___ which others can't copy without ___"* — or say **NO EDGE YET**. Correct but worthless is still worthless.
6. **Security before speed, stability before features.** Nothing touching auth, money, user data or the public ships without the threat model (#21), stability review (#20), Security & Stability gate (#9) and a proven rollback.

## The 5 Hats (the Ruthless Checker — always on the other side)

| 🧍 Stranger | 🎯 Competitor | 😈 Attacker | 💰 CFO | ✂️ Editor |
|---|---|---|---|---|
| "Never heard of you — what is this and what do I do in 5 seconds?" | "Can I copy it by Friday, or do I lose?" | "How do I break, scam or abuse this?" | "Would I pay real money at this price?" | "What do I cut, what line do I rewrite?" |
| Confusing promise, no ask, missing proof | Fake moat, copyable edge | Security holes, data loss, legal/claim risk | No value, wrong buyer, wasted spend | Bloat, vagueness, AI-slop |

**Ruthless rules:** no praise · quote the exact line · evidence or it didn't happen · ONE fix per round · verdict one word `SHIP` / `FIX` / `KILL` · the reviewer never fixes it · no invented proof · **two rounds max, then kill or re-scope.**

**The loop:** build → Checker (13 #2) → fix the ONE fix → Re-score (13 #5) → SHIP → Edge Pass (12 #1).

## The 7 Edge Questions (run over every plan or deliverable)

1. Where does this **compound**? 2. What's **made once, used or sold many**? 3. What's **still done by hand that an agent can do**? 4. What does **everyone else skip** that we can own? 5. What's the **10x version at the same effort**? 6. What do we **already own** that this reuses? 7. **Where's the distribution** — how do the right 1,000 people see it?

- **Before starting any deliverable** → Arbitrage scan (12 #3): one-off or asset?
- **After finishing anything** → Edge Pass (12 #1) — the last step of every chain.
- **Monthly/quarterly** → Unfair Advantage Audit (12 #2). **Offers/pitches** → Edge Sentence (12 #5).

## Coding: security & stability first — the Zero-to-Hero protocol (01 #16–22)

**The 10 non-negotiables (standing instruction for any coding bot):** validate & escape all input server-side · auth & permissions checked server-side on every route (hidden buttons are not access control) · no secrets in client/bundle/logs/errors · least privilege for DB/keys · rate limits, spam guard, size caps, timeouts · every call has an error path, no white screens, no stack traces to users · deletes scoped, destructive actions confirm, writes idempotent, backups restored once · rollback written and tested before deploy · measure before optimizing · ship then watch (log/alert/health check — "nobody" is a FAIL).

**Zero-to-Hero phases** (01 #16 — stop and show PASS evidence every phase, never move on a red check):
`0 fixed grill (spec + done means)` → `1 map codebase/host/integrations` → `2 plan + risk table + rollback` → `3 threat model (#21, mandatory if auth/money/user data/public)` → `4 scaffold end-to-end that runs` → `5 build vertical slices (swarm if it splits)` → `6 verify done-means + stability review (#20) + security gate (11 #9)` → `7 Ruthless Checker (13 #2) → fix ONE → re-score (13 #5)` → `8 ship gate (11 #5) → deploy → live check + watch` → `9 edge pass (12 #1) + handoff + completion certificate (11 #10)`.

**When to `/swarm` (parallel agents) — the strategic split**

| Swarm when… | Never swarm when… |
|---|---|
| 3+ independent slices, each with its own files and own checkable "done" (pages, APIs, modules, audits) | One file, one flow, one bug, or anything linear |
| Two workers would not touch the same file | Workers would edit the same file (silent loss) |
| The build is big enough that serial runs hit context/time limits (0→Hero, multi-page, migration) | Small jobs — coordination costs more than the time saved (Rule 11) |
| A worker dying (429 / timeout) leaves the other slices intact | A worker dying takes the whole job with it |

**The swarm law:** coordinator never does the workers' work; workers never grade their own work; every brief is self-contained with a **grep-able completion symbol**; integration proves every symbol landed (a dead worker leaves zero trace); then Ruthless Checker → ship gate. → 01 #17 (decision) · #18 (brief pack) · #19 (integration & proof).

## The 8 Moves (what every good prompt is doing)

| # | Move | The line | Stops |
|---|---|---|---|
| 1 | Restate | "Restate what I want in 5 points. End with: Did I get that right?" | Building the wrong thing |
| 2 | Grill | "Interview me. One question at a time, with your recommended answer." | Vague asks |
| 3 | Vocabulary | "Give me the terms a professional would use." | Wrong words |
| 4 | Stranger | "You did not build this. Score /10. No praise." | Polite scores |
| 5 | Scope-lock | "Fix only this. Do not rewrite unrelated work." | Correction spiral |
| 6 | Handoff | "Handoff note: done, decided, tried-and-failed, first step, links." | Re-trying dead ends |
| 7 | **The Edge** | "Where's the unfair advantage? One sentence or NO EDGE." (12) | Correct, worthless work |
| 8 | **Ruthless Checker** | "5 hats. Quote the line. ONE fix. SHIP/FIX/KILL." (13) | Shipped slop |

## The 5 Power-Ups (bolt ONE line onto any prompt)
`NO-PRAISE` "Do not praise anything weak. If it is mediocre, say mediocre." · `SCOPE-LOCK` "Fix only this. Do not rewrite unrelated work." · `ASSUMPTIONS` "List every assumption, marked VERIFIED or UNVERIFIED." · `10X` "Show me the 10x version next to the safe version — same effort, bigger swing." · `KILL-IT` "Argue the case for doing nothing. If doing nothing wins, say so."

## The Universal Skeleton

```text
[ROLE] You are [a senior X who has done Y]. You did not build this and you owe me no politeness.
[INPUT] Here is what I have: [PASTE].
[RULES] Ask me at most 3 questions, one at a time, each with your recommended answer, before working.
        Do not invent facts, numbers, reviews or proof. If something is missing, say it is missing and mark it.
[OUTPUT] Give me exactly: [SHAPE — 5 bullets / table / one section / JSON / file].
[STAKES] If this is wrong, the cost is [WHAT BREAKS — a lost client, a wrong price on a live page, a broken deploy].
[EDGE]   After the answer: the one unfair advantage here, and the one move that makes it compound. Or "NO EDGE".
```

## Router — pick the pack

| If the job is… | Open | Say this first |
|---|---|---|
| Coding, debugging, review, shipping — 0→hero | `01-coding.md` | "Grill the spec" → Zero-to-Hero (#16) |
| Copy, content, SEO, social, email, scripts | `02-content-copy.md` | "Restate the brief → one angle" → Ruthless Editor (13 #1) after |
| Design, art direction, UI/UX, decks, tokens | `03-design.md` | "Design brief before pixels" → design gate (11 #3) |
| Strategy, offers, positioning, pricing, decisions | `04-strategy-offers.md` | "Grill the decision" or "Decision memo" |
| Market scan, competitor teardown, fact-check | `05-research.md` | "Research brief only" |
| Sales, proposals, objections, client emails | `06-sales-client.md` | "Discovery questions" |
| SOPs, automation, meetings, delegation | `07-ops-automation.md` | "Voice dump → SOP" |
| Money, unit economics, pricing math, budgets | `08-money-finance.md` | "Unit economics in one screen" |
| Learning, teaching, career moves | `09-learning-career.md` | "Learn this faster" |
| Writing prompts, bots, skills, agent handoffs | `10-agent-wrangling.md` | "Write a skill from a transcript" |
| Grading anything | `11-scorecards.md` | Stranger score / the right gate |
| **Where's the advantage? / is this a one-off or an asset?** | `12-unfair-advantage.md` | "Edge Pass" / "Arbitrage scan" |
| **Red-team it / editor pass / re-score after fix** | `13-ruthless-checker.md` | "Ruthless Checker (5 hats)" |
| **Your own life: time, skills, money, habits, decisions, network** | `14-life-unfair-advantage.md` | "Life Edge Audit" or "Time leverage audit" |

## The 10 Chains

Every chain ends the same way: **Ruthless Checker (13 #2) → fix ONE → re-score (13 #5) → Edge Pass (12 #1)**.

| Chain | Order |
|---|---|
| **Ship a landing page** | grill the offer (04) → research brief (05) → 3 angles (02) → hero copy only (02 #5) → design brief (03) → design gate → stranger score |
| **Ship a feature** | grill spec (01 #1) → map (01 #2) → plan+rollback (01 #3) → scope-lock build (01 #4) → verify → fresh review (01 #10) → stability (01 #20) |
| **Publish a winning article** | intent brief → outline → draft in sections → humanizer (02 #8) → fact-check (05 #5) → title/meta |
| **Design a deck** | message grill → slide map (03 #11) → design brief → tokens → visual QA (11 #4) |
| **Launch an offer** | offer surgery (04 #5) → proof hunt (05 #4) → pricing stress (04 #6) → page copy → stranger score |
| **Fix anything broken** | restate → reproduce → 5 whys (01 #7–8) → scope-lock fix → verify → one-line postmortem |
| **Hire an agent for a job** | one-job design (07 #7) → skill file (10 #1) → delegation brief (10 #4) → check the work → performance review (10 #7) |
| **Weekly review** | numbers (08) → kill list (04 #12) → 3 next moves → handoff note |
| **Zero-to-Hero** | 01 #16 phases → threat model #21 → (swarm #17–19 if it splits) → stability #20 → Checker → ship gate → Edge Pass → completion certificate (11 #10) |
| **Swarm a big build** | decision #17 → brief pack #18 → parallel workers → integration & proof #19 → Checker → ship gate → Edge Pass |

## How to answer when a job comes up

1. The user names a job → pick **one primary prompt** from the right pack; paste it with placeholders filled where you know the facts.
2. Need what only the user knows → **at most 3 questions**, one line each, with your recommended answer.
3. Multi-step job → run the **chain**, name the step ("Step 3 of 7").
4. Nothing is done until: **a gate passes** (11) → **a fresh Ruthless Checker says SHIP** (13) → **the Edge Pass answers** (12).
5. Coding job → Zero-to-Hero protocol (01 #16) unless they say otherwise; security & stability gates mandatory.

## Rules

- Paste verbatim; only change the `[SQUARE BRACKET]` words.
- Plain-word voice: short sentences, no jargon, no filler ("delve", "leverage", "it's not just X, it's Y").
- If a prompt fails twice — stop editing it. Replace the job (Rule 15).
- A prompt that worked on a real job gets added to the right pack + the index (the library rule).
- No invented proof, numbers, reviews or sources — ever. Gates hard-fail on this.
- Always ask before: sending, paying, deleting, publishing.
- **Blend order everywhere:** correct (rules) → ruthless (checker) → valuable (edge). Skipping the middle or the last step is how work ships broken or worthless.
