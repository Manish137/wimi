# STEP 8 — UXY FINAL UX REVIEW: Women's Psychology App

**Reviewer:** UXy, UX Designer (Manish's harness, Step 8)
**Date:** 2026-12-19
**Build reviewed:** artifact slug `women-s-psychology-with-evidence`; source read in full at `apk/assets/index.html` (1,644 lines, 145,276 bytes)
**Brief applied:** `UXY-DESIGN-BRIEF.md` — §2.1–2.3, §3, §4, §5, §6.1–6.6, §7, §10.2
**Method note:** `artifact.inspect` is not available to this subagent session (only artifact restore/share/unshare are loaded), so the rendered view could not be inspected directly. All findings below are verified against the exported `index.html`, which is the artifact's own source — structure, copy, CSS values and JS behaviour quoted from it. Anything that can only be settled by a rendered-pixel check (exact above-the-fold cut at 360px, measured contrast ratios) is flagged as such and not asserted as fact.

## VERDICT: FAIL

The build gets the hard ethical spine right — no types in navigation, no pink/blue coding, no stock imagery, full-text evidence labels on every formal % card, journal with no interpretation/scoring/share, scenarios that all end "ask, don't infer." But it fails the brief's own §10.2 pass criteria on the module template, on naked percentages outside % cards, on the overlap component, on myth-strip format, and on two accessibility specifics. Under the brief, short-form/naked-number and template failures are explicit FAIL conditions. This is a fix-and-re-review, not a redesign: most defects are mechanical.

---

## What PASSES (verified, for the record)

- **Home hero (§5.1, §6.1):** headline is the brief's honest headline ("There are no '7 types of women.' Here's what science actually found instead."), sub-line carries "Averages describe groups. They never describe you, or her.", 18+ pill ("For adults 18+") sits inside the hero, **no % in the hero, no carousel, no autoplay** anywhere in the file.
- **Evidence labels (§4.1):** all 52 rendered `.label` elements use the exact full texts — Strong evidence (33), Moderate or mixed evidence (7), Cultural / observational insight (4), Teaching model — not a scientific classification (4), UNVERIFIED — no reliable evidence found (4). No short-form-only label was found on any claim or % card, and labels sit above the claim/figure text inside cards.
- **Formal % cards (§6.5):** all 28 `.pcard` instances (15 in modules + 13 in Sources & Methods) carry all seven elements on the face — full label, figure, "What it measures", "Studied in:", "Sample N:", "Primary source:", "Limit:" line. The two attachment cards (59% Mickelson 1997; 63.5% Meng 2015) sit side-by-side teaching scope difference, as specified.
- **No types / no gender coding (§2.2, §3.3, P-D):** navigation is Life Stages × Topics; "types" appears only in negations and in the UNVERIFIED Library page. No pink/blue anywhere (palette is teal/violet/amber/slate); zero `<img>` tags — all visuals are abstract inline SVG/CSS. No "women are / men are" headings (the phrases occur only inside myth quotes and negations), and no dating-coach / "decode her" / "handling" language (the single "decode" is "not to decode it" in Scenario C).
- **Journal (§6.6, §7.8 core):** entries are shown back verbatim with **no interpretation, scoring or colour-coding** (stated on the panel and true in the JS — entries render as time + text only); **no share affordance** exists on the journal; the privacy panel is present in plain words.
- **Scenarios (§6.6):** all scenarios in Reflect (A/B/C) and in T6 (quiet evening, short reply) present multiple plausible readings and end with the mandatory line in its own `.askline` box: "You cannot know what she is thinking — ask, don't infer." T6 carries the full abuse-distinction box ("Skills are for ordinary conflict — not for coercion or abuse… never a victim's responsibility") with hotline resources on the same screen.
- **Motion (§7):** `@media (prefers-reduced-motion: reduce)` is implemented in CSS (`transition:none!important; animation:none!important`, smooth scroll off).
- **Touch targets (§7, main controls):** global CSS gives buttons/selects/summary/inputs/textareas `min-height:44px`; top-bar buttons `min-width:44px`; footer links `min-height:44px`.

---

## DEFECTS (each tied to the brief section it violates)

1. **No "In one line" summary in any module — §2.3 step 2.** The string "In one line" occurs **0 times** in the build. Every module page (L1–L5, T1–T8, S1–S3, C1–C4) opens straight into body copy or a % card. The template's labelled one-sentence summary is entirely absent.

2. **Module headers do not show the weakest evidence label used — §4.2, §2.3 step 1.** The string "This module includes" occurs **0 times**. No module header carries any weakest-label note, and no module shows a reading time either (§2.3 step 1). A skim-reader can over-trust a page whose weakest claim is Mixed or Model-Only — exactly what §4.2 designed against.

3. **Naked percentages outside % cards — §6.5 ("every % in the app… uses this single component… no compact variant"), §5 rule 5 / HS-2.** The % component is bypassed in at least these places:
   - S2 data table: overlap figures ≈78%, ≈64%, ≈92%, ≈77%, ≈79% printed as bare table cells, not cards.
   - S2 prose and "What this does NOT mean" box: "78–92% overlap", "d = 0.35 ≈ 86% overlap" in running text.
   - S1 waffle data table and figcaption: 30% / 48% / 78% as bare table cells (the full card exists below, but the table repeats the figures outside it).
   - S3 Myth 1 reveal: "38.3%… 14.9%… 1.6%" in prose (deferred to "Full card: Body & Hormones" — a pointer is not the card on its face).
   - T7 prose: "96% of participants… 68% from the US alone" in running text.
   §6.5 explicitly includes visuals and tables in scope; a data-table equivalent is required by §7 for accessibility, but it does not exempt the figures from the card rule — the table must be the card's table equivalent, labelled as such, not a second naked rendering.

4. **Together conversation cards carry evidence lines with no evidence label — §4.2, §6.6, §3.2.** All four Together cards (repair attempt, bids, load list, soft start-up) print an "Evidence line:" with **no `.label` element at all**. §6.5/§4 require the label system on Together cards explicitly; an unlabelled evidence claim is the exact failure mode the label system exists to prevent. The same applies to the unlabelled Gottman pattern claims that precede the labelled card in T6.

5. **Overlap visual does not meet the §6.4 component spec.**
   - (a) **No population scope in the title line:** the component's title is "Two overlapping distribution curves" / heading "Where Averages Differ — Two Curves, One Truth" — §6.4 states the component "refuses (by template) a title without population scope."
   - (b) **Curves are not labelled by group:** the series are generic "Group A / Group B" driven by a teaching slider (d = 0.35 default), not a named finding labelled "Women — average / Men — average" with its scope, as §6.4 specifies.
   - (c) **No pattern differentiation:** both curves are solid colour fills (teal `opacity:.45`, amber `opacity:.5`); there is no `<pattern>`, hatch or line-style difference, despite the SVG text claiming "Group A (hatched in print: teal)". §6.4 requires labelled, **patterned** series for colour-vision safety — as built, colour is the only differentiator besides the caption text, which also breaches §7 / WCAG 1.4.1 redundancy intent for the visual itself.
   - (d) **No d-ruler component:** the d scale exists only as a sentence in the intro paragraph; there is no fixed ruler under the visual with a marker for the finding (§6.4 "a fixed d-ruler under every instance").
   - What does pass here: overlap % is real HTML text (`#ovVal`), and a data-table equivalent exists (see Defect 3 for its naked-% problem).

6. **Myth vs Fact strips do not follow the §6.3 layout.** In S3: (a) the myth cards are **not labelled "Popular claim — not established"** in full text — that label string appears nowhere; (b) **no visual** accompanies any myth item (§6.3 layout requires a visual, usually an overlap curve or study-count visual; §2.1 "a concept with no visual is a design FAIL"); (c) **no "Why this myth spreads" line** on any item. Additionally, no in-module myth strips exist anywhere else — every module view except S3 contains zero myth content, although §2.3 step 5 requires a strip "where the topic has a known popular myth" (e.g. T1 cycle/mood, T2 maths — both are treated only inside S3).

7. **No per-module sources footer — §2.3 step 8.** No module page has a sources footer with primary citations in full text, a "last evidence check" date field, and a Report-an-error link. The string "last evidence check" occurs **0 times**. Citations exist only inside % cards and in the single global Sources & Methods page; L1, L2, L4, L5, T2, T3, T4, C1, C2, C4 and others end with only the pager. The template step is unmet for effectively all 20+ modules.

8. **Concept-block template not met — §2.3 step 3, §2.1.** The template requires 3–6 concept blocks per module, each with an inline SVG/CSS visual. As built: most modules contain a single concept's worth of copy (~1,200 characters for L1/L2/L5/C2), and **L3, T1, T6, T8, C3 have zero `<figure>`/SVG visuals at all**; T4 substitutes three `.continuum` divs for one concept only. A concept with no visual is a design FAIL under §2.1's own words.

9. **Evidence-label text is below the 14px minimum — §4.2, §7 (Text-first labels).** `.label{font-size:.86rem}` = 13.76px at the default 16px root — under the specified "minimum 14px / 0.875rem". The single most important component in the app is the one that fails its own size floor.

10. **Journal delete has no confirmation step and no Export — §6.6, §7.8 / HS-7.** The brief specifies Delete = Journal → ⋯ → "Delete all my entries" → **Confirm** (3 taps), **plus Export**. As built, "Delete all my entries" is a single button on the journal card whose handler (`journalDelete`) empties the array immediately — one tap, no confirm, irreversible, and there is no Export control anywhere. The pre-use panel also drops two specified sentences: it does not say "No analytics on this screen" and does not state the delete promise ("Delete everything in 3 taps") — §6.6 panel wording is specified, not free copy.

11. **Reflect scenarios lack the abuse-distinction line — §6.6, §7.3.** The three scenario cards in Reflect & Practise (cancelled plan, tears in a meeting, "I'm fine") end with the "ask, don't infer" line (pass) but none carries the abuse-distinction line, and no resources appear on that screen. The line is present only inside T6. §6.6 makes the distinction line a template element of the scenario component, "not optional copy" (§9 R-5).

12. **Home stack order deviates from §6.1 and pushes the path cards down.** §6.1 specifies: hero → disclaimer + 18+ → **three path cards** → explore → Start Here strip. As built, a large Start Here tile (heading + two lines of body copy, teal 2px border) is inserted **between the hero and the path cards**, ahead of the "Choose your path" heading. On a 360px phone the three path cards — the home screen's primary action — are pushed materially further down, plausibly below the fold (exact fold position needs the rendered check noted in the method note; the order deviation itself is a code-verified fact).

13. **Focus is not moved on view change — §7 (Touch & focus: "logical focus order matching visual order").** The SPA's `show()` function swaps `.active`, updates the top-bar title and scrolls to top, but never moves keyboard/screen-reader focus into the new view. Focus remains on the control that was activated, which is then inside a `display:none` view and is dropped to `<body>` — a screen-reader user hears no new heading and starts from nowhere on every navigation. One-line fix (`view.querySelector('h1').focus()` with `tabindex="-1"`, or focus the main landmark), but as built it fails the focus requirement.

14. **Data tables are not given a small-screen degradation — §7 (Responsive).** §7 requires tables to "degrade to stacked definition lists on small screens" and forbids horizontal scrolling at 360px. The CSS contains no responsive table rule at all (`table.data` is plain `width:100%` with bordered cells); the 4-column S2 table (Finding / d / Approx. overlap / Source) at 360px will either crush or overflow — there is no code that prevents it. Flagged as a code-level non-conformance; the rendered overflow itself should be confirmed by Testy at 360px.

---

## Minor notes (not FAIL conditions on their own)

- Quiz feedback text carries no evidence label (§4.2 lists quiz feedback as a labelled surface). The feedback strings themselves are clean — no % figures, no result labels about the user — and the running line correctly states the check "says nothing about you."
- The S2 slider is a descriptive teaching explorer with no stored/named result, so it does **not** breach the HS-3 disguised-test ban (§5.2) — recorded as checked and passed.
- Contrast intent (§7) could not be fully verified from code alone: label colours are specified as dark AA-intended tones in light mode (`--moderate:#8a5a00`, `--unverified:#b23a2e` on white), but no measured ratios were taken in this review; Testy should confirm 4.5:1 for the `.label` text on the actual card backgrounds in both colour schemes before re-review closes.

## Required for re-review

Fix Defects 1–11 and 13 (template, naked %, labels on Together/T6 claims, overlap component, myth format, sources footers, per-concept visuals, label size, journal confirm + export, scenario abuse line, focus management), correct the §6.1 home order (12), and add the §7 table degradation (14). Then UXy re-reviews the finished build — a fix list reported as done is not a PASS; the rebuilt file will be re-read against this list.

*— UXy, final review of the finished build. Verdict: FAIL.*
