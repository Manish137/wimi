# UXY DESIGN BRIEF — Women's Psychology App

**Role:** UXy, UX Designer — design-stage input under Manish's harness (Plan v2 §8, Step 5; also the Step 4 research-synthesis checkpoint, §6 preamble / Gap 19)
**Date:** 2026-12-01
**Status:** DESIGN ONLY — nothing built. This brief restructures Plan v2 §6, which is explicitly a DRAFT UXy may restructure (§6 preamble). Safety/ethics constraints in Plan v2 §7 are NOT architecture and are treated as binding constraints throughout.
**Provisional on D1:** Target-user decision D1 is pending with Manish. This brief designs for the plan's proposal — **Both (men + women), two entry paths + a shared Together section** (§3.1 recommendation). If D1 lands differently, §3 of this brief must be re-issued before build; the evidence-label system (§4), honest-headline design (§5), accessibility (§7) and guardrails do not change.
**Evidence basis:** Only Facty-verified values from the dossier (`~/workspace/research_notes/womens-psychology-app-research-20261201-2015/report.md`, Appendix A records A1–A28) are used as worked examples in this brief. Quarantined / UNVERIFIED items from the dossier (book total, archetype %, women-specific global attachment %, Gottman "94% accuracy", Carothers & Reis taxometric claim, Feingold tender-mindedness specific *d*, §9 app-landscape UNVERIFIED items) **do not appear anywhere in this design as content, placeholder copy, or example numbers** — see Risk R-2.

---

## 0. Top design decisions (summary for the gate)

1. **No types anywhere in the navigation.** The organising spine is **Life Stages × Dimensions**, not categories of women. There is no "Types" section, no type cards, no type colours, no type quiz entry point (HS-1, HS-3).
2. **Two doors, one house.** *For Him* and *For Her* are entry paths (starting points and reading order), not walled gardens. Every module is reachable from both paths and from a shared topic index; paths differ in framing, sequence and reflection prompts — never in which facts a user is allowed to see.
3. **Evidence label is part of the sentence, not decoration.** Every claim card opens with its full-text label in words. Colour and icon are redundant reinforcement only (§4). A user who cannot see colour, or who uses a screen reader, loses nothing.
4. **The honest headline is the hero, not an apology.** Home leads with what science *can* show — overlap, life stages, dimensions, real prevalence with limits — visualised richly. "No validated types / no global %" is presented as a finding with its own visual module, not as missing content (§5).
5. **Every % is a card with its limits printed on its face.** No naked numbers anywhere in the UI — not in heroes, banners, share cards, or quiz feedback (HS-2, §5.3.2).
6. **Mobile-first, one concept per screen section, one visual per concept.** Built for a phone held in one hand, read in short sessions, often in low-attention contexts.

---

## 1. Design principles

| # | Principle | What it forbids in design |
|---|---|---|
| P-A | **Averages are not people.** Every group finding is visually paired with its overlap / within-group variation. | Two-bar "men vs women" charts with no distribution; copy or imagery implying all women share a trait. Mandatory home-screen line (Plan §7.1): group averages ≠ any individual woman. |
| P-B | **Uncertainty is content.** Limits (sample, country, year, WEIRD skew) are designed as first-class, readable elements — same type size as body copy, never footnote-grey. | Hiding limits behind "details" taps, asterisks, or a single global disclaimer page. |
| P-C | **Understanding, never handling/decoding.** Language of listening, asking, supporting (§7.3). | Labels like "Decode her", "Handle her moods", "What she really means". Every scenario ends with the mandatory guardrail line: **"You cannot know what she is thinking — ask, don't infer."** |
| P-D | **No gendered visual shorthand.** Neutral palette; no pink/blue coding, no Venus/Mars iconography, no silhouette stereotypes in illustration. Him/Her paths are distinguished by words and layout, not by colour-coding people. | Pink = women / blue = men anywhere, including charts (charts use labelled, patterned, non-gendered series colours — §6.4). |
| P-E | **Education, never diagnosis.** Trackers show the user's own entries back with no interpretation (§7.4). | Any visual that scores, grades, flags or colour-codes a user's journal/tracker entries as healthy/unhealthy. |
| P-F | **Help is on the screen, not in a menu.** Crisis/abuse resources sit on the same screen as any module that triggers §7.5.2 rule 3 — designed into the module template, not added later. | A "Resources" link only in a footer for high-risk modules. Pilot criterion P-5 (find resources within 10 seconds) is a design requirement, not a test-stage hope. |

**Tone (all paths):** warm, plain, respectful, Hinglish-friendly simple English (Plan §3.2). Reading level target: plain language, short sentences, every technical term defined at first use and in the Glossary. No clinical coldness, no dating-coach voice, no "girlboss"/"queen" archetype language.

---

## 2. Information architecture

### 2.1 Format rules (Manish's standing format, Plan §4)

- **Separate linked HTML page per module.** Each module is one page with a stable URL, its own `<title>`, and working back/forward navigation — shareable and resumable on a phone.
- **Inline SVG / CSS visual for every concept — no exceptions, no cap.** A concept with no visual is a design FAIL at UXy final review. Visuals are hand-built SVG/CSS (accessible, lightweight), never stock photos of stereotyped "emotional woman / logical man" imagery, and never AI-generated images carrying text/numbers (standing image rule: generators cannot be trusted with words/numbers; all numbers in visuals are real HTML text or SVG `<text>` set from the verified record, so Facty's built-app re-check can read them).
- **Every visual ships with:** (a) a visible caption stating what it shows and its limit, (b) a text alternative / data-table equivalent for screen readers (§7), (c) the evidence label of the claim it visualises.

### 2.2 Sitemap (restructured from Plan §6 draft)

```
HOME  (index.html)
│
├── START HERE
│   ├── How to read this app — evidence labels, averages ≠ individuals, 18+ scope
│   └── The honest headline — no validated "types", no global %: what science offers instead
│
├── ENTRY PATHS (guided sequences over the shared modules — §3)
│   ├── For Him — Understanding Better        (path page, ordered module list)
│   ├── For Her — Knowing Yourself            (path page, ordered module list)
│   └── Together — Shared Learning            (path page + conversation cards)
│
├── EXPLORE BY LIFE STAGE  (the replacement spine for "types" — §5)
│   ├── L1 Puberty & Adolescence — written for adults (parents, educators, reflection) [18+ framing, §3.3]
│   ├── L2 Adulthood — cycles, work, relationships, load
│   ├── L3 Pregnancy & the Year After Birth   ★ high-risk gate (HS-5)
│   ├── L4 Perimenopause & Menopause          ★ high-risk gate (HS-5)
│   └── L5 Ageing & Later Life
│
├── EXPLORE BY TOPIC / LEVELS  (synthesis model — labelled "Teaching model", §4)
│   ├── T1 Body & Hormones — what changes, what doesn't
│   ├── T2 Mind & Cognition — maths parity, small average differences, large overlap
│   ├── T3 Emotion & Stress
│   ├── T4 Personality as Dimensions — Big Five continua, temperament dimensions
│   ├── T5 Attachment as Dimensions — anxiety & avoidance axes, not boxes
│   ├── T6 Relationships & Communication — skills for all partners (§7.3 rules apply)
│   ├── T7 Society, Roles & Culture — social role theory, double binds, WEIRD limits
│   └── T8 Mental Health & Wellbeing — prevalence with limits ★ high-risk gate (HS-5)
│
├── SIMILARITIES & DIFFERENCES  (Plan Track D, promoted to its own section)
│   ├── S1 Mostly Similar — Hyde's Gender Similarities Hypothesis, visualised
│   ├── S2 Where Averages Differ — effect sizes with overlap, by domain
│   └── S3 Myths vs Facts — interactive (screen spec §6.3)
│
├── CHALLENGES  (Plan Track C, distributed + collected)
│   ├── C1 Research Bias — the male default in science (FDA 1977 / NIH 1993, A25)
│   ├── C2 Load, Care & Work
│   ├── C3 Safety & Violence — prevalence with WHO attribution ★ high-risk gate (HS-5)
│   └── C4 Bias in Everyday Life — stereotypes, objectification, role-congruity
│
├── REFLECT & PRACTISE  (no-diagnosis zone, §7.4 / §7.8)
│   ├── Reflection prompts (unscored, local-only)
│   ├── Pattern journal / tracker (local-only, display-only, no interpretation)
│   ├── Scenario practice — "multiple readings + ask, don't infer" (§6.5)
│   └── Learning-check quizzes (content questions only — HS-3 ban applies)
│
├── LIBRARY
│   ├── Landmark books & how the field grew (Division 35, 1973; PWQ, 1976 — A26)
│   │     └── "How many books?" — the honest answer page (§5.3)
│   ├── Glossary — plain definitions
│   └── Sources & Methods — per-claim records, bibliometric note, correction log (§7.12)
│
└── HELP & SAFETY (persistent, also embedded per-module where triggered)
    ├── Help resources — localised per D9 (HS-6: not finalisable until D9)
    ├── Privacy — what stays on your device (§7.8)
    └── Report an error / concern (§7.12)
```

**Restructure notes vs Plan §6 draft:** (a) Tracks A–D are kept as *paths and sections* but modules live once, in Life Stage / Topic, and paths link to them — no duplicated content drifting apart. (b) "Challenges" (§6.3) becomes both a collected section and cross-links inside life-stage modules, because users look for challenges by stage ("postpartum", "menopause"), not by the word "challenges". (c) Track D is promoted out of being "a track" — similarity/difference literacy is core, needed by both paths early. (d) A dedicated *Start Here* precedes both paths: label comprehension (pilot P-3, ≥80%) cannot be left to chance inside modules.

### 2.3 Module template (every module page, identical skeleton)

1. **Header:** module title (plain language), path breadcrumbs (e.g. Life Stage › Pregnancy & Year After), reading time, overall module evidence note.
2. **"In one line" summary** — one sentence, labelled.
3. **Concept blocks** (3–6 per module): heading → 2–4 short paragraphs → **inline SVG/CSS visual** → claim card(s) with evidence label + "Studied in:" line → "What this does NOT mean" box (the anti-stereotype counterweight — mandatory on every difference/prevalence concept).
4. **% cards** where a verified % exists (§6.5 spec); the explicit "no reliable % exists" card where one was asked for but does not exist.
5. **Myth vs Fact strip** where the topic has a known popular myth.
6. **Reflect / Practise** (optional, unscored) and/or learning-check (2–4 content questions).
7. **Help resources block** — mandatory, on-screen, for every §7.5.2 trigger module.
8. **Sources footer for the module:** primary citations in full text, "last evidence check" date field, Report-an-error link.
9. **Next module** link following the path the user arrived by (path context is preserved in navigation, not in content forks).

★ High-risk modules (Plan §7.5.1: PMDD/PMS content, postpartum depression & psychosis, menopause information, depression & anxiety prevalence, trauma/sexual-violence, any self-harm-adjacent content) use the same template plus clinician sign-off status in the build checklist (HS-5) — if sign-off is absent, the module is absent from launch navigation entirely, not greyed out or "coming soon".

---

## 3. The two entry paths + Together (provisional on D1)

### 3.1 Entry flow

```
HOME
 ├─ Hero: honest headline + averages≠individuals line + 18+ line
 ├─ "Where would you like to start?" — three equal cards:
 │     [ I want to understand her better ]   → For Him path
 │     [ I want to understand myself ]       → For Her path
 │     [ We're learning together ]           → Together path
 ├─ "Or explore freely" → Life Stage / Topic indexes (no path required)
 └─ Start Here strip (evidence labels in 60 seconds) — shown to everyone
        ↓ (first visit, any path)
START HERE (one short page, skippable on return visits, always linked)
        ↓
PATH PAGE: ordered module list with progress ticks (local, no account),
           each row = module title + one-line promise + evidence note
        ↓
MODULES (shared pages, §2.3) → path-aware "Next" at the foot
```

- **No forced path.** Free exploration is a first-class option on Home; paths are guidance, not gates. No account, no sign-up wall, no gender declaration form — the user *chooses a starting point*, the app never asks them to declare or prove a gender. Path choice is stored locally only, changeable in one tap ("Switch starting point") on every path page.
- **No path lock-in.** A user on the For Him path who opens a For Her sequenced module sees the same page; the only path-specific elements are the introductory framing paragraph at the top of the path page and the reflection prompts — never different facts.
- **Return visits:** Home remembers (locally) the chosen path and last module: "Continue — Relationships & Communication, part 2". Clearing this is part of the ≤3-tap delete-all control (§7.8).

### 3.2 Path definitions, tone, and label rules

| | **For Him — Understanding Better** | **For Her — Knowing Yourself** | **Together — Shared Learning** |
|---|---|---|---|
| **Path title (exact)** | "For Him: Understanding Better" | "For Her: Knowing Yourself" | "Together: Learning Side by Side" |
| **Promise line** | "What research actually shows — and how to listen, ask, and support better." | "What research actually shows about your mind, stages, and strengths — without the myths." | "Shared modules and conversation cards for partners, family, and friends." |
| **Sequence logic** | Start Here → Mostly Similar (S1) → Listening & Communication (T6) → Life stages a partner may experience (L3, L4 overviews) → Load, Care & Work (C2) → Scenarios | Start Here → Life-stage map (own stage first) → Dimensions, not boxes (T4, T5) → Cycle & Mood: what's proven, what's not (T1/L2) → Stress, Load & Mental Health (T8) → Myths I've absorbed (S3) | Start Here (both) → Mostly Similar (S1) → Conversation cards → Conflict vs Abuse: knowing the difference (§7.3) → Shared load & support planning |
| **Tone** | Respectful, practical, zero blame, zero "handling/decoding" framing. He is a learner, not a fixer; she is a person, not a puzzle. | Warm, agency-first, zero pathologising. Normal variation is the default frame; help-seeking is presented as strength. | Neutral "we" voice. Inclusive of same-sex couples, family and friends — examples rotate relationships and never assume a male/female pairing in every card. |
| **Path-specific features** | Scenario practice (§6.5); "ask, don't infer" guardrail on every scenario answer. | Reflection prompts; local-only pattern journal (§7.8). Framed for use on *oneself only* — never on a partner (§7.3 rule 2). | Conversation cards: one prompt + one evidence line + one "listen for" tip per card. No scoring, no compatibility output, ever. |

### 3.3 How stereotyping is avoided in navigation and labels

1. **Verbs, not essences.** Navigation labels describe an *activity or topic* ("Listening & Communication", "Cycle & Mood: What's Proven"), never a claim about a gender ("How Women Think", "Why She Acts That Way" are banned label patterns — Proofy checks nav labels as public copy).
2. **No "women are / men are" headings anywhere** — including section headers, card titles, quiz feedback, and share text. The approved heading pattern is: *topic + scope* ("Average differences in physical aggression — small-to-moderate, method-dependent, large overlap").
3. **Symmetrical paths.** Both paths get a Myths module, a Strengths/evidence module, and a "what the research can't tell you" module. Neither path is framed as "the problem" or "the explained".
4. **Imagery:** abstract SVG shapes, timelines, distributions and diagrams only. No stock-photo couples in conflict, no gendered icons for people (use neutral person glyphs or initials in scenarios, with names/relationships varied across cultures).
5. **Scenario naming:** scenario characters rotate names, ages, cultures and relationship types; no scenario assigns the "emotional" role to the woman and the "rational" role to the man by default — and where a scenario uses a common stereotype as its *setup*, the answer explicitly names it as a stereotype.
6. **Search & index terms:** the topic index includes the myth terms users will search ("PMS mood", "female brain", "women's intuition") — each landing on a Myth vs Fact treatment, never on a page that affirms the term.

---

## 4. Evidence labels — text-first system (§5.5.5)

### 4.1 The five labels (full text is the label)

Plan §5.5.5 defines four labels; the dossier's quarantine practice requires a fifth state, UNVERIFIED, which must be *visible as a design state* (it appears on "asked-for but not established" cards, e.g. archetype % and book count) and must never be confusable with a low-evidence pass.

| Label (exact full text, always rendered in words) | Short form* | Icon (redundant) | Colour (redundant) | Border/shape (redundant) | Meaning told to the user (Start Here wording) |
|---|---|---|---|---|---|
| **Strong evidence** | Strong | ● filled circle in a ring | Deep teal | Solid border | "Many good studies, including reviews of reviews (meta-analyses), agree." |
| **Moderate or mixed evidence** | Mixed | ◐ half-filled circle | Amber-ochre (dark enough for AA on white — §7) | Solid border, dashed underline on the word "mixed" | "Real studies exist, but they disagree, or the samples are narrow." |
| **Cultural / observational insight** | Observational | ○ open circle | Slate purple-grey | Dotted border | "Observed or described in culture/clinical writing — not tested like a drug trial. Interesting, not proven." |
| **Teaching model — not a scientific classification** | Model-Only | △ outline triangle | Neutral grey-blue | Double border | "A map we drew to organise learning (e.g. the Levels in §2.2). Useful for learning; psychology does not classify people this way." |
| **UNVERIFIED — no reliable evidence found** | UNVERIFIED | ✕ in an octagon outline | Muted brick red | Heavy dashed border | "We looked and could not verify this. We show this label instead of a number or a claim." |

\* The short form is a layout convenience for tight card headers on small screens; the **full text must still appear on the same card** (in the card's label line or its "Studied in / Source" block). Short-form-only rendering fails UXy final review (§10.2).

### 4.2 Placement and behaviour — how a user instantly sees the level

- **Position:** top-left of every claim card, above the claim text, in the reading path — never in a footer, tooltip, or tap-to-reveal. On module pages, the module header also carries the *weakest* label used in that module ("This module includes: Strong · Mixed · Model-Only") so a skim-reader cannot over-trust the page.
- **Rendering:** real HTML text (never an image of text), `role`/aria handled natively by text; minimum 14px / 0.875rem, semibold, letter-spaced small-caps style via CSS `font-variant` (not typed in all-caps, so screen readers read it normally).
- **Redundancy rule:** colour + icon + shape + words always travel together, and **words alone carry the full meaning** (WCAG 1.4.1 Use of Color). Removing colour (greyscale print, colour-blindness, sunlight on a phone screen) degrades nothing.
- **Consistency:** identical component, identical wording, everywhere — claim cards, % cards, Myth vs Fact verdicts, quiz feedback, Library entries (landmark books carry "mainstream / historical / contested" status notes per §5.1.3 in addition). No synonyms ("Solid proof", "High confidence") are permitted; Proofy owns the wording list.
- **UNVERIFIED design:** the UNVERIFIED card shows *what was asked, what was searched, and what exists instead* — it is a designed, content-rich card (§5.3), never an empty state or an error style. It may never sit next to a number for the unverified claim.
- **Comprehension is gated:** pilot P-3 requires ≥80% of users to correctly explain Strong vs Mixed vs Model-Only after use. Start Here teaches the labels with one worked example each (using only verified examples, §6) before any path begins.

---

## 5. The honest headline — designed as abundance, not absence

### 5.1 The headline itself

Home hero (copy direction, Proofy to finalise):

> **"There are no '7 types of women.' Here's what science actually found instead."**
> Sub-line: "Decades of research — organised by life stage and by dimensions every person has in different degrees. Averages describe groups; they never describe *you*, or *her*."
> Plus, on the home screen itself (Plan §7.1, §10.2): the group-average disclaimer and "For adults 18+".

This is a *finding*, presented with the same confidence and visual richness as any positive result — because the dossier supports it: the popular 7-archetype lists are folk syntheses from Bolen (1984) and Wolff with, in the archetype sites' own words, "no single author", "no validated test", "not a validated personality measure" (dossier §3); every candidate typology fails the §5.3.1 criterion log. The design never apologises for this and never teases type content "coming soon".

### 5.2 What replaces types — two spines, both visual

**Spine 1 — Life Stages (everyone passes through stages; nobody *is* a stage).**
A horizontal SVG life-course timeline (L1→L5, §2.2) is the app's signature visual: a continuous line, not boxes — stages blend, durations vary, and the perimenopause segment is honestly drawn as a range (transition ~4–8 years, dossier §7). Tapping a stage opens its module. Copy rule: stage language is always "during…", never "she becomes…".

**Spine 2 — Dimensions (everyone has all of them, in different degrees).**
For Big Five traits, attachment (anxiety × avoidance axes), and temperament (negative affect, surgency, effortful control — Rothbart, dossier §3):
- The core visual is a **continuum slider / distribution curve** (§6.4), with "where most people fall" shading — never a cut-off line dividing people into kinds.
- Interactive (non-scoring) explorers: a user may drag a marker along a dimension to read "what research describes at different points on this scale" — **the marker is never stored, never named, never turned into a result** ("exploring a scale" ≠ "being assessed"; HS-3, §7.9 — no instrument items are reproduced).
- A recurring design motif — **"Dimensions, not boxes"** — appears as a small visual refrain (curve icon + words) wherever a popular source would have offered a type.

**The 6–7 things the user asked for, honestly re-homed:** Manish's "6–7 categories" instinct is answered with 6–7 *things to explore*, not types of people: the Levels topic index (T1–T7 + T8) and the dossier's suggested dimensional topic set (caregiving, autonomy, relationships, achievement, reflection, exploration, restoration — dossier §3 verdict) may be used as *reflection themes* in Reflect & Practise, labelled **Model-Only** in full text, with no scores, no cut-offs, no prevalence. If D6 records anything other than "default accepted", the §5.3.3 exception route — not this brief — governs, and this section is redesigned.

### 5.3 The "asked-for, not established" pages (emptiness, answered)

Two dedicated, content-rich pages turn the two missing numbers into media-literacy value:

1. **"How many books on women's psychology?"** (Library): explains *why no reliable total exists* — catalogues fragment the field across subject headings ("Women — Psychology", "Feminist psychology", handbooks/history sub-headings), count editions separately, and include/exclude self-help inconsistently (dossier §1) — with an SVG diagram of one work (e.g. a multi-edition textbook) splintering into many catalogue records. It then gives what *can* be verified: the field's institutional age — APA Division 35 established **1973**, *Psychology of Women Quarterly* first published **fall 1976** (A26, Strong) — and the landmark-books timeline. **No count number appears** (HS-12: no count until the §5.1.1 bibliometric protocol is run; if it later is, the page is redesigned around a range-with-method, snapshot date printed).
2. **"What % of women are each type?"**: a UNVERIFIED card (§4) stating plainly that no peer-reviewed % exists for any archetype/type list, why a % would require a validated classification + representative sampling (§5.3.2), and routing the user to the % cards that *do* exist (attachment in named US samples; WHO prevalence) — each with its limits on its face.

### 5.4 Why the app will not feel empty

- **Volume comes from depth per concept, not from types:** 5 life stages × 8 topics × similarities/differences × challenges, each with visuals, myth-strips, scenarios and sources — the §2.2 tree yields a full curriculum without a single type.
- **The strongest verified findings are visually dramatic:** 78% of effect sizes small or close-to-zero (Hyde 2005, A1); overlap curves; a 96%-WEIRD research-base visual (A16) that reframes "what we know" itself. Similarity, honestly drawn, is the spectacle.
- **Every "we don't know" is paired with "here's what we do know"** on the same screen — the design pattern is *limit + neighbour finding*, never limit alone.

---

## 6. Key screens

### 6.1 Home

- **Stack (mobile, top→bottom):** app name (working title — D2 pending; must not be reductive/objectifying) → hero headline (§5.1) → disclaimer + 18+ line (visible without scroll on a 360px viewport — Testy/UXy check, §10.2) → three path cards (§3.1, equal visual weight, words not colours distinguish them) → "Explore freely" (Life Stage timeline visual + Topic index) → "Start Here: read the evidence labels in 60 seconds" strip → featured honest-finding visual (Hyde overlap, §6.4) → Help & Safety + Report-an-error footer links.
- No carousel, no auto-playing media, no % in the hero. The first screen must work fully offline-cached and load fast on a mid-range Android phone.

### 6.2 Module page

Per the §2.3 template. Additional specs: sticky mini-header on scroll showing module title + the module's weakest evidence label; in-page contents list for modules with >4 concept blocks; every concept block fits the pattern *heading → text → visual → claim card → "What this does NOT mean"* so the rhythm itself teaches scepticism. Long pages end with sources + next-module link; no infinite scroll, no related-content engagement traps.

### 6.3 Myth vs Fact (S3 + strips inside modules)

- **Layout per item:** Myth card (the popular claim, quoted as a claim — visually quarantined: grey, dashed border, labelled in full text **"Popular claim — not established"**) → verdict label (the §4 label that applies to the *evidence*, e.g. Mixed, or UNVERIFIED for the myth's own basis) → Fact card (what studies show, with "Studied in:" line) → visual (usually an overlap curve or a study-count visual) → "Why this myth spreads" one-liner (Barnum effect, anecdote, cycle-horoscope framing — dossier §8).
- **Worked examples (verified only):** (i) "A woman's mood reliably worsens before her period" → Romans et al. (2012): of 47 prospective daily-rating studies, 38.3% (18/47) found no mood–cycle-phase association and only 14.9% (7/47) found negative mood solely premenstrually (A14, Strong) — paired with "PMDD is real and affects a minority" (§6.5 card) so correction never reads as dismissal. (ii) "Women are worse at maths" → maths parity / small, skill-varying differences (Hyde 2016, dossier §2). (iii) "There are 7 types of women" → §5.3 page, UNVERIFIED.
- **Interaction:** "Myth or Fact?" learning-check format is permitted (content questions, HS-3-safe): user guesses, then the full treatment above is revealed. No streaks, no scores shared, no result labels about the user.

### 6.4 Overlap / effect-size visual (the app's core component)

**Component: "Two curves, one truth."** Inline SVG showing two overlapping normal-distribution curves (labelled by group in words, e.g. "Women — average" / "Men — average", with non-gendered series colours + different line patterns for colour-vision safety), the overlap region shaded and **the overlap % printed as HTML text beside it**, plus the effect size in plain language.

- **Scale literacy built in:** a fixed d-ruler under every instance (0 = identical averages · ~0.2 small · ~0.5 moderate · ~0.8+ large) with a marker for this finding, so users calibrate across modules.
- **Verified worked examples for design/build:** d = 0.35 ≈ **86% overlap** (dossier §5, F-7-corrected convention OVL = 2Φ(−|d|/2)); Hyde (2005) distribution — 30% of effect sizes close-to-zero (d ≤ 0.10), 48% small (0.11–0.35), **78% small or close-to-zero** across 46 meta-analyses / 124 classifiable effect sizes (A1, Strong) — rendered as a 100-block waffle, not a pie of people; mental rotation d = 0.56 overall (Voyer et al. 1995, A10, Strong) shown *with* its overlap, never as two bars; people–things interest d = 0.93 (Su et al. 2009, A8, Strong, N = 503,188) as the honest "larger exception" example, captioned as *interests, not ability or personality*.
- **Scope captions are part of the component:** e.g. the throwing findings (d ≈ 2.18 velocity) are **children/adolescents aged 3–20** (A9) — if used at all, the age scope is in the visual's title line; the component refuses (by template) a title without population scope.
- **Banned renderings:** bar charts of means alone; "Mars/Venus" iconography; translating d into "% more" language; any visual implying non-overlap for d < 1. Every instance carries its §4 label + "Studied in:" line, and a screen-reader data table (§7).

### 6.5 % cards (HS-2 / §5.3.2 / Appendix C.3 — non-negotiable layout)

Every % in the app — including in visuals, quiz feedback and Together cards — uses this single component. **All seven elements on the card face, in text, none behind a tap:**

```
┌──────────────────────────────────────────────┐
│ [Evidence label — full text]                  │
│ 59% secure attachment                         │
│ What: adults reporting a secure style         │
│ Studied in: adults (women and men),           │
│   United States, data 1990–92                 │
│ Sample: N = 8,080, nationally representative  │
│ Source: Mickelson, Kessler & Shaver (1997)    │
│ ⚠ Not a figure for women worldwide —          │
│   no such study exists.                       │
└──────────────────────────────────────────────┘
```

(⚠ is decorative reinforcement only; the warning is the sentence.)

**Approved worked examples (Facty-verified, with their exact scopes):**

| Figure | Card scope (must print on the card) | Label |
|---|---|---|
| Attachment 59% secure / 25% avoidant / 11% anxious (≈4.5% unclassified; does not sum to 100 — the card must say so) | US adults, both sexes, ages 15–54, data 1990–92, N = 8,080, nationally representative (A3) | Strong |
| Attachment 63.5% / 22.2% / 5.5% / 8.8% unclassified | US adults 18+, data 2001–03, N = 5,645 (A4) — shown *beside* the 1997 card to teach that measure + era change the % | Strong |
| Depression 6.9% of adult women vs 4.6% of men (~1.5×) | Global modelled estimates, WHO fact sheet **2025 version, GBD 2021 data** — version + data year on the card; re-check at build (a newer GBD 2023 version exists — dossier F-8 flag) (A17) | Strong |
| PMDD 1.6% community-based confirmed (3.2% pooled confirmed, 95% CI 1.7–5.9; 7.7% provisional) | Meta-analysis, 44 studies, N = 50,659, 6 continents, high heterogeneity (I² = 99%) — headline is 1.6%, methods range shown (A15) ★ high-risk module rules apply | Mixed |
| Violence 31.6% of women worldwide (840 million), lifetime | Women 15+, WHO **2023 estimates**, UN interagency modelled estimates — "worldwide" legitimate *only* with this attribution (A23) ★ trigger module: resources on same screen | Strong |
| Perinatal: almost 1 in 5 women experience a mental-health condition in pregnancy / year after birth | WHO statement, 19-09-2022 — ships as a WHO-attributed statement with date, **not** as a measured % with an implied N (A20) ★ high-risk | Strong (WHO statement) |
| Research base: 96% of participants from Western industrialised countries (~12% of world population); 68% from the US alone | Top journals, six psychology subfields, 2003–2007 (Arnett 2008 via Henrich et al. 2010, A16) — the app's standing "why limits matter" visual | Strong |

**Design rules:** (1) Two % cards for the same construct with different scopes sit side-by-side with a "Why do these differ?" line — disagreement is taught, not hidden. (2) A % card never appears in a hero, push-style banner, or share image without its full scope block — the component has no compact variant. (3) Where the honest answer is absence, the card is the §4 UNVERIFIED card printing, per claim, **"no reliable global % exists"** / "no reliable % exists for [population]" (§5.3.2) — e.g. women-specific global attachment %; any archetype %; Big Five "% by type" (does not exist by design — dimensional, dossier §4).

### 6.6 Other named components

- **Scenario card (Track A / Together):** situation (rotating names/contexts, §3.3) → 2–3 plausible readings presented as *possibilities with labels*, never one confident answer → mandatory final line in its own box: **"You cannot know what she is thinking — ask, don't infer."** → abuse-distinction line where conflict is involved: communication skills are for ordinary conflict; they are not the remedy for coercion or abuse, and never a victim's responsibility (§7.3), with resources on-screen.
- **Life-stage timeline** (§5.2): continuous SVG line, stage ranges drawn to honest scale where verified (perimenopause ~4–8 years), tap targets ≥44px, full text equivalent list beneath for screen readers.
- **Conversation card (Together):** prompt / evidence line with label / "listen for" tip; swipe or Next; no completion score.
- **Journal / tracker (For Her, Reflect & Practise):** calendar + free-text/own-entries chart of the *user's own data only*, zero interpretation text, zero colour-coding of days as good/bad; pre-first-use panel states in plain words: "Stored only on this device. No account. No analytics on this screen. Delete everything in 3 taps." (§7.8) Delete = Settings-free, in-feature: Journal → ⋯ → Delete all my entries → Confirm (3 taps), plus Export. Works fully offline (Testy airplane-mode check, §10.1). No share-to-partner, no partner view — the component has no share affordance at all.
- **Glossary entry:** term, one-line plain definition, one "often misused to mean…" line where relevant (e.g. "attachment style", "hormonal").

---

## 7. Accessibility — WCAG 2.2 AA, mobile-first

**Target: WCAG 2.2 AA for the built app (Plan §10.2), checked by UXy at design and again on the finished build.** Mobile-first: the primary user is on a phone (Manish's own use pattern; Plan §10.1 matrix starts at 360px).

| Area | Design requirement |
|---|---|
| **Text-first labels** | §4 system: meaning in words; colour/icon/shape redundant only (WCAG 1.4.1). Labels are real text, ≥14px, never image-text (1.4.5). |
| **Contrast** | Body text ≥4.5:1, large text & UI components ≥3:1 (1.4.3 / 1.4.11). The amber "Mixed" label and brick "UNVERIFIED" are specified at AA-passing dark tones on white and re-checked on the muted card backgrounds — label colours that fail on the actual card background fail design review. Dark-mode palette (if offered) re-checked independently. |
| **Touch & focus** | Targets ≥44×44px design standard (exceeds WCAG 2.2 AA 2.5.8 minimum of 24×24 CSS px); visible focus indicator ≥3:1 on every interactive element (2.4.7 / 2.4.13); logical focus order matching visual order; no keyboard traps in sliders/cards; all interactive visuals (timeline, dimension explorers, Myth/Fact reveal) fully operable by keyboard and switch/voice control, with the same information outcome. |
| **Screen readers** | Semantic landmarks + heading hierarchy per page (one `<h1>` = module title); every SVG visual has `role="img"` + short `aria-label` **and** a adjacent text summary + data table for numeric visuals (overlap curves, % waffles); live-region announcement for Myth/Fact reveal and quiz feedback; label components read as their full text. |
| **Motion & interaction** | `prefers-reduced-motion` disables curve animations/transitions (visuals render in final state); no auto-advancing content; drag interactions (dimension explorer) have button/slider alternatives with arrow-key support (2.5.7 dragging alternative: native `<input type="range">` pattern, unlabelled-result wording per §5.2). |
| **Reading & cognition** | Plain language, sentences short, one concept per block; consistent component placement (labels always top-left) to build a learnable pattern; progress shown as words ("Module 3 of 6") not only dots; errors in quizzes explained in words with the evidence label, never colour alone. |
| **Responsive** | Layouts designed at 360px first, verified at 390 / 768 / 1280 (Plan §10.1 matrix). % cards and overlap visuals must not require horizontal scrolling at 360px; tables degrade to stacked definition lists on small screens. Text resizes to 200% without loss (1.4.4); reflow at 320px width (1.4.10). |
| **Media** | No audio/video dependence for core content in v1 design; if any is added later, captions + transcripts are a build blocker, not an enhancement. |

---

## 8. Guardrail-to-design traceability (Plan §7 → where it lives in this design)

| Guardrail | Design implementation |
|---|---|
| HS-1 / HS-2 / HS-3 (types, %, quiz ban) | No types in IA (§2.2); single % component with no compact variant (§6.5); quizzes are learning-check only — the design contains no result/personality output screen for Testy to find (§5.3.5). |
| HS-4 / §7.4 (prohibited medical content) | Tracker/journal component has no interpretation layer by design (§6.6); no symptom-input → condition-output screen exists in the IA. |
| HS-5 / §7.5.1 (high-risk modules) | ★ modules flagged in §2.2/§2.3; absent from launch navigation if clinician sign-off is missing — not greyed out. |
| HS-6 / §7.5.2 (resources, D9) | Help block is in the module template (§2.3 step 7) for trigger modules; resource *content* cannot be finalised until D9 — the template reserves the block and the pilot tests findability (P-5) with placeholder-free, verified-at-launch resources only. |
| HS-7 / §7.8 (privacy) | Local-only journal design, in-feature ≤3-tap delete + export, pre-use plain-language panel, no share affordance (§6.6). |
| HS-14 / §3.3 (18+) | 18+ line on Home above the fold + Start Here; puberty content framed for adults (L1). |
| §7.2 / §9 (sensitivity + pilot) | Design is pilot-ready: label comprehension (P-3), stereotype pre/post (P-1), scenario guardrail (P-6) and resource findability (P-5) each map to a named screen/component above. |
| §7.9 (IP) | No instrument items, scoring, or branded-framework exercises are designed in; dimension explorers are descriptive, not psychometric (§5.2). |

---

## 9. Risks flagged for the build stage

| # | Risk | Severity | Mitigation / owner |
|---|---|---|---|
| R-1 | **D1 flips or splits.** If Manish chooses a single audience, §3 paths, Home cards and pilot recruitment (§9.1) all change. Building paths before D1 wastes the build. | High | D1 blocks Step 5 completion / Step 7 per Plan §11. This brief is marked provisional on D1 on its face. |
| R-2 | **Quarantined numbers leaking in via placeholder/lorem copy.** Design mock numbers have a habit of surviving into builds (the dossier's quarantined items — book total, archetype %, Gottman "94%", tender-mindedness *d*, Carothers & Reis — are exactly the catchy ones). | High | This brief uses only Appendix-A verified values as examples. Build rule: any number not traceable to a §5.5.1 record is a Step 8 FAIL (HS-8); designers/builders use "XX%" placeholders that render visibly broken, never plausible fake figures. |
| R-3 | **Label fatigue / label blindness.** If every sentence is labelled, users stop reading labels and P-3 comprehension fails in the opposite direction. | Medium | Label at claim-card level, not sentence level (§4.2); module header shows the weakest label once. Pilot P-3 is the arbiter — if it fails, first fix is *fewer, bigger* claim cards, not more labels. |
| R-4 | **Overlap visuals misread as "no differences at all".** Curves can overshoot into a false "identical" message, which the evidence (real prevalence gaps, larger exceptions) contradicts. | Medium | Every overlap visual pairs with its d-ruler + "What this does NOT mean" box (§2.3); prevalence modules (T8) sit one tap from S1 in navigation. Sensitivity panel + pilot P-1 check both directions of misreading. |
| R-5 | **For Him path misuse.** Scenario/communication content repurposed for monitoring or manipulation (§7.3) — a design risk, not only a copy risk: e.g. a tracker that *can* be pointed at a partner. | High | Journal has no share/partner affordance at component level (§6.6); trauma-informed misuse review of all scenario content before build; abuse-distinction line is a template element, not optional copy. |
| R-6 | **High-risk modules blocked late.** Clinician sign-off (HS-5) or D9 resources (HS-6) missing at build end would strand L3/L4/T8/C3 — a large share of the life-stage spine. | High | Build order: non-high-risk modules first; ★ modules built behind the sign-off gate; Home/Life-Stage navigation must work gracefully with a stage module absent (no dead timeline segment — the segment links to Start Here + general content instead). |
| R-7 | **WHO/version drift in % cards.** The WHO depression figures already have a newer version (GBD 2023) than the verified card (2025 sheet, GBD 2021) — cards can go stale between design and launch. | Medium | Every % card carries version + data year on its face (§6.5); Facty re-checks 100% of built-app numbers at Step 8 (HS-8) and at each §12.3 maintenance review. |
| R-8 | **Performance on low-end phones.** "A visual for every concept" can bloat pages if visuals are raster images or heavy JS. | Medium | Inline SVG/CSS only, no image files for diagrams, no framework-heavy interactivity in v1; per-page weight budget to be set at build (suggested ≤300KB) and tested on a mid-range Android device in the §10.1 matrix. |
| R-9 | **Dimension explorers drifting into a disguised test.** A draggable slider invites "so which am I?" framing in copy, marketing, or user expectation — recreating the banned quiz (HS-3) by interaction design. | High | Explorer copy is descriptive of the *scale*, stores nothing, outputs no position label (§5.2); Testy's feature-absence check (§10.1) must explicitly include interactive components, not only pages named "quiz". |
| R-10 | **Cultural narrowness of examples.** Scenarios, names and "Studied in" lines skew Western (96% WEIRD base, A16); a US/India launch audience (D9 pending) may not see itself, and sensitivity panel (§7.2 composition) may flag late. | Medium | Scenario/name rotation specified at design (§3.3); sensitivity panel reviews *at Step 6 drafting*, not after build; D9 decision needed before resource + example localisation can be finalised. |
| R-11 | **D2/D8 undecided at build.** Name/branding (D2) and platform/PWA (D8) block Step 7; designing share cards, install prompts or brand visuals now would be throwaway work. | Low | This brief designs no share cards and no PWA-specific surfaces; working title only. |

---

## 10. What UXy needs next (no-parking)

1. **D1 recorded** → this brief's provisional mark is lifted (or §3 re-issued).
2. **External reviewer touchpoint (ii)** at the Step 5/6 boundary (§7.6.2) reviews this architecture for structural stereotype/medical-boundary problems — scheduled, not optional.
3. On Checky PASS of the design gate: content drafting (Step 6) proceeds module-by-module against the §2.3 template; UXy re-reviews the *finished build* against Plan §10.2 — a design PASS here is not a build PASS.

*— UXy, design stage. No build started.*
