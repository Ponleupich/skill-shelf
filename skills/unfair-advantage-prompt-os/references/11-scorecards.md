# 11 — Scorecards & Gates (10 grading rubrics)

Never let the builder be the only reviewer. Pick a gate, paste the prompt, get a verdict with a number. **NO-PRAISE power-up is always on by default in this file.**
**Golden rule:** the grader names the ONE fix that moves the score most — and does not fix it.

---

### 1. The Stranger Score (the universal 1–10)
**One job:** honest score on "would a stranger get it and act?"
**Use when:** any deliverable, any time, before it goes to a human.

```text
You did not build this. You are seeing it for the first time and you don't owe us any politeness. Score it 1–10 for: could a busy stranger understand what this is and what to do next in 5 seconds?

Give me:
1. SCORE /10 — one sentence why. (10 = obvious and irresistible, 7 = clear, 5 = it works but I had to work, 3 = confusing, 1 = no idea what this is.)
2. WHAT I SAW, first → second → third. Compare to what it is trying to say. If they don't match, say so.
3. THE 3 BIGGEST LEAKS, in order of what they cost the business. Quote the exact line or element.
4. THE ONE FIX that moves the score most — precise, not "make it clearer".
5. THE PROOF CHECK: anything claimed without evidence. Say "proof missing" and where it belongs. Do not invent proof.
6. WHAT A STRANGER STILL CANNOT PICTURE after 5 seconds.

Do not fix anything. Hand me the list.
What we actually sell: [ONE SENTENCE]
Who the stranger is: [AUDIENCE + WHAT THEY WANT]
Deliverable: [LINK / SCREENSHOT / PASTED COPY / FILE]
```

---

### 2. Copy gate (10 checks, pass/fail)
**One job:** catch weak copy before it costs you customers.
**Use when:** any draft — page, email, ad, script, post.

```text
Grade this copy like an editor who gets paid for conversions. 10 checks — PASS / FAIL each, with the exact line that fails.

1. PROMISE — is there one clear promise a stranger gets in 5 seconds?
2. ONE ASK — is there ONE next action, impossible to miss?
3. AUDIENCE — is it written to a specific person, in their words (not "everyone")?
4. PROOF — is every claim backed by a fact, name, number or testimonial? (mark anything missing [NEEDS PROOF], never invent)
5. SPECIFICITY — any sentence that would also be true for a competitor? Those FAIL.
6. HUMAN — AI tells present? (delve, leverage, "it's not just X it's Y", rule-of-three everywhere, equal paragraph lengths, em-dash drama)
7. SKIMMABLE — can you get the message reading only the first line of each section / bold text?
8. OBJECTIONS — is the first real objection answered before the reader has to think it?
9. RISK TRUTH — any guarantee, claim or number that could be challenged or is even doubtful? (FAIL if not defensible)
10. ENDING — does the last line make the next step obvious and easy?

Then: score /10 · the 3 worst fails by cost · THE ONE FIX that moves it most · what's actually strong (max 2, evidence only).

Copy: [PASTE]
What it is and where it goes: [PAGE / EMAIL / AD / SCRIPT]
What we sell + the ask: [FACTS]
```

---

### 3. Design / landing page gate (8 checks, pass/fail)
**One job:** the pre-launch look-over for any page or design.
**Use when:** a page or section is "done" — before the user sees it or it goes live.

```text
Grade this design with an 8-check gate — PASS / FAIL each, quoting the exact element that fails.

1. FIVE-SECOND TEST: from a screenshot alone, can a stranger say what this is and what to do? (FAIL if you'd need the copy explained)
2. HIERARCHY: is there ONE thing your eye goes to first, and is it the thing that matters? Any two elements competing → FAIL.
3. CONTRAST: text over background passes 4.5:1 (3:1 for large). Say which pair fails and the nearest passing hex.
4. SPACE: does it breathe — with whitespace grouped deliberately? Cramped or mechanical padding → FAIL.
5. CONSISTENCY: same radius, same type scale, same button treatment, same spacing rhythm throughout. One stray → FAIL (name it).
6. MOBILE: at 390px wide, does anything break, overflow or vanish from the primary path? (check the actual layout, not intent)
7. ASSETS: real images / logos / data, not grey boxes or placeholder copy? Any "Lorem", "Brand", "300×200" → FAIL.
8. TRUST: is there proof a stranger recognises (real name, number, review, client)? Empty proof spot → FAIL.

Then: passes /8 · the 2 fails that cost most · THE ONE FIX that lifts the look the most (specific) · ship / don't ship (1 line).
Do not redesign it. Name the fixes only.

Design: [LINK + SCREENSHOT AT DESKTOP AND 390PX]
Where it goes: [PAGE / DECK / AD]
One job it must do: [E.G. "get a booking"]
```

---

### 4. Visual QA scorecard (6 checks, real screenshots)
**One job:** verify with your eyes that the build is not a beautiful accordion of bugs.
**Use when:** after any page build or deploy — check the live thing, not the code.

```text
QA this page as a visual and functional tester. You have not built it. Use the actual rendered page — screenshots at 1440px, 768px and 390px wide (take them, don't assume).

Report PASS / FAIL for each, with a screenshot reference:
1. FIRST SCREEN: at 1440px and 390px, is the hero readable and is the CTA visible without scrolling? (390px: is the CTA above the fold or reachable?)
2. STATES: check hover / focus / active / disabled on buttons and links — a keyboard user must see where they are (visible focus ring).
3. INTERACTIONS: every clickable thing does what it says — nav links land, forms open, accordion opens, modal closes (Esc too), no dead buttons.
4. CONTENT: no placeholder text, broken images, lorem, "undefined", or wrong numbers. Check the copy matches the agreed spec.
5. LAYOUT: no horizontal scroll at 390px, no overlapping text, no cut-off images, no clipped headings.
6. SPEED: page feels usable in under 2.5s on a phone — name the heaviest asset if not.

Also: console errors, 404s, missing images (look at network), and "anything that looks fine in code but wrong on the page".
Then: list issues by severity (blocker / fix-before-ship / polish) with exact location. Do not fix them. Verdict: PASS or FAIL.

URL / file: [LINK OR PATH]
Task / page type: [WHAT IT SHOULD DO]
Agreed spec (if any): [DESIGN OR COPY SPEC]
```

---

### 5. Ship gate: is this safe to deploy? (8 checks)
**One job:** stop the boring disasters (broken links, wrong text, poisoned cache, missing 404).
**Use when:** right before every deploy / publish / push to live.

```text
Check this build against the ship gate. 8 checks — PASS / FAIL / CANNOT CHECK each, with the evidence (command output, HTTP status, screenshot).

1. BUILD: the build command ran clean, and the verify step passed (asset check / link check / tests). Show the last lines of output.
2. ASSETS: every referenced file exists on the live URL (CSS, JS, images, fonts) — fetch a couple and show status + content-type. 
3. MISSING-FILE BEHAVIOUR: a made-up asset path returns 404 AND is NOT cached (`no-store`, no `immutable`). Missing pages return a real 404 page. (Cache-poisoning guard.)
4. LIVE DIFF: what changed on the live site vs the repo being deployed — anything that shouldn't be there (old pages, test copy, debug)?
5. ROUTES: every internal link and CTA works from the live URL — click them (or fetch them) and show status.
6. CONTENT: real prices, phone, address, client names, dates — no placeholders, no lorem, no "[INSERT]".
7. SECRETS: no API key, token, password or private URL in the client bundle, HTML, or source maps.
8. ROLLBACK: the exact command/link to revert to the previous version is written down and verified it exists.

Then: blockers first; the one risk that scares you most; verdict SHIP / HOLD + the smallest gate to pass before shipping.
Do not deploy anything. Report only.

URL / build: [LIVE URL + HOW IT WAS BUILT]
Expected change: [WHAT THIS DEPLOY DOES]
Rollback available: [YES/NO + HOW]
```

---

### 6. Code review gate (checklist for a fresh reviewer)
**One job:** the questions a senior would ask before merging, in 2 minutes.
**Use when:** any PR, diff, or "it works on my machine" handoff.

```text
You did not write this. Review it like the senior who has to maintain it on a Friday night.

Answer each, in order, one line each — and quote the line where it applies:
1. Does it do what was asked — exactly, and nothing weird on the side?
2. The happy path: does it actually work end-to-end for a real user?
3. The unhappy path: empty, wrong, big, slow, double-click, refresh, back button, offline — where does it break?
4. Data: what gets stored, sent or deleted — and can it be lost, duplicated, or exposed?
5. Security: user input, auth checks, secrets, third-party calls — anything sloppy?
6. Simplicity: is there a simpler way to write this that a stranger gets in 30 seconds? Any dead code / unused import / debug print left?
7. Tests / verification: what proves this works, and would a stranger be able to run it?
8. Scope: did the change stay in its lane, or touch things nobody asked about?

Score 1–10 (+ one line why). The 3 biggest risks. THE ONE FIX that matters most. Clear to merge? YES / NO (with the one condition).
Rules: no praise for style points; if it's fine, say "fine — merge" and still list the top 3 risks.

Asked for: [THE BRIEF]
The diff / files: [PASTE OR PATH]
How it was verified: [TESTS / CHECKS / SCREENSHOTS]
```

---

### 7. The verdict: SHIP / FIX / KILL (for anything)
**One job:** end a review with a decision, not a discussion.
**Use when:** after any scorecard or review — the part where the reviewer has to commit.

```text
Give me a verdict. One of three, and nothing else: SHIP · FIX · KILL.

- SHIP: it passes the gate. State the one thing to check after launch, and the kill-switch/rollback if it goes wrong.
- FIX: it's close. Give the ONE fix (the highest-leverage one) and the exact condition that then makes it SHIP. Not a list of 10 notes.
- KILL: it doesn't do the job. Say in one sentence what's wrong at the root — and what would have to change for it to be worth revisiting.

Format exactly:
VERDICT: [SHIP / FIX / KILL]
WHY: one sentence, the evidence.
NEXT: one action, one owner, one date/timeframe.
WHAT WOULD CHANGE MY MIND: one line.

Do not soften it. Do not give two verdicts. If the evidence is thin, say "FIX — cannot judge without [X]" rather than guess.

The deliverable: [WHAT WE ARE GRADING]
The scorecard result / evidence: [PASTE]
Deadline: [WHEN IT MUST BE DECIDED]
```

---

### 8. Prompt quality gate (before keeping a new prompt)
**One job:** make sure a prompt you just wrote will actually work for someone else.
**Use when:** adding a prompt to this library, a bot, or a skill.

```text
Grade this prompt against the 10 checks. PASS / FAIL each, with the missing piece to add.

1. ONE JOB — is there exactly one job in one sentence? (two "and"s → FAIL)
2. ROLE — one line: who is speaking and why they can judge this?
3. INPUT — what gets pasted in, bracketed, with a legend if placeholders need explaining?
4. FIRST MOVE — does it tell the model what to do BEFORE answering (ask first / restate / research first / draft now)?
5. RULES — 3–6 concrete constraints that stop the known bad output (no inventing facts, one question at a time with a recommended answer, no building yet)?
6. OUTPUT — a shape you could not misread (lines, bullets, table columns, JSON, file)?
7. STAKES — does it say what breaks if the answer is wrong?
8. GRADING — if this is a review/critique prompt: does it forbid praise and forbid fixing it itself?
9. CONSISTENCY — does anything in it contradict another part? Any instruction the model cannot obey at once?
10. PLAIN WORDS — any jargon the intended reader would not use? Any word doing filler work?

Then: score /10, the 2 weakest checks and the exact line to add for each, and "KEEP AS IS / FIX FIRST".
If nothing fails, say "KEEP — tested shape" and stop.

The prompt: [PASTE]
Who will use it and where: [PERSON AFTER A JOB / BOT INSTRUCTIONS / LIBRARY]
```

---

---

### 9. The Security & Stability gate (code — before deploy)
**One job:** the non-negotiable code gate. Security first, stability first — no exceptions, no "for now".
**Use when:** any code that touches auth, money, user data, uploads, admin areas — and every production deploy. Run with the Attacker (13 #3) and stability review (01 #20).

```text
Run the Security & Stability gate. 12 checks — PASS / FAIL / CANNOT CHECK each, with file + line or the output that proves it. NO-PRAISE.

SECURITY
1. INPUT — is everything from users/URLs/forms/APIs validated and escaped server-side before it reaches a query, HTML, a command or an eval?
2. AUTH — is permission checked server-side on EVERY route and action (not by hiding buttons)? Can changing an ID/URL reach someone else's data?
3. SECRETS — any key, token, password or private URL in client code, bundle, source maps, logs, HTML or error output?
4. ABUSE — rate limit / captcha / spam guard on login, forms and anything that costs money; size caps on bodies and uploads?
5. HEADERS/TRANSPORT — HTTPS, cookie flags (httpOnly, secure, sameSite), no debug/stack-trace output on live, CSP if set.
6. DEPENDENCIES — any known-critical vuln, abandoned package, or unused library we're shipping?
7. ADMIN doors — no leftover test endpoints, debug modes, admin exports, or "temporary" open routes.

STABILITY
8. ERRORS — every fetch/await has a timeout and an error path; no unhandled rejection; no silent catch; the user sees a clear message (not a white screen, not a stack trace).
9. DATA — deletes/updates are scoped; destructive actions confirm; a double-click, retry or back-button cannot duplicate or corrupt (idempotent).
10. BLAST RADIUS — can one failure take the site down? feature flag / staged deploy / rollback known and tested? backup restored at least once?
11. SLOW — measured, not guessed: the page is usable on a phone over 4G; biggest assets sized; no heavy JS on the critical path.
12. WATCH — if this breaks at 3am, who or what notices? (log / alert / a health check / nobody → FAIL)

Then: score PASS count /12 · the 3 fails by severity (Critical / High / Medium) · the ONE fix before deploy · verdict: SHIP / FIX FIRST / DO NOT SHIP. If a check could not be run: CANNOT CHECK is not a pass — name what would settle it.
Do not fix anything. Report only.

Code / URL: [PATH OR LIVE URL]
What it touches: [AUTH, PAYMENT, USER DATA, FILES, NOTHING]
How it deploys: [HOST / PIPELINE]
```

---

### 10. The Completion Certificate (the Zero-to-Hero sign-off)
**One job:** the final proof that a whole project is actually done — not just "it builds".
**Use when:** a full 0→hero build (01 #16), or before telling the user a project is finished.

```text
Sign off this project — or refuse to. You did not build it. Answer 10 questions with evidence; one FAIL means NOT DONE.

1. DEFINITION OF DONE: every DoD line PASS, with the evidence (from 01 #22).
2. THREAT MODEL: done and the minimum security set built in, each with its check (01 #21).
3. STABILITY REVIEW: done; the 3 worst failures either fixed or accepted in writing (01 #20).
4. SECURITY & STABILITY GATE: 12/12 PASS, or the fails are Medium and named (Scorecard #9).
5. RUTHLESS CHECKER: round-2 score SHIP (13 #5) — not "round 1 was good".
6. LIVE, NOT LOCAL: the deployed URL works from a cold browser: the happy path + one error path, on desktop AND phone; no console errors. (Give the URL and what you saw.)
7. DATA + ROLLBACK: the revert step exists and is tested; backups exist (and were restored at least once).
8. HANDOVER: the next owner (me, a teammate, a bot) has: what it does · how to run/deploy · where things live · how to check it's healthy (the one weekly check).
9. EDGE PASS: the Edge sentence, the one move that compounds from this, and what to reuse (12 #1).
10. WHAT IS NOT DONE: the honest list of deferred items, known limits and things you could not verify — no green-washing.

VERDICT: COMPLETE / NOT COMPLETE — one line why. If NOT COMPLETE: the single most important missing item and who does it by when.
Do not invent evidence. "I think it works" = NOT VERIFIED.

Project: [NAME + LINKS]
Evidence so far: [PASTE URLs, SCREENSHOTS, CHECK OUTPUTS]
```

## How to use these without becoming a robot

- Pick **one** gate per job: 1 for general, 2 for copy, 3–4 for design, 5–6 + **9** for code, 7 to close anything, **10** to sign off a whole project.
- A score is only useful if a stranger would land within 1 point of it. If the reviewer can't name the exact failing line, the score is noise.
- Keep the **ONE FIX** rule: never leave a review with 10 items — the owner does the highest-leverage fix, re-scores, repeats.
- The builder and the grader must not be the same pass: start a fresh chat, or another agent, and paste the deliverable + the original ask.
- The 5-hat Ruthless Checker (`13-ruthless-checker.md`) is the universal version of gates 1–6: use it when no specialised gate fits.
