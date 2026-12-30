# 03 — Design & Art Direction Pack (13 prompts)

For websites, landing pages, decks, UI, brand, illustration and motion briefs. Pair with `11-scorecards.md` #3 (design gate) and #4 (visual QA).
**Golden rules here:** brief before pixels · steal mechanisms not pixels · lock one direction before building · critique with a stranger's eyes · whitespace is a feature.

---

### 1. Design brief before pixels (6 lines)
**One job:** give the designer (human or model) enough to make the first draft right.
**Use when:** before any page, deck, brand piece or illustration starts.

```text
Turn my ask into a 6-line design brief. Ask me at most 3 questions first, one at a time, with your recommended answer.

The brief must be exactly these 6 lines:
1. WHO / WHAT: what this is, in one sentence a stranger gets.
2. ONE JOB: the single thing this design must make someone feel or do.
3. AUDIENCE + CONTEXT: who sees it, where (phone scroll, laptop, projector, print) and in what mood.
4. ENERGY: three words for how it should feel, and two it must NOT feel like.
5. REFERENCES: 2–3 real examples (links or names) + what exactly we take from each (one mechanism each — not "I like it").
6. CONSTRAINTS: brand tokens we must keep, what we must not change, technical limits (speed, CMS, no-JS, accessibility).

Do not propose colours, fonts or layouts yet. End with "BRIEF — confirm or correct".

Project: [WHAT WE ARE MAKING]
Business goal: [WHY]
Existing brand assets: [TOKENS, LOGO, FONT IF ANY]
```

---

### 2. Steal 3 mechanisms from references
**One job:** copy the thinking behind good work, not the pixels.
**Use when:** you have references and need to say what to actually take from them.

```text
Here are my references. Do not describe them like a mood board. For each one, name the ONE mechanism that makes it work, then how we would use that mechanism for our job — in our own look, not a copy.

Give me a table: reference · the mechanism (1 line, in plain words: "what it does to the eye") · how we use it here · what we must NOT lift (logos, layouts, copy, assets).
Then: the 3 mechanisms I should combine, and the 1 reference I should ignore and why.
Beware: if two references use the same mechanism, say so and drop one.

Job: [WHAT WE ARE MAKING + ITS ONE JOB]
References: [LINKS / SCREENSHOTS / NAMES]
Our look so far: [COLORS, FONTS, MOOD OR "none yet"]
```

---

### 3. Art direction locked (pick one of three)
**One job:** commit to one direction so the build stops drifting.
**Use when:** before the first section gets built, or when two people argue about "the look".

```text
Give me 3 distinct art directions for this project so we can lock one. Not the same direction with different colours — real alternatives.

For each direction:
- Name (two words, memorable)
- In one sentence: the feeling it gives a stranger in 5 seconds
- Palette: 1 background, 1 ink, 2 accents — hex codes, with contrast ratio of text on background
- Type: one display face + one text face (Google/Fontsource only unless I allow others), with sizes for H1/H2/body
- Layout signature: the one thing that repeats on every section (grid, corner mark, rule line, spacing rhythm)
- Motion: 2 moves max (what moves, when)
- Reference vibe: 1–2 real sites/decks to compare, and what we borrow
- Risk: what could make this look cheap or dated

After the 3: my pick (one) and the reason. I will confirm; do not build until I do.

Project: [WHAT + ONE JOB]
What we must keep: [BRAND TOKENS / EXISTING ELEMENTS]
Audience: [WHO + MOOD]
```

---

### 4. Hero-first layout plan (text wireframe before build)
**One job:** decide the first screen and the order of sections before writing markup.
**Use when:** a landing page or section built from scratch.

```text
Write the layout plan for this page as a text wireframe — no code, no copy yet.

Give me:
1. First screen (above the fold): what the visitor sees, in order (eyebrow → H1 → sub → proof strip → button → visual). One line each, saying what the image shows and where the eye goes first, second, third.
2. The next 4–6 sections in order, each with: one-job-headline · what visual/proof it carries · why it comes at this point in the story.
3. The one section I should cut (people usually add one too many).
4. Mobile order: what drops below the fold, what stays, what collapses.
5. What must be answered before the first scroll (the 3 questions a stranger arrives with).

Rules: one idea per section, no section without a visual or proof or action. Justify the order in 5 words per section (e.g. "proof before price").

What the page sells: [ONE LINE]
Who lands on it: [AUDIENCE + HOW THEY GOT HERE]
Assets we have: [IMAGES, LOGOS, TESTIMONIALS, SCREENSHOTS]
```

---

### 5. Critique as a first-time visitor (stranger score)
**One job:** an honest 1–10 on "does this work on a stranger".
**Use when:** any page/design is "done" — before showing the client or shipping.

```text
You are a first-time visitor who has never heard of this brand. Be brutally honest. Do not praise anything weak.

Look at this and give me:
1. Score out of 10: could a stranger figure out what this is for and what to do next in 5 seconds? One sentence why.
2. The 3 things that hurt it most, in order of cost to the business.
3. The one thing to fix first and what a stranger does instead if we don't.
4. What a stranger still cannot picture after 5 seconds.
5. What they see first (in words) — then what they see second. If they don't match what the design means to say, say so.

No invented reviews, prices or proof. If proof is missing, say "proof is missing" and where it belongs.

Design: [LINK / SCREENSHOT / PASTED COPY]
What we actually sell: [ONE SENTENCE]
Who the visitor is: [AUDIENCE + WHAT THEY WANT]
```

---

### 6. Critique with a senior art director's vocabulary
**One job:** name the design problems with professional words you can act on.
**Use when:** feedback so far is "I don't like it" or "looks off".

```text
You are a senior art director reviewing this work before it goes to a client. No politeness, no vague words.

Give me:
1. A 5-line verdict: what it is, what it's trying to be, how far off it is.
2. The 5 biggest issues, each named with the correct term and one plain sentence of what that means and where it shows. Use terms like: visual hierarchy, contrast ratio, type scale, line length (measure), leading, grid, alignment, optical balance, density / whitespace, colour weight, competing focal points, consistent radii, orphan/widow, motion timing/easing, padding vs margin rhythm.
3. For each issue: the smallest change that fixes it (number or direction, not "adjust").
4. The ONE issue I must fix before it goes anywhere.
5. What is actually good — exactly 2 things, only if true. Otherwise "nothing yet — fix the above first".

Rules: no redesign fantasies, no "explore other directions". Fix what is in front of us.

Design: [LINK / SCREENSHOT / CODE]
Context: [WHERE IT APPEARS + THE ONE JOB]
Brand tokens: [COLOURS / FONT / SPACING IF KNOWN]
```

---

### 7. Typography pass
**One job:** make the type hierarchy do the work.
**Use when:** text looks "flat" or hard to scan.

```text
Review only the typography here. Do not touch layout, colour or copy except to show the change.

Give me a table: element · now · change to · why (1 line). Cover: H1, H2, body, labels/eyebrows, buttons, captions.
Check and fix: one clear size hierarchy (no two headings competing), sizes and line heights for readability, line length (aim 45–75 characters wide on desktop), weights (bold is expensive — where to use it), uppercase tracking on small labels, orphan headings, and mobile sizes (body never under 16px).
After the table: the 2 changes that matter most and what they fix visually; then a simple type scale I can paste into tokens (px values, clamp() for headings).

Design context: [WHY THIS CONTENT — WHO READS IT, WHERE]
Current styles: [CSS / SCREENSHOT / FONT NAMES]
Fonts available: [LIST OR "Google Fonts only"]
```

---

### 8. Colour pass (ink + one accent + air)
**One job:** a palette that reads clearly and has a point of view.
**Use when:** colours were picked from instinct and now look muddy or noisy.

```text
Review and rebuild the colour for this design. Give me a lean system, not a palette dump.

Deliver:
1. Tokens table: name · hex · where it is used · contrast vs the background it sits on (with ratio).
   Structure: 1 background, 1 ink (text), 1 muted ink, 2 accents MAX (one for action, one for highlight/alert), plus states if there are forms/buttons.
2. Contrast check: every text/background pair at least 4.5:1 (large text 3:1). Mark fails and give the nearest passing hex.
3. Where colour is wasted: decorations that compete with the CTA, gradients with no job, rainbow icons.
4. The one change that makes the design instantly calmer or more confident.
5. An accent discipline rule (e.g. "the accent appears only on one thing per screen").

Constraints: brand colours we must keep [HEX], accessible for colour-blind users, dark mode if relevant.
Design: [CSS / SCREENSHOT / TOKENS]
Mood: [3 WORDS]
```

---

### 9. Density & whitespace audit (what to delete)
**One job:** make the design breathe by removing what's not earning rent.
**Use when:** everything looks "packed", busy, or obviously AI-templated.

```text
Audit this design for density and whitespace. Be strict.

Give me:
1. The single most crowded area and what is causing it (too much text? too many boxes? competing visuals?).
2. A DELETE list: elements to remove entirely (with why) — aim for at least 3 if they exist.
3. A SPACE list: margins/padding/section gaps to increase or decrease, with approximate px and the reason (grouping vs separation).
4. The rhythm: does spacing come from a scale (4/8/12/16/24/32/48/64…) or is it hand-picked? Give me the one scale this page should use, and where the worst offenders break it.
5. What the page loses if we apply this — if the answer is "nothing", confirm.
6. The one change that buys the most calm for the least effort.

Rules: no adding new content, no redesign. Unarmed with "it feels empty" — whitespace has a job (grouping, rest, focus).

Design: [LINK / SCREENSHOT / CODE]
Goal: [WHAT THIS DESIGN IS FOR]
```

---

### 10. Design tokens as JSON (one source of truth)
**One job:** lock the visual system so every page and agent stays consistent.
**Use when:** a look is chosen and you want it reusable across pages, decks, or agents.

```text
Turn this art direction into design tokens. Output JSON only, plus a 5-line usage note.

Schema:
{
  "color": { "bg": "", "surface": "", "ink": "", "muted": "", "accent": "", "accent2": "", "line": "", "success": "", "warning": "", "danger": "" },
  "font": { "display": "", "text": "", "mono": "" },
  "type": { "h1": {"size":"", "line":""}, "h2": {}, "h3": {}, "body": {"size":"", "line":""}, "small": {}, "eyebrow": {} },
  "space": { "1":"4px", "2":"8px", "3":"12px", "4":"16px", ... },
  "radius": { "sm":"", "md":"", "lg":"", "full":"" },
  "shadow": { "sm":"", "md":"" },
  "motion": { "fast":"", "base":"", "ease":"" }
}
Rules: every colour must state where it's used in the usage note; type sizes use clamp(min, fluid, max) where sensible; use system or allowed fonts only; everything accessible (contrast ≥ 4.5:1 for body, 3:1 for large).
After the JSON: 5-line usage note (which token goes where, the accent discipline, the one thing never to do with these tokens).

Art direction / brand: [COLOURS, FONTS, REFERENCES, CONSTRAINTS]
Where it will be used: [SITE FRAMEWORK / DECK / BOTH]
```

---

### 11. Slide map for a deck (1 idea, 1 visual, ≤7 words)
**One job:** plan the deck so every slide says one thing.
**Use when:** a training deck, pitch, class or sales deck — before any slide design.

```text
Turn my deck ask into a slide map. Do not write full slides, do not design yet.

Give me a table: # · slide title (≤7 words) · the ONE idea on it · the visual (chart / photo / screenshot / diagram / big number / list of 3) · the line the presenter says (1 spoken sentence, not shown on slide) · time.
Rules:
- Max 15 content slides unless I said otherwise. If I gave you 30 minutes, cut to fit.
- Every slide has ONE job; if two slides do the same job, merge or kill.
- No "agenda" slide, no "thank you" slide, no wall-of-text.
- The opening slide (hook) and the closing slide (one ask) must be named explicitly.
- Mark any slide that needs data/assets we do not have as [NEEDS: ___].

Deck goal: [WHAT MY AUDIENCE SHOULD DO/THINK AFTER]
Audience: [WHO + WHAT THEY KNOW]
Time: [MINUTES]
Existing material: [DOC, OUTLINE, OLD DECK, LINKS]
```

---

### 12. Make the phone version work (mobile-first relayout)
**One job:** decide what changes when the screen is 390px wide (and it isn't just "stack everything").
**Use when:** the desktop design is done or nearly done.

```text
This design must work on a phone. Do not just shrink it. Give me the mobile decisions in plain words:

1. Section by section: does it stack, become two columns, go full-bleed, hide, collapse behind a tap, or become a swipe — and in what order things stack for the phone reader (top to bottom, one line each)?
2. What breaks on a phone that looks fine on desktop: long words, tables, hover-only actions, tiny type, inputs, fixed heights, autoplaying video, heavy images and fonts.
3. Touch: tap target sizes (≥44px), sticky CTA or not, where the thumb reaches, and any swipe that needs a visible hint.
4. The performance budget: what to drop or lazy-load first (biggest KB) so 3G/4G still feels fast.
5. The layout of the first screen on a phone: which 3 things must be in it and what leaves.
6. The one change I might resist that clearly helps mobile (e.g. fewer options, sticky CTA).

Design: [LINK / SCREENSHOT / CODE]
Device budget: [e.g. 390×844, 3G fast, older Android]
```

---

### 13. Illustration / mascot / image brief (character sheet)
**One job:** get a usable image or character out of an image model first try.
**Use when:** you need a consistent mascot, hero image, scene or illustration.

```text
Write the image brief for this asset. Output: subject · style (2 references with names) · composition (where the subject sits, what's behind, negative space for text on the left/right) · lighting (direction + quality, in plain words) · colour (palette and what the accent is) · lens / camera (if photo) · mood (3 words) · what to avoid · and 3 prompt variants (short, detailed, character-consistent).
For a mascot: add a turnaround sheet spec — front, 3/4, side, eyes and mouth states (neutral, happy, surprised), palette hexes, and the one thing that must stay the same in every render.
Rules: no text inside the image unless asked; no extra fingers, no busy backgrounds behind text; keep one accent colour for brand consistency; each variant must be self-contained (reference images described, not "like before").
Give me a 1-line "consistency tag" I can paste at the end of every future prompt for this character/asset.

Asset: [WHAT IT IS FOR + WHERE IT GOES]
Look so far: [LINKS TO PREVIOUS RENDERS / BRAND TOKENS]
What must never change: [E.G. "teal cap, rounded eyes, no jacket"]
```

---

## Quick self-check before handing design work back
- Is there a 6-line brief (Prompt 1) and ONE chosen direction (Prompt 3) — or are we on version 7 of instinct?
- Did the layout order get decided before the build (Prompt 4)?
- Would a stranger score it 7+ (Prompt 5)? What's the ONE fix?
- Does it pass the design gate (Scorecard #3) and the visual QA with real screenshots (Scorecard #4)?
