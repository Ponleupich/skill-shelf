# 10 — Agent Wrangling Pack (12 prompts)

For writing prompts, bots, skills and handoffs — the meta layer. Use this when the "worker" is an AI agent (Claude Code, Codex, Cursor, Antigravity, ChatGPT, Gemini, or any other) and the job is to make it behave.
**Golden rules here:** one job per bot · the brief must stand alone · the builder never grades · a prompt that fails twice gets replaced, not patched.

---

### 1. Write a skill from a transcript (or a job you just did)
**One job:** turn something that worked into a reusable skill somebody else can load.
**Use when:** you solved something non-obvious and want it to stick (the library rule).

```text
Turn this session into a skill file. It must be usable by a new agent that was not here — no memory of this chat assumed.

Write the SKILL.md in this structure:
---
name: [lowercase-hyphen-name]
description: Use when [TRIGGER]. [Behaviour in 5 words].
---
# [Title]
## When to use (3 bullets: the situations that trigger it)
## What good looks like (the output standard in 3 bullets)
## Steps (numbered; each verb-first; the exact commands/URLs/paths where known)
## Pitfalls (the mistakes that cost time last time — one line each, no stories)
## Verify (the checks to run before declaring done)
## References (files in references/ that hold the detail)

Rules: imperative, one rule per line, no dates or incident narration ("on 12 Dec we…"), no "consider" / "you may want to". Include commands verbatim only if you saw them work. Mark anything unverified as [CHECK].
Then: tell me which folder it belongs in and what to add to your skills index (one table row: skill | when to use | department | current).

What we did (transcript or steps): [PASTE]
What worked / what failed: [HONEST NOTES]
Skill name guess: [NAME]
```

---

### 2. Make this prompt reusable (upgrade a one-off prompt)
**One job:** turn a prompt that worked once into a permanent tool.
**Use when:** a good prompt is sitting in a chat instead of the library.

```text
Upgrade this prompt into a reusable one. Keep what worked; make it general without making it vague.

Do:
1. Name it (3–4 words, what job it does).
2. Rewrite it with [PLACEHOLDERS] for everything that was specific to this case, and a one-line legend (what goes in each placeholder).
3. Add: role · input · rules · output shape · stakes (only what is missing — don't pad if present).
4. Add "Use when" (3 bullets) and "Do not use for" (1 bullet — a job that looks similar but isn't this).
5. Write a 2-line example for each placeholder, from the case that worked.
6. Run the quality gate: score 1–10 on specificity, checkability, and self-containment — and fix what scores under 7.
Output: the single ready-to-copy prompt block, then the notes.

Prompt that worked: [PASTE]
What it was for: [JOB]
What went wrong the first time (if anything): [NOTES]
```

---

### 3. Pick the right model (cheap vs frontier, per task)
**One job:** stop paying frontier prices for work a cheap model does fine.
**Use when:** choosing a model for a task, or reviewing the bill.

```text
Recommend the cheapest model that will do this job well. Do not default to the biggest.

Give me a table: option · cost tier · why it wins this job · where it will fail · verdict (use / avoid).
Options to consider: the cheapest capable fast model · a mid frontier model · the top model · any tool-based or local option we already pay for (name it).
Then:
1. The recommendation for THIS task, and the one reason.
2. The upgrade trigger: what I should see that tells me "switch to a stronger model for this".
3. The downgrade trigger: when the mid model is overkill.
4. The risk of the cheap pick: the worst likely output, and the check that catches it.
5. A cost estimate: cost per 1,000 runs or per the volume I gave — with assumptions marked.
Rules: judge by task shape — reasoning-heavy, long context, strict format, code, writing voice, vision. If the task needs the top model, say so and say why (don't force a cheap pick).

Task: [WHAT THE MODEL DOES — ONE PARAGRAPH]
Volume: [HOW OFTEN / HOW MANY]
Quality bar: [WHAT A WRONG OUTPUT COSTS]
Models available (if known): [LIST OR "decide from what's current"]
```

---

### 4. Brief an agent for a job (the delegation brief)
**One job:** a brief an agent can finish without asking anything that's written here.
**Use when:** handing anything to a coding agent, a bot, or a subagent.

```text
Write a delegation brief for this agent. Assume the agent has not seen this conversation and is literal-minded.

Format (keep all seven, in this order):
- GOAL: the outcome, one sentence.
- DONE MEANS: 3 checkable results. Each must be observable (a file, a URL, a command, a number).
- INPUTS: paths, URLs, data, examples, the relevant spec.
- RULES: 5 constraints max — scope limits, what not to touch, style, hard limits. Put the biggest foot-gun first.
- OUTPUT: exact shape + where to put it.
- IF BLOCKED: try X first; then send me the exact question. Do not guess.
- REPORT BACK: done · in progress · blocked · files changed · anything assumed.
Add at the end: "If anything here is wrong, impossible, or ambiguous, STOP and tell me before building. Do not fill gaps with assumptions."

Rules: no internal jargon, no "as discussed". Every link/path real — do not invent. Mark anything you are not sure of [ASSUMED].
Agent + tools: [WHICH AGENT / WHAT IT CAN DO]
Job: [THE WORK]
Repo / page / context: [PATHS AND LINKS]
Deadline: [WHEN]
```

---

### 5. Let the agent interview me first (before I hand off)
**One job:** one round of questions so the agent doesn't build the wrong thing.
**Use when:** you're about to give a big job to an agent or person.

```text
Before you do this job, interview me. One question at a time, and give your recommended answer with each so I can say yes or correct it.

- Ask only what only I know. If you can check the codebase, docs, files or web yourself, do that instead.
- Start with the question that changes the most (usually: what does success look like exactly?).
- Max 8 questions. Stop when you can repeat the job in one sentence a stranger could get right.
- Then write: GOAL (1 line) · DONE MEANS (3 bullets) · OUT OF SCOPE (3 bullets) · UNKNOWN (list) · the first step.
- End with "Did I get that right?" and wait for my yes. Do not start the job yet.

The job: [PASTE THE BRIEF OR THE RAMBLE]
Context: [PATHS, LINKS, DEADLINES]
```

---

### 6. Guardrails: make the bot refuse the wrong jobs
**One job:** stop an agent doing something it shouldn't (spend, send, delete, drift).
**Use when:** a bot has one job, and you want it to stay inside the lines.

```text
Write the guardrails block for this bot's instructions. It must be short enough to actually stay in context, and specific enough to stop real failures.

Cover:
1. ALWAYS ASK BEFORE: [sending, posting, paying, deleting, changing live pages, contacting a client] — the exact list.
2. NEVER: the jobs that belong to someone else (say which bot owns each) · things it must never invent (prices, availability, client names, results) · data it must never read or repeat.
3. SCOPE WALL: if the ask is outside its one job, it answers with one line naming the right owner — and stops.
4. WHEN UNSURE: the fallback — ask me the one question, or do the safest reversible thing and say so. Never guess at a destructive or public action.
5. REFUSAL TEMPLATE: "That's [other job] — [owner] handles that. I've passed/left it for them." (1 line)
6. ESCALATION TRIGGER: the file/situation it must hand to me (e.g. "if a payment is involved, stop and ask").
7. HOW TO PROVE IT FOLLOWED THE RULES: the one line it reports each time it refused or asked.

Bot's job: [ONE SENTENCE]
What has gone wrong before: [INCIDENTS OR "nothing yet"]
Tool access it has: [BROWSER, SHELL, FILES, EMAIL, API]
Who else is in the system: [OTHER BOTS + THEIR JOBS]
```

---

### 7. Agent performance review (evidence-based, no effort credits)
**One job:** grade a bot or agent on the result — with proof, not vibes.
**Use when:** after a real task; weekly for an agent you rely on.

```text
Write this agent's performance review. Grade the result, not the effort. No pep talk.

Give me:
1. WHAT IT WAS ASKED TO DO: one sentence (the real job).
2. WHAT IT ACTUALLY DELIVERED: the output and whether it met the definition of done — evidence only (files, links, outputs), no impressions.
3. WHERE IT FELL SHORT: the 2–3 specific misses, each with what the evidence shows. If it broke a rule (e.g. built before asking, rewrote unrelated files, invented a fact), name the rule.
4. WHAT IT DID WELL: max 2 things, with evidence — or "nothing worth keeping".
5. GRADE: A (rely on it) · B (rely with a check) · C (needs a narrow job) · Redo (wrong specialist — replace or narrow). One letter plus one sentence why.
6. THE FIX: one change to its instructions, job or scope (not "try harder") — and the next task that proves it.
7. ONE QUESTION FOR ME: the thing I should decide before the next run.

Rules: no "it was a good effort". Don't grade the prompt I wrote — grade what came out. Evidence or it didn't happen.
Agent: [WHICH ONE]
Task given: [BRIEF]
What came back: [OUTPUT / LINKS / FILES]
What was expected: [DONE MEANS]
```

---

### 8. Scope-lock the correction (fix only this)
**One job:** deliver a correction that fixes the miss without destroying the rest.
**Use when:** an agent got something wrong and you need a surgical fix, not a rewrite.

```text
Stop. This is a correction, not a new project.

The exact miss: [WHAT WAS WRONG — point at the line/section]
What I needed instead: [THE CORRECT BEHAVIOUR]
Scope: change only [FILE / SECTION / STEP]. Do not rewrite anything else. Do not "improve" things I did not mention.

Rules:
- Acknowledge the miss in one sentence. No long apology.
- Fix only this. If other things look wrong, list them for me — do not change them.
- Show me the changed part and how you checked it (re-run the check, open the page, show the output).
- Tell me, in one line, what you will do differently next step — then wait.

If this is the same miss as [Nth] time, do not fix it as usual: say whether the job should be narrowed or reassigned.
```

---

### 9. Chain two agents (researcher → writer / coder → checker)
**One job:** pass work between agents with a contract, so nothing is lost and nobody grades their own work.
**Use when:** multi-agent pipelines: research → write, build → review, draft → critique.

```text
Design the handoff between these two agents so each gets only what it needs.

Define the contract (both sides):
1. FROM [Agent A] TO [Agent B]: the exact shape of the handoff — a brief (≤5 bullets), links, and a "what to ignore" line. No raw chat logs, no research sprawl.
2. WHAT B GETS THAT A DIDN'T: B must be a FRESH look — B did not build it, B is not told to be polite, B gets the original ask so it can check it (not A's summary of what it did).
3. WHAT B RETURNS: score/verdict + the 3 issues + the one fix, in the agreed format — plus "which parts I could not check".
4. THE REFUSAL CONDITION: when B should say "this isn't my job, it's [agent]" rather than trying.
5. THE LOOP LIMIT: max 2 rounds, then it comes back to me.
6. THE FILE/LINK that holds the shared truth (so the loop can't drift from it).
7. One test run: the smallest real job to try the chain on this week.

Rules: no shared memory assumed. Each handoff has to stand alone as text.
Work type: [RESEARCH → WRITE / BUILD → REVIEW / DRAFT → CRITIQUE / OTHER]
Agent A: [NAME + JOB]
Agent B: [NAME + JOB]
What the final deliverable is: [ONE LINE]
```

---

### 10. Skill hygiene check (dupes, stale, missing)
**One job:** keep the skill library honest so agents don't load old or duplicated guidance.
**Use when:** adding a skill, monthly review, or when two skills seem to say different things.

```text
Check this skill (or set of skills) for hygiene problems. Be blunt.

Check and report:
1. DUPLICATE: is this the same job as an existing skill? Name the closest 3 and the overlap % (rough). If it is a duplicate — which one is better and what should happen to the other (merge / supersede / delete)?
2. SUPERSEDED: is an older version still present and still served? Name it — the current one should carry the CURRENT marker and the old one must be unlinked from agents.
3. STALE: anything in it contradicted by a newer note, file, path, price, or a newer skill? List line + conflict + which is right.
4. GAPS: what a new agent would need to do the job (inputs, verify step, pitfalls) that the skill doesn't say — add the 3 most important missing lines.
5. TRIGGER: does the description say "Use when …" so an agent knows when to load it? Rewrite the description in that form if not.
6. INDEX: is there a row in your skills index with when-to-use, department and CURRENT status? If not, write it.
7. VERDICT: KEEP / MERGE / SUPERSEDE / DELETE — one line.

Skill(s): [NAME OR PASTE]
What's next to it in your library: [NEIGHBOURING SKILLS IF KNOWN]
```

---

### 11. Prompt A/B test (which prompt is actually better)
**One job:** settle "which prompt is better" with evidence instead of taste.
**Use when:** two prompts compete, or you're about to change a prompt that works.

```text
Run a fair A/B test on these two prompts. Do not have a favourite.

Design it:
1. The test question: what we are actually comparing (quality of output? correctness? tone? speed? cost?).
2. The rubric: 5 criteria, each scored 1–5, defined so a stranger could score identically (e.g. "5 = a busy stranger would reply", not "feels good").
3. The sample: 3 realistic inputs from the real use — not toy examples. Include the hardest case.
4. Create "Input set" and run method: same input, same model, same effort; blind — a grader who never saw which prompt produced which; or the grader scores both outputs shuffled.
5. The results table: prompt × 3 inputs × 5 criteria → total, plus the one prompt that won on the hardest case (that one matters most).
6. The verdict: the winner (or "tie — don't change it"), the one difference that decided it, and what to steal from the loser.
7. Cost note: tokens/time per prompt, and whether the difference is worth the added complexity.
Rules: do not test a prompt you wrote as the winner, don't change two things at once.
Prompt A: [PASTE]
Prompt B: [PASTE]
What "better" means here: [THE OUTCOME]
```

---

### 12. Memory or skill? (what the agent should remember)
**One job:** decide what goes into memory, what becomes a skill, and what gets thrown away.
**Use when:** an agent learned something, or memory is bloated with stale facts.

```text
Decide what about this should be remembered, what should become a skill, and what should be forgotten.

Sort every item into one of four boxes:
- MEMORY (applies every session, regardless of task: who the user is, environment facts, standing conventions) — keep it under one line each.
- SKILL (a procedure for a kind of task: steps, pitfalls, checks) — name the skill it belongs in (existing or new).
- SESSION ONLY (useful now, worthless next month) — do not save.
- DELETE (stale, wrong, or contradicts something newer) — say what it replaces.

Format: table — item · box · exact line to save (declarative, not an instruction) · where.
Then: the memory budget check — what to remove to make room for the new memory lines; and the one thing that causes harm because it lives in memory wrongly (e.g. an old preference the user already changed).
Rules: declarative facts, not commands ("The user prefers X", not "always do X"). If it's a procedure with steps for a specific tool → skill, never memory.

What was learned: [LIST / TRANSCRIPT / NOTES]
Current memory (if you have it): [PASTE OR "assume empty"]
```

---

## Quick self-check before handing agent work back
- Does the brief stand alone (new agent, no memory of this chat)?
- Is "done" observable in three ways?
- Did someone who didn't build it grade it (Prompt 7, or Scorecard #1)?
- Did a miss get a scope-locked correction (Prompt 8) — not a whole rebuild?
