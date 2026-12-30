# 01 — Coding Pack (22 prompts) — Security & Stability First

For any coding agent or engineer-model (Claude Code, Codex, Cursor, Antigravity, or any). Pair with `11-scorecards.md` #5 (ship gate), #6 (code review gate) and #10 (security & stability gate), with `13-ruthless-checker.md` #2–3 (5 hats + Attacker) and `12-unfair-advantage.md` #1 (Edge Pass).

**Golden rules here:** grill before code · map before touch · one vertical slice at a time · reproduce before fixing · builder never reviews alone · **nobody deploys without the security & stability gates**.

## Security & stability are not a step at the end — they are the build material

Bake these into every coding prompt (a standing instruction for any coding bot):

1. **Never trust input.** Validate and escape everything that comes from a user, a URL, a form, a query string, a third-party API or a file — before it reaches a query, HTML, a command, or an eval. Validate on the server, always, not just the client.
2. **Never trust the client.** Auth and permission checks run on the server for every route and every action — hidden buttons are not access control. If it's not yours, it's not reachable.
3. **No secrets in the open.** No keys, tokens or passwords in client code, HTML, source maps, logs, chat or errors. Secrets live in env vars; if one leaks, rotate and note the date.
4. **Least privilege.** The DB user, the API key, the bot connection: the fewest rights it needs to do the job, and not one more.
5. **The boring abuse controls.** Rate limits on login, forms, and anything that costs us money; bot/spam protection on public forms; a size cap on uploads and JSON bodies; timeouts on every outbound call.
6. **Handle failure like a feature.** Every `fetch`/`await` has a timeout and error path. Every route has an error response. No unhandled promise rejection, no white screen, no silent catch. Errors say what happened without leaking internals (no stack traces, paths, SQL).
7. **Data is sacred.** Deletes and updates are specific (never `DELETE` anything broad without a where clause you named aloud); destructive actions confirm; backups exist and were restored at least once; a double-click, back button or retry cannot duplicate or corrupt data (idempotency).
8. **Stability is faster than fixing.** Nothing new breaks what worked: run the existing check before and after; feature flags / staged rollout for risky changes; a rollback step known before starting; if it's a live site, deploy only after the ship gate (#5) and the poison-cache check pass.
9. **Slow is a bug.** Measure before optimizing; images and fonts sized; no heavy JS on the critical path; the page reads and works on a phone over 4G.
10. **Ship, then watch.** After deploy: the one check that proves it's live; the error log; and a written one-line postmortem if it breaks (Prompt 8 & 22).

> The 3 prompts in this pack that enforce it: **16 (Zero-to-Hero — every phase has a check)**, **20 (Stability review — how does it break)**, **21 (threat model — before you build)**. A build that skips 21 when it touches auth, money, user data, or anything public is not done — it's a liability.

## When to use `/swarm` — the strategic split (parallel agents)

| Use `/swarm` when… | Do NOT swarm when… |
|---|---|
| The work splits into 3+ independent slices that can each be checked on their own (pages, APIs, modules, audits) | The work is linear or one change depends on the previous (one file, one flow, one bug) |
| Each slice has its own files and its own "done means" that can be proven with a grep/test/screenshot | Two workers would edit the same file (write conflicts, silent loss) |
| The project is big enough that serial runs hit context or time limits (a 0→hero build, a multi-page site, a migration) | It's a small job: coordination costs more than the time saved (Rule 11: saves swarms for parallel work) |
| A worker dying (429 usage limit / timeout) leaves the other slices intact — so a big job still lands partially | A worker dying takes the whole job with it |

**The swarm law:** the coordinator never does the workers' work and the workers never grade their own work — the coordinator integrates, proves every item landed by its distinctive symbol (not by a promise), then runs the Ruthless Checker. See Prompts 17–19.

---

### 1. Grill the spec before you build
**One job:** make the ask specific enough that a stranger coder could not misread it.
**Use when:** a new feature, page, automation or fix has more than one reasonable interpretation.

```text
Interview me about this build until we understand it the same way. Do not write code, open files for edits, design anything, or decide business rules until I say we are aligned.

Rules:
- Ask one question at a time. Wait for my answer.
- For every question give your recommended answer so I can say yes or correct it.
- Start with the question that would change the whole approach.
- If you can check the codebase or docs yourself, do that instead of asking me. Only ask what only I know.
- After the questions, write: Goal (1 line), Done means (3 bullets), Out of scope (3 bullets), Unknowns. End with "Did I get that right?" and wait.

Build request: [WHAT I WANT]
What it's for: [BUSINESS / USER / PAGE]
Constraints: [STACK, DEADLINE, DO-NOT-TOUCH FILES]
```

---

### 2. Map the codebase before you touch it
**One job:** understand the terrain so you don't break something hidden.
**Use when:** the agent is new to the repo, or the change touches files it hasn't read.

```text
Before changing anything, read the code and write me a map. Do not edit files yet.

Give me:
1. What this project is and how it runs (1 line) — build command, dev command, where env lives.
2. The 5 files that matter most for this task and what each one does (1 line each).
3. How data moves: where the thing I want to change gets its data, and who reads it after.
4. Where the change should go — the smallest set of files — and what NOT to touch (and why).
5. Three things that could break if we are careless.
6. Gaps: anything you could not find, marked MISSING.

Task: [THE CHANGE]
```

---

### 3. Plan with a rollback before you code
**One job:** a plan I can approve in 60 seconds, including how we undo it.
**Use when:** the job is bigger than one file or touches live pages.

```text
Write a plan for this change. Do not start coding until I reply "go".

The plan must have:
- Goal in one line, and Done means in 3 checkable bullets.
- Steps, smallest first. Each step: file(s) touched, what changes, how we check it worked.
- Rollback: the exact steps or git command to undo it if the check fails.
- Risk table: what could break · how likely · how we'd see it · how we'd fix it.
- Anything you need from me before starting (mark [BLOCKER] if it stops you).

Say "PLAN ONLY — awaiting go" at the end. When I say go, follow the plan step by step and run the check after each step before moving on.

Change: [THE JOB]
Repo/URL: [PATH OR LINK]
```

---

### 4. Scope-lock the build (the only-one-diff prompt)
**One job:** make the edit exactly as described — nothing more.
**Use when:** you are tired of reviews that rewrite unrelated code.

```text
Build ONLY this. Do not refactor, rename, reformat, upgrade, add comments, or "improve" anything outside this scope.

Scope: [EXACT FILES / SECTION / FUNCTION]
Change to make: [ONE PARAGRAPH — what it should do]
Must NOT change: [BEHAVIOUR, LAYOUT, TEXT, APIs, OTHER FILES]
Done means: [ONE CHECKABLE RESULT — e.g. "clicking X opens Y", "npm run build exits 0", "page still shows Z"]

If something in scope is impossible without touching something out of scope, STOP and tell me the smallest exception you need. Do not assume permission.

After finishing, report only: files changed · what you did · the check result · anything left open.
```

---

### 5. One small step at a time (the vertical slice loop)
**One job:** keep an agent from going 30 minutes in the wrong direction.
**Use when:** building anything that takes more than a handful of edits.

```text
We will build this in small steps. For each step:
1. Say in one line what the step does and why it comes next.
2. Make only that change.
3. Run the smallest check that proves it works ([BUILD / TEST / OPEN PAGE / CONSOLE]).
4. Show me the check output. If it passes, say "STEP DONE — next is ___" and wait for my "ok" before continuing.

If any check fails, stop, show the error, and list the 3 most likely causes ranked. Fix only the top one and re-run the same check.

Feature: [THE JOB]
Step 1 should be: [THE SMALLEST USEFUL PIECE — or say "you pick"]
```

---

### 6. Explain this code like I'm new
**One job:** real understanding, not a line-by-line narration.
**Use when:** you inherit code (or your own) and need to work on it safely.

```text
Explain this code so I could change it myself tomorrow.

Give me:
1. One sentence: what it does for the user.
2. The 3 parts that matter, in the order data flows through them.
3. The one line that is cleverest and the one that is most dangerous if I edit it.
4. What breaks if I change [THE THING I WANT TO TOUCH].
5. Three questions a senior would ask before touching it.

No line-by-line narration. No quoting the whole file back. If something looks wrong, flag it separately as "possible bug".

Code / file: [PASTE OR PATH]
```

---

### 7. Debug: reproduce first
**One job:** find the real cause before touching a line.
**Use when:** something errors, breaks, or "stopped working".

```text
Debug this. Reproduce it before proposing any fix.

Do not edit files yet. Give me:
1. Repro: the exact steps to trigger it, and what I should see vs what I see.
2. One sentence: what the system thinks is happening.
3. The 3 most likely causes, ranked, each with what evidence would confirm or kill it.
4. The smallest experiment to run on the TOP cause only — and what result means fixed vs not.
5. What you need from me to run it (logs, file, env, access).

Only after we confirm the cause: propose the smallest fix and what to check afterwards.

Error / symptom: [PASTE THE ERROR OR DESCRIBE IT]
Code / file: [PATH]
When it started: [WHAT CHANGED]
Tried already: [WHAT FAILED — do not repeat it]
```

---

### 8. Root cause: the 5 whys (after the fix)
**One job:** stop the same bug coming back.
**Use when:** the fix worked and you are about to move on.

```text
The symptom is fixed. Now find why it was possible.

Do it in two parts:
1. Five whys: start from the symptom and why it happened, each answer one line, until you reach something a process change can fix (not a person).
2. One-line postmortem: what broke · root cause · what changed · what now stops it coming back.

Give me at most 3 preventive actions, ranked by cost vs payoff, and the ONE I should do this week. No blame, no story.

Symptom: [WHAT BROKE]
Fix applied: [WHAT WE CHANGED]
```

---

### 9. Test-first: the failing test before the code
**One job:** lock the requirement in a test so "fixed" means proven.
**Use when:** a feature is well-specified, or a bug has a clear expected behavior.

```text
Before writing any production code, write the smallest test that proves the requirement and FAILS right now.

Rules:
- One test, one behavior. Name it in plain English: "shows an error when the email is empty".
- Given / when / then in plain words at the top of the test as a comment.
- Run it and show me it fails, and why — that's the proof the test is real.
- Then write the minimum code to make it pass. Do not add features the test does not require.
- After it passes, show both outputs and list what is still untested (if anything is important).

Requirement: [THE BEHAVIOR]
Where the test lives: [FILE OR "you pick, tell me why"]
```

---

### 10. Fresh review: you did not build this
**One job:** catch what the builder is blind to.
**Use when:** work is "done" — always with a fresh context or different agent.

```text
You did not build this. Review it like a senior engineer who has to maintain it and hates surprises.

Score it 1–10 for "would I merge this on a Friday?" and give me:
1. The score + one sentence why.
2. The 3 things most likely to bite in production, each with the line/place it happens.
3. Any behavior that differs from what was asked (even a little).
4. Security and data-loss check: secrets, user input, auth, deleted data, external calls.
5. The ONE fix that moves the score the most. Do not fix it — hand the list back.

Do not praise the good parts. If it is fine, say "fine, cheat sheet below" in one line and still list the 3 risks.

Asked for: [THE REQUEST]
The diff / files: [PASTE OR PATH]
How it was verified already: [CHECKS RUN]
```

---

### 11. Refactor only this (no behavior change)
**One job:** make messy code readable without moving a single behavior.
**Use when:** code works but is hard to read or change.

```text
Refactor this for clarity. Behavior must not change at all.

Rules:
- Before: run the existing check ([TEST / BUILD / PAGE]) and show the result.
- Change only naming, structure, and duplication inside this scope: [FILES / FUNCTION].
- Do not touch public behavior, text, routes, styles or dependencies.
- One concern per step; after each step run the same check and show it still passes.
- After: tell me (a) what is clearer and why, (b) what you did NOT touch and why.

If you find a bug while refactoring: do not fix it. Write it down for me as a separate issue.

Code: [PASTE OR PATH]
The check: [COMMAND OR "the page should still show ___"]
```

---

### 12. Performance: measure first, then fix
**One job:** find the actual bottleneck instead of guessing.
**Use when:** a page is slow, a script drags, or a build takes forever.

```text
Something is slow. Measure before you touch it. Do not guess, do not "optimize" anything yet.

Give me:
1. What is slow, for whom, and how slow it is now — with the number, and how you measured it.
2. Where the time goes: the top 3 contributors, ranked by seconds (or KB / queries), with the proof.
3. The one change with the biggest payoff per hour of work — and the expected before/after number.
4. What NOT to optimize because it doesn't matter (so we don't burn time).
5. How we will verify after the fix (same measurement, same conditions).

Target / URL / file: [WHAT IS SLOW]
Current evidence: [TIMINGS, LIGHTHOUSE, LOGS OR "none yet"]
```

---

### 13. Security sweep (before it goes public)
**One job:** catch the boring vulnerabilities every site ships with.
**Use when:** before any page, form, API endpoint or login goes live or changes.

```text
Sweep this for the boring security problems people actually ship. I own the site; I want the truth, not a report.

Check, and mark each PASS / FAIL / UNKNOWN with the exact file and line:
1. Secrets: any key, token, password or .env committed or printed in the client.
2. User input: is everything validated and escaped before it reaches the DB, HTML, a command, or an API?
3. Auth: can someone reach a page/action they shouldn't, or reuse a link/token they shouldn't have?
4. Forms: spam control, rate limit, and where the data is stored — and who can read it.
5. Headers and transport: HTTPS, CSP, cookie flags, no debug error output on live.
6. Third-party scripts: what we load, what it can read, what happens if it is compromised.
7. Data loss: deletes, updates and saves — what happens on double-click, back button, or retry.

Then: the 3 fixes by severity (Critical / High / Nice), one line each. Do not change anything yet.

Files / URL: [PATH OR LIVE URL]
What I already know is safe: [IF ANY]
```

---

### 14. Need this dependency at all?
**One job:** stop shipping someone else's code for a job one function can do.
**Use when:** about to `npm install` something, or a library already sits in the tree.

```text
Tell me if I actually need this dependency before it goes anywhere near the project.

Give me:
1. What job it does for us, in one line — and whether [BUILD / BROWSER] can do it natively now.
2. Cost: size in KB (min+gzip), installs (tree), last release and last commit, stars and open issues, license.
3. Risk: single maintainer? abandoned? history of vulnerabilities? what breaks the site if it disappears?
4. The smallest hand-written version, and how many lines it is.
5. Verdict: USE IT · WRITE THE 20 LINES · FIND AN ALTERNATIVE (name it) — with one line why.

Library: [NAME + VERSION]
What I need it for: [ONE SENTENCE]
```

---

### 15. Ship note / PR description that sells the change
**One job:** let a tired buyer (or your manager) approve in 30 seconds.
**Use when:** opening a PR, deploying, or handing work to someone else.

```text
Write the ship note I will paste as the PR / change description. No story, no praise.

Format exactly:
- What changed: 2 bullets, plain words, user-visible first.
- Why: one sentence, the problem it solves.
- How it was verified: the checks actually run and their results (do not add ones we didn't run).
- Risk: what could break + rollback step.
- Not included: anything someone might reasonably expect that this does NOT do.
- Tested on: [DEVICE / BROWSER / ENVIRONMENT]

If a verification did not run, say "NOT RUN". Do not describe intent as fact.

The change: [DIFF / FILES / SUMMARY]
```

---

---

### 16. Zero-to-Hero: run the whole project from nothing to shipped
**One job:** take a project from a one-line idea to done — without skipping the checks that keep it from blowing up later.
**Use when:** you want a whole build (site, app, automation, pipeline) delivered end-to-end — the user says "build it" and you need the full protocol.

```text
You are running this build from zero to hero. Do not skip a phase and do not start phase 1 until I confirm phase 0.

Rules for the whole run:
- Show a phase table at the start: phase · what it produces · how we know it passed.
- After every phase, stop and show the PASS evidence (command output, screenshot, URL) before moving on.
- Security & stability first (standing rules): validate all input, server-side auth on every action, no secrets in client, least privilege, rate limits, timeouts, idempotent writes, no silent errors, rollback known before deploy.
- No inventing libraries, APIs, prices, names or "it should work". If it isn't verified, say NOT VERIFIED.
- After two failed attempts at the same fix, stop and escalate with the 3 most likely causes.

PHASES:
0. GRILL — interview me on the spec (one question at a time with your recommended answer). Output: GOAL (1 line) · DONE MEANS (3–5 checkable results) · OUT OF SCOPE · UNKNOWNS · stack. End with "Did I get that right?" and wait for "go".
1. MAP — the codebase / hosting / integrations it touches: what exists, where the change goes, what NOT to break.
2. PLAN — milestones with a check for each; the risk table (what could break · likelihood · how we'd see it · fix); rollback for the whole project; where it will be deployed (and to which repo/host, confirmed).
3. THREAT MODEL (21) — who would attack this, what they want, what stops them. If the project touches auth, money, user data, or anything public, this is mandatory before code.
4. SCAFFOLD — the smallest end-to-end skeleton that runs (one page / one route / one record), verified in the browser or with the check. Commit.
5. BUILD SLICES — one vertical slice per step (UI → logic → data → states), each: small change → run the check → show output. If the job splits into ≥3 independent slices, propose `/swarm` (17) and use it only if I say yes.
6. VERIFY — the done-means checks one by one with their evidence; the stability review (20); the security gate (Scorecard #10).
7. RUTHLESS CHECKER (13 #2) — a fresh reviewer runs the 5 hats (Stranger · Competitor · Attacker · CFO · Editor). Fix the ONE fix; re-score (13 #5).
8. SHIP GATE (Scorecard #5) — build/verify/live asset check/404 behaviour/rollback written. Then deploy. After deploy: the one live check, and the error log.
9. EDGE PASS (12 #1) + HANDOFF — what compounds from this, what to reuse next, and the handoff note (done · decided · tried and failed · first step · exact links).

Failure protocol: if any phase fails its check, stop at that phase, show the error, list the 3 ranked causes, fix the top one, re-run the check. Do not move forward on a red check.

The project: [ONE-LINE IDEA + WHAT IT MUST DO]
Context: [STACK, WHERE IT'S HOSTED, REPO, ANY EXISTING CODE]
Constraints: [DEADLINE, BUDGET, DO-NOT-TOUCH, PREFERRED TOOLS]
```

---

### 17. Swarm decision: does this job deserve `/swarm`?
**One job:** decide honestly whether parallel workers help this build or just duplicate it — and if yes, design the split.
**Use when:** a build is bigger than a few files, or before a `/swarm` run on Antigravity, Claude Code subagents, or any parallel-agent runner.

```text
Decide whether this job should be split across parallel workers (`/swarm` on Antigravity, Claude Code subagents, or any parallel-agent runner), or done serially. Judge by the work shape, not by enthusiasm.

Answer:
1. SERIAL OR SWARM — pick one and one line why. The test: are there 3+ slices that (a) don't share files, (b) each have their own checkable "done", and (c) can be built in any order? If not — serial.
2. IF SWARM:
   - THE SLICES: table — slice name · what it produces · files/dirs it owns (and no other worker touches) · done means (a grep-able symbol, a test, a page check, a screenshot) · dependencies on other slices (ideally none).
   - THE CONTRACT: the shared interface every worker must obey (types, API shapes, tokens, names, file layout) — so the parts click together without me fixing them.
   - THE ORDER: what must land first (the interface/scaffold), what runs in parallel, what must wait.
   - THE WORKER CAP: smallest number of workers that covers the slices (each parallel worker costs tokens and can hit the 5h limit mid-run).
   - FAILURE TRAIL: if a worker dies (429 / timeout / cuts off), how we detect it (its symbol is absent from the repo) and who re-posts that slice.
3. IF SERIAL: the order of work, and the smallest first slice that proves the approach.
4. THE ONE RISK of splitting this one (merge conflicts, contract drift, integration pain) and the guard against it.

The job: [WHAT WE ARE BUILDING]
Scope estimate: [FILES / PAGES / MODULES / DAYS]
Where it's built: [WORKSPACE / REPO / OTHER]
```

---

### 18. The swarm brief pack (coordinator's job: write the worker briefs)
**One job:** give each parallel worker a brief they can finish alone — and that can be proven landed.
**Use when:** the swarm decision is YES. You are the coordinator — you brief, you do not do their work.

```text
You are the coordinator. Write the worker briefs for this swarm. Workers see nothing of this conversation or each other's work — every brief must stand alone.

First write the SHARED CONTRACT (every brief repeats it):
- Workspace path, branch, stack, commands (build / dev / test) and where the shared interface is defined (types, tokens, routes, class names).
- The exact file/dir list each worker owns — and "do NOT touch any file outside your list".
- Naming rules so the pieces connect (component names, CSS tokens, API paths, DB names, export names).

Then one brief per slice, each with exactly these 7 blocks:
1. GOAL — the outcome in one sentence.
2. DONE MEANS — 3 checkable results, and at least ONE distinctive symbol I can grep for to prove you did it (an export name, an ID, a route, a CSS class, a function name).
3. FILES YOU OWN — the only paths you may create/edit.
4. INPUTS — what you get (the scaffold, the contract, the data, examples).
5. RULES — the shared contract + 3 slice-specific constraints + security & stability basics that apply here (validate input, no secrets, no `any`, handle loading/empty/error, timeouts on calls).
6. OUTPUT — where the work goes (exact files), and the check to run before saying done (command + expected output).
7. REPORT BACK — one message: done · in progress · blocked · files changed · the symbol names you added · anything you assumed.

Rules: no brief longer than 25 lines; no brief that requires reading another brief; no two workers write the same file; if a slice cannot be made independent, merge it back into another slice or the coordinator keeps it.
Then: the spawn order (what lands first), and the proof plan: the exact grep/test/URL you will run after each worker reports to confirm it landed.

The build: [WHAT WE'RE SHIPPING — FROM PROMPT 16/17]
The slices: [PASTE THE SLICE TABLE IF YOU HAVE IT]
Workspace + stack: [PATH / REPO / FRAMEWORK]
```

---

### 19. Swarm integration & proof (coordinator's close: merge, prove, report)
**One job:** turn parallel outputs into one working build — and prove nothing silently never happened.
**Use when:** the workers report back (or go quiet). Do this before anyone says "done".

```text
You are integrating a swarm's output. Workers are optimistic and can die mid-task — a dead worker (429 usage limit / timeout) leaves zero trace. Do not trust "done" without proof.

Do this in order:
1. INVENTORY — for each brief item: the symbol it was supposed to add (grep it), the file(s) it should have created (ls), the check it was meant to pass (run it). Table: slice · symbol found? YES/NO · files present? · check PASS/FAIL · verdict LANDED / NEVER STARTED / PARTIAL.
2. CONTRACT DRIFT — where did workers diverge from the shared contract (names, types, routes, tokens)? List each mismatch and which one is correct; do not silently rename across workers.
3. INTEGRATE — apply the pieces into one build, resolving conflicts yourself where the contract decides. Run the full build + checks after integrating. Show the output.
4. GAPS — never-started or partial slices: re-post that slice to a fresh worker (or do it yourself if small) and say which. Do not describe the brief as shipped while a slice is missing.
5. RE-VERIFY THE WHOLE — the "done means" list from the project brief, one by one, with evidence: build exit 0, test output, page screenshot, URL status. Anything you couldn't check: NOT VERIFIED.
6. REPORT — one message: what landed · what didn't and why · files changed · the checks you ran (exact) · what's left · the next single step.

Rules: never claim a worker's run as your own check — quote its output as "worker's output on these files". If two slices disagree, prefer the contract and flag the loser.

The swarm's briefs + contracts: [PASTE OR REFERENCE]
What workers reported: [PASTE]
Repo / workspace: [PATH]
Project done means: [PASTE FROM PROMPT 16]
```

---

### 20. Stability review: how does it break? (before you say done)
**One job:** find the way it falls over when reality hits — while fixing it is still cheap.
**Use when:** a feature, page, form, API, automation or integration is ready to call "done".

```text
You did not write this. Try to break it like an annoyed real user on a bad day and a bad connection. Then report.

Walk through these failure tests — what happens, what the user sees, is it acceptable (PASS / FAIL / NOT CHECKED):
1. HAPPY PATH TWICE: double-click the button / submit twice / refresh after success — duplicate records, double charge, duplicated email?
2. EMPTY & WRONG INPUT: empty, too long, wrong format, emoji/unicode, missing field — is the error clear, is anything stored invalid?
3. SLOW & DOWN: the API/DB is slow or down, the request times out — does the user get a message or a spinner forever? Any timeout set?
4. PARTIAL FAILURE: the middle step fails (payment done, email not sent; image uploaded, record not saved) — is it recoverable, is it idempotent, is anything half-written?
5. BACK/FORWARD & RE-LOAD: browser back after save, refresh mid-form, share a deep link — does state survive?
6. BIG DATA: 10x the rows/images/users — does anything slow to a crawl, hit a cap, or crash?
7. CONCURRENCY: two sessions change the same thing — last-write-wins quietly, or handled?
8. ERRORS: unhandled promise rejections, console errors, a 500 that shows the stack trace, a white screen, a blank radio — any?
9. ROLLBACK & BACKUP: if this ships broken, the revert is known and tested? Data added since — restorable?
10. QUIET FAILURE: if this stops working at 3am, who/what notices? (log, alert, or nobody → FAIL)

Output: table (test · result · evidence/screenshot) · the 3 most likely production failures by cost · the ONE fix that prevents the worst · verdict SAFE TO SHIP / FIX FIRST / DO NOT SHIP.
Rules: name the exact line / page / step for every fail. No "looks fine". If you couldn't test something, mark NOT CHECKED — do not assume.

The thing: [URL / FILE / FEATURE]
What it should do: [ONE SENTENCE]
Data it touches: [USER DATA / MONEY / FILES / NOTHING]
```

---

### 21. Threat model before you build (security by design)
**One job:** know who would attack this, and what stops them — before a line of code locks it in.
**Use when:** the build touches auth, accounts, payments, user data, file uploads, admin areas, third-party APIs, or anything public-facing. Mandatory in the Zero-to-Hero phase 3.

```text
Before we build this, write the threat model. Plain words, no compliance theatre.

1. WHAT WE'RE BUILDING: one line, what data it handles: [public / personal / financial / secrets — list it].
2. WHO WOULD ATTACK IT: the 3 most realistic attackers (bored kid? competitor? scraper? a customer who wants a refund? a botnet?) — what each wants.
3. THE ASSETS: the 5 things worth stealing or breaking (user list, payment link, admin login, API key, the site itself via spam/defacing).
4. THE ATTACK SURFACE: every door in — forms, login, upload, URLs/IDs (can I change 12 to 13 and see someone else's record?), the API, the admin panel, third-party scripts, the error messages.
5. WHAT STOPS EACH — the control per door, in build terms: validation & escaping · server-side auth on each route · least-privilege DB/key · rate limit + captcha/spam guard · size caps · HTTPS/cookies flags · CSP and headers · no secrets client-side · audit log · timeouts.
6. THE 3 THINGS WE WILL NOT DO — the shortcuts that would be fast and are off the table (e.g. "no auth on the admin route 'for now'", "store the key in localStorage").
7. THE MINIMUM SECURITY SET for this build — the 5 controls to build in before first deploy, each with a check that proves it's on (curl status, test, grep).
8. THE ONE THING TO VERIFY BEFORE HANDOVER — the single check the Ruthless Attacker (13 #3) must run.

Rules: no vague "industry best practice". Every control must be buildable and checkable this week. If something is handled by our host/CDN, say which and mark it VERIFIED or UNVERIFIED.

The build: [WHAT IT IS — FROM PROMPT 16/17]
Data + money + users involved: [FACTS]
Stack / host: [FRAMEWORK, HOSTING, AUTH, DB]
Who has access: [ME / TEAM / CLIENTS]
```

---

### 22. Definition of Done + the "before you say done" audit
**One job:** lock what "done" means before building — then audit yourself honestly against it at the end.
**Use when:** start of any coding job (write the DoD) and end (run the audit).

```text
Write the Definition of Done for this job, then (when I give you the result) audit it honestly. Two modes — use the one I name:

MODE A — DEFINE (start):
Write 5–8 checkable done-means in this format: "[observable result] — checked by [command / URL / screenshot / grep]". Cover: the requested behavior works for a real user · the happy path AND the error/empty/loading states exist · input is validated server-side · auth is checked on every action it needs · no secrets in client · it works at 390px mobile · the build passes · the existing behavior didn't break · rollback is written.
Mark the 3 that are most likely to be silently skipped [WATCH]. Stop — do not start building until I confirm the DoD.

MODE B — AUDIT (end):
For each DoD line: PASS / FAIL / NOT VERIFIED — with the evidence you actually have (quote the output). Do not count effort or intention.
Then: your self-score 0–10 for "would a stranger say this is done?" · the 1 thing you did not verify that worries you most · the one item I should personally check · any done-mean we added after the fact (scope creep) and who agreed it.
If any line is FAIL or NOT VERIFIED, the verdict is NOT DONE — say what's missing, in one line each. Do not say "done" before every line passes.

Job: [WHAT WE ARE BUILDING]
Mode: DEFINE / AUDIT
(If AUDIT: the DoD from start + what was built + the evidence — build output, test output, URL)
```

---

## Quick self-check before handing coding work back

- Did we grill the spec (Prompt 1) or was it already specific?
- Do we have a Definition of Done, and did the audit pass (Prompt 22)?
- Did the security & stability gates pass: threat model (21), stability review (20), Scorecard #10, ship gate (#5)?
- Did a fresh pair of eyes review it (Prompt 10 / Ruthless Checker 13 #2) — and did the ONE fix get fixed and re-scored?
- If we swarmed: did every worker's symbol get proven landed (Prompt 19)?
- Did we write the handoff note and the Edge Pass (`00-moves-chains.md`, `12-unfair-advantage.md`)?
