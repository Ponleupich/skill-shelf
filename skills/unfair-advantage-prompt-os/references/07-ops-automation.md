# 07 — Ops & Automation Pack (11 prompts)

For turning repetitive work into a system that runs without you. Pair with `10-agent-wrangling.md` when the "worker" is a bot, and `11-scorecards.md` #7 (ship / fix / kill verdict).
**Golden rules here:** delete before you automate · write the SOP so a stranger can run it · one owner per step · automate the job, not the clicking.

---

### 1. Voice dump → SOP (the tool anyone can run)
**One job:** turn a messy brain-dump of "how I do this" into a step-by-step any person or agent can follow.
**Use when:** a job gets done the same way every time and only lives in your head.

```text
Turn my brain-dump into a standard operating procedure (SOP). Assume the reader is new and capable — not stupid, not me.

Output:
1. JOB: one line — what this SOP produces and why it matters.
2. WHEN IT RUNS: the trigger (date, event, someone asks).
3. OWNER: who does it. TIME: how long it should take.
4. STEPS: numbered. Each step: action (verb first) · tool/file/link · what "done" looks like for that step.
5. DECISIONS: where a step needs judgment — the rule to apply and one example.
6. INPUTS: everything you need before starting (files, access, links, data).
7. OUTPUTS: where the result goes and what it's called.
8. IF IT BREAKS: the 3 most likely failures and the first fix for each.
9. WHAT NOT TO DO: the 2–3 mistakes people make here.
10. Notes for an agent: what you can automate vs what needs a human hand.

Mark every gap you had to infer as [INFERRED — confirm]. Ask at most 3 questions first, one at a time, with your recommended answer.
My brain-dump: [DUMP EVERYTHING — IT CAN BE REPETITIVE]
Who does this today: [ME / TEAM / NOBODY — IT'S NEW]
```

---

### 2. Automate this job (delete → simplify → automate)
**One job:** find the one automation that actually pays for itself.
**Use when:** a task feels heavy and you're tempted to bolt a tool on it.

```text
Do not jump to tools. Walk this task down to the automation that actually pays.

Steps:
1. Map the task as it happens today: the steps in order, who does them, how long each takes, how often it runs.
2. DELETE: which steps exist only for legacy reasons or to please nobody — remove them.
3. SIMPLIFY: which steps can be merged, templated, or made self-serve.
4. AUTOMATE: for what's left, a table of candidates — what it saves per month (time × frequency × hourly cost) · build cost (hours) · risk if it fails · maintenance · tool needed (existing tool first).
5. The one automation to do first: why it wins ROI, the smallest version that delivers most of the value (what it does, what stays manual), and how we'll know in a week that it works.
6. What NOT to automate and why (low volume, high judgment, the cost of error).
7. The monthly cost of doing nothing: the honest number.

Use only tools we already have unless a paid tool clears a clearly higher bar (name cost).
Task: [WHAT WE DO REPEATEDLY]
Tools we have: [LIST — e.g. Google Sheets, Gmail, a bot, CMS, cron]
Volume: [HOW OFTEN, HOW MANY]
My time budget to build: [HOURS]
```

---

### 3. Weekly review ritual (numbers → kill list → 3 moves)
**One job:** one hour a week that actually changes something.
**Use when:** weekly review, Sunday planning, Monday kickoff.

```text
Run my weekly review. Be a sharp operator, not a cheerleader. No motivational talk.

Give me:
1. THE NUMBERS, ON ONE SCREEN: sales/leads ⇒ clients ⇒ revenue ⇒ cash — for this week vs last week vs target. Mark what I don't have and should be tracking.
2. WHAT MOVED: the 3 things that actually happened (impact, not activity). Include nothing I can't verify from what I gave you.
3. WHAT DIDN'T: what was planned and didn't get done — and the honest reason (dropped/blocked/dodged).
4. KILL LIST: what I should stop doing next week (from the work-work, not the busy-work).
5. THE 3 MOVES: next week — ranked by leverage, each: the action, the one result that says it worked, the blocking question if any.
6. THE ONE DECISION I'M AVOIDING: name it from the data if you can see it.
7. CALENDAR CHECK: what's on my calendar next week vs those moves — what is missing or eating the week.

Ask me at most 3 questions if numbers are missing. If there's no data, say "get data before next review" and give the 3 numbers to start tracking.

This week: [WHAT HAPPENED, NUMBERS, DONE LIST]
Last week's plan: [WHAT I SAID I'D DO]
Goal for the quarter: [ONE LINE]
Next week's commitments: [CALENDAR / DEADLINES]
```

---

### 4. Meeting → decisions, owners, dates
**One job:** turn a transcript or notes into the only thing that matters: who does what, by when.
**Use when:** after any meeting, call, or client conversation.

```text
Turn these notes into the meeting's output. Do not summarise the discussion.

Format:
- DECISIONS: 3–6 lines, each "We will …" (what, not who-felt-what).
- ACTIONS: table — action · owner (one name) · due date (or "no date — flag") · done-means.
- OPEN QUESTIONS: each + who can answer it + by when.
- CHANGES TO PREVIOUS PLANS: what this meeting overrode, if anything.
- ONE-LINE SUMMARY a busy person reads and knows what happens next.

Rules: nothing invented — if a date or owner wasn't decided, write [NOT SET] and leave it there. If two people seem to own one action, pick the one the notes support and flag it. No "the team will explore".

Notes: [PASTE TRANSCRIPT / NOTES]
Who was there: [NAMES + ROLES]
What this meeting was for: [THE POINT]
```

---

### 5. Checklist for the recurring job (pre-flight / post-flight)
**One job:** stop the same small miss happening every time.
**Use when:** publishing, launching, sending, deploying, invoicing, client handover.

```text
Build the checklist for this job. It's for me (or an agent) two minutes before and two minutes after — short enough to actually do.

Output:
- PRE-FLIGHT (before): 6–10 checks, each: the check (specific — "is the phone number on the page the real one?") · how to check · PASS means.
- POST-FLIGHT (after): 5–7 checks, same shape, covering: did it actually go live / arrive, does it work for a stranger, was anyone told, was it recorded.
- THE 3 WORST RECURRING MISTAKES on this job — and the one check that catches each.
- DONE MEANS: the sentence that ends the job.

Rules: each check must be answerable YES/NO in under 30 seconds. No "ensure quality". Put the one check that has failed before at the top.

Job: [WHAT IT IS + HOW OFTEN]
What has gone wrong before: [PAST MISSES, IF ANY]
Where the output goes: [SITE / CLIENT / SYSTEM / PUBLISHED]
```

---

### 6. Delegation brief (hand it off without becoming the bottleneck)
**One job:** give someone a job they can finish without asking you eight questions.
**Use when:** handing work to a teammate, freelancer, or an agent.

```text
Write the delegation brief. It must stand alone: the person (or bot) should not need to ask me anything that is written here.

Format (fill all seven):
- GOAL: the outcome, one sentence, in plain words.
- DONE MEANS: 3 checkable results (not effort).
- INPUTS: links, files, access, examples, the brief/spec.
- RULES: 3–5 constraints that matter — style, tone, what not to touch, the deadline, the budget cap.
- OUTPUT: exact shape (file / link / message / table) and where to put it.
- IF BLOCKED: what to try first, and what to send me (the exact question to ask).
- REPORT BACK: one message with — done · in progress · blocked · exact files changed · anything I assumed.

Rules: no jargon, no internal shorthand the person won't know. Mark anything assumed [ASSUMED]. Add one line: "If something here is wrong or impossible, tell me before building."

Job: [WHAT TO HAND OFF]
Who's getting it: [NAIVE HUMAN / FREELANCER / AGENT — ADJUST THE LEVEL]
Deadline and budget: [REAL ONES]
Where it fits: [PROJECT CONTEXT]
```

---

### 7. One-job bot: the job, the boundaries, the always-ask list
**One job:** design a bot or agent that doesn't drift into doing everything badly.
**Use when:** spinning up a new bot, automating a role, or a bot keeps overstepping.

```text
Design a bot with ONE job. If I ask it for something outside that job, it must say which bot should do it — not do it itself.

Give me:
1. NAME: one word, memorable, says what it does (if possible — the job can come first).
2. ONE JOB: one sentence a stranger could repeat.
3. NOT ITS JOB: the 5 things it must refuse or hand off, and who owns each.
4. THE STANDARD: how it reports (format), how it checks its own work, what "done" means for it.
5. ALWAYS ASK FIRST: the list — sending messages or posts, spending money, deleting anything, anything public, anything touching a client.
6. ITS SOURCES: what it may read (files, docs, sites) and what it must never look at.
7. ITS MEMORY/SKILLS: what should be written into its description/rules/skills file so the behaviour sticks.
8. FIRST TASK: the smallest real job to test it on this week, plus the 3 things to watch for in its first output.

Bot's job: [WHAT I WANT THIS BOT DOING]
Where it lives: [TOOL / PLATFORM]
Who it talks to: [ME / TEAM / CLIENTS — CAREFUL]
```

---

### 8. Build the tool, not the task (stop doing the same thing 30 times)
**One job:** notice when a one-off is actually a recurring job — and turn it into a tool.
**Use when:** the same two-hour task keeps coming back.

```text
Do not just finish this task. Tell me if it should become a tool.

Answer:
1. Is this a one-off or a trend? (judge from: how often so far, who asks, what changes each time)
2. If a trend: what's the repeatable core — the parts that never change? What changes per run (inputs)? Separate core from inputs.
3. The smallest tool worth building: what it is (template / script / bot skill / checklist / automation), what it needs, what it replaces, the hours saved per run, and the build cost in hours.
4. The 80% version I could have by tonight: what it does and what it deliberately leaves manual.
5. What stays human forever on this job — and why.
6. For each: build it now / note it for later / it's not worth tooling.

Task: [WHAT I JUST DID OR NEED TO DO]
How often: [HOW MANY TIMES, HOW OFTEN]
```

---

### 9. Find the bottleneck (what actually limits throughput)
**One job:** fix the constraint, not the thing that feels busy.
**Use when:** the team (or you) is at capacity and everything feels slow.

```text
Find the real bottleneck here. Do not give me productivity tips — find the constraint.

Walk through:
1. What the system produces: output + current rate (per week), as a number.
2. Every stage it goes through, with: capacity (max per week), time each unit sits in it, who owns it, typical queue.
3. The constraint: the stage with the lowest capacity where the queue builds — show the arithmetic. Say "it's not this" for the tempting-but-not-limiting stages.
4. The cost of the bottleneck: how many units/week it is costing us, in money or time.
5. Three ways to raise that stage's capacity (cheapest first: remove steps, split, queue, outsource, tool) — pick the one to do, the effort, and the new expected rate.
6. What will become the new constraint after we fix it (so we're not surprised next month).
7. What to stop doing to protect the constraint's time.

Process: [WHAT FLOWS — e.g. leads → proposals → builds → invoicing]
Volumes per week: [NUMBERS IF KNOWN]
People/tools: [WHO DOES WHAT]
```

---

### 10. Routine calendar (the rhythms that run the business)
**One job:** decide who does what daily / weekly / monthly, so nothing depends on remembering.
**Use when:** setting up the operating system for the next quarter.

```text
Design the operating calendar for this business: daily, weekly, monthly, quarterly. 10 items max, each earning its slot.

Table: rhythm · the job (one line) · who · time it takes · the output that proves it happened · skip-able or not.

Rules:
- At least 2 items are money-facing (sales, billing, pipeline) and 1 is customer-facing.
- Every item has an output (a note, a number, a list, an email) — not "think about".
- Cut any ritual that exists because it feels professional.
- One item explicitly reviews the week's work against the quarter goal.
- One item is a monthly cleanup (numbers, files, docs, debt).
Tell me which one I will skip first under pressure (be honest) and how to make it un-skippable.

Business: [WHAT IT IS, SIZE, WHO'S INVOLVED]
Current routines: [WHAT EXISTS — OR "none"]
Quarter goal: [ONE LINE]
```

---

### 11. Audit this system: what's stale, what's missing, what to fix
**One job:** a monthly look at your own setup — rules, SOPs, bots, files — before it rots.
**Use when:** month end, or when things "feel like they used to work".

```text
Audit this part of our setup for rot. Be blunt, specific, and brief.

Give me a table: item · status (KEEP / UPDATE / RETIRE / MISSING) · why (one line, with evidence) · action (one line).
Cover:
1. Docs/SOPs: still true? still used? owner named? one place?
2. Automations: still running? quietly failing? anyone checking the output?
3. Bots/agents: doing their one job, or drifting? Is there a job nobody covers?
4. Numbers: are the numbers that matter being tracked (weekly), or did we stop?
5. Access: who has access to what, and is anyone still holding keys to something that no longer exists?
6. Loose ends: the 3 things that were promised and never delivered (to clients or to us).

Then: the 5 actions to do this month, ranked; the one fix with the biggest payoff; and one thing that looks fine but is actually a silent risk.
Do not invent items — if you don't have the data, mark UNKNOWN and the check.

Area: [WHAT I'M AUDITING — e.g. "client onboarding", "publishing", "all bots"]
What's in it: [LIST FILES, RULES, BOTS, LINKS]
When it was last checked: [WHEN / NEVER]
```

---

## Quick self-check before handing ops work back
- Did we delete / simplify before automating (Prompt 2)?
- Does the SOP have an owner, a trigger and a "done looks like" per step?
- Does every automation have a check that proves it ran?
- Is there one handoff brief written so the job can leave your desk?
