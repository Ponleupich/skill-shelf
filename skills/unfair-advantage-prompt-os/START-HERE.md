# Unfair Advantage Prompt OS — v2

**A skill for your AI that makes you dangerous.** 139 ready-to-paste prompts built on Lauren Tan's 20 rules · 6 laws · 5 hats · 7 edge questions · 10 chains · 10 gates.

> **In one sentence:** correct (the method) → ruthless (a checker that attacks your work) → valuable (every answer must name its unfair advantage) — or it isn't done.

This folder is a **skill** (a reusable instruction pack) for any AI — Claude, ChatGPT, Gemini, Claude Code, Codex, Cursor, Antigravity, anything. Drop it in, and your AI starts working with the method instead of just answering.

---

## What's inside

| File | What it's for |
|---|---|
| `START-HERE.md` | This page — install + first steps |
| `SKILL.md` | The core: the 6 laws, the 5 hats, the 7 edge questions, the router, the 10 chains |
| `references/00-moves-chains.md` | The engine: 8 moves, 5 power-ups, universal skeleton, 60-second prompt compiler, chains |
| `references/01-coding.md` | **22** — security-first, stability-first coding: Zero-to-Hero, `/swarm`, threat model, Definition of Done |
| `references/02-content-copy.md` | 16 — copy, emails, social, SEO, scripts |
| `references/03-design.md` | 13 — design briefs, art direction, critique, tokens, decks |
| `references/04-strategy-offers.md` | 13 — decisions, offers, pricing, positioning, kill list |
| `references/05-research.md` | 8 — research briefs, market scan, fact-check |
| `references/06-sales-client.md` | 10 — discovery, proposals, objections, negotiation |
| `references/07-ops-automation.md` | 11 — SOPs, automation, delegation, weekly review |
| `references/08-money-finance.md` | 8 — unit economics, budgets, pricing math, scenarios |
| `references/09-learning-career.md` | 8 — learn fast, quiz, teach back, career moves |
| `references/10-agent-wrangling.md` | 12 — skill files, agent briefs, guardrails, prompt A/B tests |
| `references/11-scorecards.md` | 10 gates — stranger score, copy gate, design gate, ship gate, security & stability gate, completion certificate |
| `references/12-unfair-advantage.md` | **5 — the Edge layer:** Edge Pass, Unfair Advantage Audit, Arbitrage scan, Leverage Ladder, Edge Sentence |
| `references/13-ruthless-checker.md` | **5 — the Ruthless Editor/Checker:** 5 hats, Attacker, Cold Read, Re-score |
| `references/14-life-unfair-advantage.md` | **8 — the Life layer:** Life Edge Audit, time leverage, skill stacking, habits, the ask, life decisions, network, life admin |

---

## Install — pick one (2 minutes)

### A. If you use an AI coding agent (Claude Code, Codex, Cursor, Antigravity, OpenCode…)
Copy **this whole folder** into that agent's skills directory, named `unfair-advantage-prompt-os`:

| Tool | Put the folder here |
|---|---|
| Claude Code | `~/.claude/skills/unfair-advantage-prompt-os/` (or `.claude/skills/…` inside a project) |
| Antigravity / Gemini | `~/.gemini/config/skills/unfair-advantage-prompt-os/` |
| OpenCode | `~/.config/opencode/skills/unfair-advantage-prompt-os/` |
| Codex / other | wherever that tool reads skills — or just point it at this folder |

Then in a chat: *"Use the unfair-advantage-prompt-os skill. Grill me on this idea: …"*

### B. If you use claude.ai, ChatGPT or Gemini web
Create a **Project** (Claude) or a **Custom GPT / Gem** (ChatGPT / Gemini), then:
1. Upload `SKILL.md` + `references/00-moves-chains.md`, `12-unfair-advantage.md`, `13-ruthless-checker.md` as knowledge (add more packs later as you need them).
2. Put this in the instructions box:
   > Use the Unfair Advantage Prompt OS. When I describe a job, pick the right prompt from the right pack, fill my placeholders, and tell me which file it came from. After any deliverable, run the Ruthless Checker (5 hats) — no praise, quote the line, ONE fix, verdict SHIP/FIX/KILL. Then the Edge Pass: the unfair advantage in one sentence or NO EDGE.
3. Paste a prompt from a pack, or just describe the job and ask which prompt fits.

### C. No setup at all
Open the pack you need below and copy any prompt into any AI. Change the `[SQUARE BRACKET]` words. Done.

### D. One-file option (`ALL-IN-ONE.md`)
If a tool can only take **one file** (chat upload, mobile, a Custom GPT, a Project), upload `ALL-IN-ONE.md` — every file of this pack merged in order — and paste the instruction line from section B above.

---

## How to use it (3 steps, every time)

1. **Pick the pack** — the router table below (or `SKILL.md` → Router).
2. **Copy the prompt verbatim** — change only what's in `[SQUARE BRACKETS]`.
3. **Follow the steps in order.** If the prompt says "wait for my yes" — wait. Then when work comes back:
   **gate (11) → Ruthless Checker (13 #2) → fix the ONE fix → re-score (13 #5) → Edge Pass (12 #1).**

### The router (which file for which job)

| If the job is… | Open | Say first |
|---|---|---|
| Coding, debugging, review, shipping anything | `01-coding.md` | "Grill the spec" → then Zero-to-Hero (#16) |
| Copy, content, emails, social, scripts | `02-content-copy.md` | "Restate the brief → one angle", then Ruthless Editor (13 #1) |
| Design, art direction, UI, decks | `03-design.md` | "Design brief before pixels" |
| Strategy, offers, pricing, decisions | `04-strategy-offers.md` | "Grill the decision" or "Decision memo" |
| Research, market scan, fact-check | `05-research.md` | "Research brief only" |
| Sales, proposals, objections | `06-sales-client.md` | "Discovery questions" |
| SOPs, automation, meetings | `07-ops-automation.md` | "Voice dump → SOP" |
| Money, unit economics, budgets | `08-money-finance.md` | "Unit economics in one screen" |
| Learning, career moves | `09-learning-career.md` | "Learn this faster" |
| Writing prompts, bots, agent briefs | `10-agent-wrangling.md` | "Write a skill from a transcript" |
| Grading anything | `11-scorecards.md` | the gate that fits |
| "Where's the advantage? Asset or one-off?" | `12-unfair-advantage.md` | "Edge Pass" / "Arbitrage scan" |
| "Red-team it / editor pass / re-score" | `13-ruthless-checker.md` | "Ruthless Checker (5 hats)" |
| **You** — time, skills, money, habits, decisions | `14-life-unfair-advantage.md` | "Life Edge Audit" |

---

## First 20 minutes (do these three today)

1. **Grill me before you build** (`00-moves-chains.md` / `02`… any pack has one). Paste your real project idea. Answer the questions — one at a time, each with a recommended answer, so you can just say "yes". You'll feel the difference immediately: the AI knows your job better than you described it.
2. **Run the Ruthless Checker on something you already made** (`13-ruthless-checker.md` #2). Paste a page, a proposal, a post, a plan. It will give you a score /10, 3 fatal flaws and ONE fix. Do the fix, then paste the Re-score prompt (#5).
3. **Do the Life Edge Audit** (`14-life-unfair-advantage.md` #1). Score your 6 levers 0–5, find the top 2 you're not using, pick the 30-day move.

---

## The cheat card (print this part)

### The 6 Laws
1. **Never prompt cold** — first prompt is a conversation ("grill me" / "restate my ramble"), not a build.
2. **Builder never grades** — a fresh pair of eyes (the 5-hat Ruthless Checker) before anything ships.
3. **One prompt, one job** — two "and"s = split it.
4. **Always name the cost of being wrong** — stakes raise quality more than any adjective.
5. **Every answer owes an edge** — the Edge Sentence, or **NO EDGE**.
6. **Security before speed, stability before features** — nothing touching logins, money or user data ships without the gates.

### The 5 Hats (the Ruthless Checker)
🧍 **Stranger** "What is this and what do I do in 5 seconds?" · 🎯 **Competitor** "Can I copy it by Friday?" · 😈 **Attacker** "How do I break, scam or abuse this?" · 💰 **CFO** "Would I pay real money for this?" · ✂️ **Editor** "What do I cut, what line do I rewrite?"

**Rules:** no praise · quote the line · evidence or it didn't happen · **ONE fix per round** · verdict `SHIP` / `FIX` / `KILL` · two rounds max, then kill or re-scope.

### The 7 Edge Questions
1. Where does this **compound**? 2. What's made once, used many? 3. What's still done by hand that an AI can do? 4. What does everyone else skip? 5. What's the 10x version at the same effort? 6. What do I already own that this reuses? 7. Where's the distribution?

**The Edge Sentence:** *"This is unfair because I/we ___ which others can't copy without ___."* Can't finish it? Write **NO EDGE YET**.

### The 5 Power-Ups (bolt ONE line onto any prompt)
`NO-PRAISE` "Do not praise anything weak. If it's mediocre, say mediocre." · `SCOPE-LOCK` "Fix only this. Do not rewrite unrelated work." · `ASSUMPTIONS` "List every assumption, marked VERIFIED or UNVERIFIED." · `10X` "Show me the 10x version next to the safe version — same effort, bigger swing." · `KILL-IT` "Argue the case for doing nothing. If doing nothing wins, say so."

### Your default skeleton (when no prompt fits — write your own in 60 seconds)

```text
[ROLE] You are [a senior X who has done Y]. You did not build this and you owe me no politeness.
[INPUT] Here is what I have: [PASTE].
[RULES] Ask me at most 3 questions, one at a time, each with your recommended answer, before working.
        Do not invent facts, numbers, reviews or proof. If something is missing, say it is missing and mark it.
[OUTPUT] Give me exactly: [SHAPE — 5 bullets / table / one section / JSON / file].
[STAKES] If this is wrong, the cost is [WHAT BREAKS].
[EDGE]   After the answer: the one unfair advantage here, and the one move that makes it compound. Or "NO EDGE".
```

---

## If you only read one file after this

`references/00-moves-chains.md` (10 min) — the 8 moves, 5 power-ups, the 10 chains, the prompt compiler, and the "what to do when a prompt misbehaves" table. Then `12-unfair-advantage.md` and `13-ruthless-checker.md` (the two layers that make it more than a prompt list).

## Good to know (common sense)

- **Don't paste secrets** — passwords, API keys, ID numbers, bank details — into any AI tool, including with these prompts. The prompts ask for facts, never credentials.
- **The prompts ask questions first. Answer them.** Quality comes from step 1 (grill), not from typing the prompt faster.
- **No invented proof, numbers or sources** — that rule is in every prompt; hold your AI to it.
- **A prompt that worked → save it** to your own pack + index. The library is meant to grow.
- **If a prompt fails twice**, don't keep editing — change the job or swap the prompt.

## Credits & sharing

- Built on **Lauren Tan (@poteto)'s 20 rules** from her livestream (Dec 2026) — the interview-first, brutal-honesty, one-job method.
- **v2 expanded** with the Unfair Advantage layer, the Ruthless Editor/Checker, the security-first/stability-first coding protocol (Zero-to-Hero, `/swarm`) and the Life layer.
- **Free to use, copy and share.** When you pass it on, keep this credit line and point people to `00-moves-chains.md` to start.
