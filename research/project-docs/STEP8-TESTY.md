# STEP 8 — TESTY FUNCTIONAL TEST REPORT — Women's Psychology App

**Tester:** Testy (functional tester, Manish's harness)
**Date:** 2026-12-19 (PT)
**Build tested:** "Women's Psychology — With Evidence" (slug `women-s-psychology-with-evidence`)
**Files tested:**
- Exported file: `~/workspace/womens-psychology-app/apk/assets/index.html` (146,924 bytes, md5 `57a1041bc741fd7254e954efe09df61a`)
- APK: `~/workspace/womens-psychology-app/apk/womens-psychology.apk`

**Method:** The exported HTML was loaded and *driven* in a real DOM (jsdom, scripts executed): every navigation button was clicked, the slider was moved programmatically, quiz options were clicked (right and wrong), journal entries were added and deleted, and per-screen text was read from the live DOM. APK checks were run with the bundled Android tooling. Two limits are stated explicitly in §8 — I did not skip anything silently.

---

## VERDICT: FAIL

Two promised interactive components from the design brief (UXy §217 dimension explorers; UXy §301 conversation cards with swipe/Next) are **not present in the build at all**. Everything else tested — navigation, the interactions that do exist, all feature-absence rules, offline self-containment, help resources, and the APK — **passes**. The defects are additive (build the two missing components to spec), not corrective: nothing that exists behaves wrongly, and no banned feature exists anywhere.

---

## Defect list

### Defect 1 — Dimension explorers are missing entirely
- **What I did:** Searched the whole app DOM for interactive dimension explorers and drove every input in the app. The app contains exactly **one** `<input type="range">` in total — the S2 overlap slider (`#dSlider`). T4 ("Dimensions, not boxes") and the other dimension content present dimensions only as static text/SVG.
- **What I saw:** No draggable marker on any dimension scale, anywhere. No explorer buttons. Nothing to drag.
- **What should happen:** Per UXy design brief §217 / §315 / §317 (and Checky build-gate §5 item 3, which explicitly anticipated "interactive dimension explorers" existing to be checked): a user may drag a marker along a dimension to read what research describes at different points on the scale — marker never stored, never named, never turned into a result, with a button/slider (native range) alternative. D3 scope was recorded as "UXy design-brief sitemap scope," so this component is in scope for this build.

### Defect 2 — Conversation cards do not advance (no Next / swipe)
- **What I did:** Opened the Together path page (`v-path-together`) in the DOM and inventoried its controls.
- **What I saw:** 4 conversation cards rendered as a static vertical stack; **zero** Next/advance/swipe controls on the page. The cards' content is correct (prompt + evidence line + "listen for" tip, no scoring, no compatibility output), but there is no card-advance interaction.
- **What should happen:** Per UXy design brief §301: conversation card pattern is "swipe or Next; no completion score." One card at a time with a Next control (and no score) is the designed interaction.

---

## Test results by area

### 1. Navigation — PASS
- 38 views exist: home, start, path-him, path-her, path-together, life, l1–l5, topics, t1–t8, simdiff, s1–s3, challenges, c1–c4, reflect, library, books, bookcount, typespct, glossary, sources, help, report.
- I clicked a `data-go` button for **all 37 distinct targets**; every one activated its correct view. **Zero failures, zero dead ends.** Every view is reachable from a button (no orphan views), and every `data-go` target resolves to a real view.
- Back button: clicked on L3 → browser history moved back to the previous view (hash navigation + `history.back()` works). Home button returns to `v-home` from anywhere.
- The only anchors in the app are 3 footer links (`href="#"` with `data-go` handlers for Help & Safety / Report an error) — both resolve correctly when clicked.
- Library pages verified present with correct content, including **"How many books?"** (`v-bookcount`: "UNVERIFIED — no reliable evidence found… No total count is shown anywhere in this app") and the **UNVERIFIED types-% page** (`v-typespct`: "What % of women are each type? UNVERIFIED… XX% — no figure exists, and this app will not invent one").
- S1 waffle chart renders 100 cells via script. Glossary renders (21 terms/cards). Sources & Methods view renders in full.

### 2. Interactions — PASS for everything that exists (see Defects 1–2 for the two missing components)
- **Myth-vs-fact (S3):** 3 reveal buttons present; clicked all 3 — each revealed its evidence body and hid the button. Guess-first-then-reveal flow works.
- **Overlap slider (S2):** initial state d = 0.35 → readout **86%** ✓ (matches the required ≈86%). Moved it: d = 0 → 100%, d = 0.35 → 86%, d = 0.8 → 69%, d = 1.2 → 55%; both `dVal` and `ovVal` update on every `input` event and the SVG curves redraw. Returned to 0.35 → 86% again.
- **Learning-check quiz (Reflect):** 7 questions render. Answered Q1 **right** → "✓" feedback text shown, score line updated ("Answered 1 of 7 · 1 correct so far. This is a learning check on content — it says nothing about you."). Answered Q2 **wrong** → option marked `wrong`, correct option highlighted, "✗" feedback shown, score stayed at 1 correct. Options disable after answering. **No personality/type result is produced at any point.**
- **Journal (Reflect):** typed a probe entry → clicked Add → the entry displayed back **verbatim** (exact string match), with only a timestamp added — no interpretation, no summary, no label. Delete-all → list cleared to "No entries yet." Journal uses in-page memory only (entries array in script; no storage writes in code).
- **Conversation cards:** content present and correct, but no advance control — **Defect 2**.
- **Dimension explorers:** absent — **Defect 1**.

### 3. Feature-absence checks — PASS (all banned features confirmed absent)
- No "which type are you," no personality quiz, no type-result screen anywhere. The only "personality quiz" string in the app is the Reflect page's disclaimer: *"There is no personality quiz and no result label about you."*
- No symptom checker / diagnosis flow: the app contains **no forms and no selects at all**; the only inputs are the overlap slider and two textareas (journal, error-report). Every "diagnos*" occurrence is a disclaimer ("This app does not diagnose, screen, or treat…", "Diagnosis requires prospective tracking… by a professional") or evidence text distinguishing symptoms from diagnosis.
- No share-to-partner affordance in the journal: journal section contains **zero** share elements. (The only copy button in the app is on the separate Report-an-error page, for sending an error report to whoever gave the user the app — not a journal share.)
- No type assignment inside any interactive component: quiz feedback, slider readouts, and journal output were all exercised and none emits a type, category, position label, or score-about-the-user.

### 4. Offline / self-contained — PASS
- `grep` of the exported HTML for `http://`, `https://`, external `src=`/`href=`, `@import`, `url(http`: **zero matches** (the string "http" does not occur even once in the file). No `<img>` tags; all visuals are inline SVG/CSS. The file runs from `file://` with scripts executing and no network calls (verified in the DOM run above, which used a `file://` URL).

### 5. Phone rendering (360px) — PASS by CSS inspection (see limit in §8)
- `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">` present.
- Layout wrapper is `max-width:760px` with side padding; all SVGs use a 360-wide viewBox and scale fluidly. The only 640px/680px values in the CSS are `min-width` media-query breakpoints (multi-column grids only switch on at ≥640px/≥680px) — nothing forces a fixed width above 360px, so no horizontal scroll at 360px.
- Tap targets: global CSS enforces `min-height:44px` on buttons/inputs/textareas; `.btn` is `min-height:44px`; tiles and quiz options are full-width blocks with 12–16px padding.
- Hero (Home) is a compact h1 + one-line sub + "For adults 18+" badge, followed immediately by the Start Here tile — sized to fit a first phone screen.

### 6. APK verification — PASS
- `apksigner verify --verbose` (build-tools 34.0.0, bundled JDK): **"Verifies"** — v2 scheme **true**, v3 scheme **true**, 1 signer.
- `unzip -l` contents include all required items: `assets/index.html`, `dex/classes.dex`, `AndroidManifest.xml`, and launcher icons in all five densities (`res/mipmap-mdpi/hdpi/xhdpi/xxhdpi/xxxhdpi-v4/ic_launcher.png`), plus `resources.arsc` and META-INF signature files. 12 files total.
- Packaged `assets/index.html` extracted from the APK and compared: md5 `57a1041bc741fd7254e954efe09df61a` — **byte-identical** to the exported HTML (same md5, same 146,924 bytes).

### 7. Help resources on the same screen — PASS
Read from the live DOM text of each screen:
- **L3 (perinatal/motherhood stage):** PSI HelpLine **1-800-944-4773** with **"Not for emergencies — in a crisis call 988"** wording ✓, **988** ✓, plus National Maternal Mental Health Hotline 1-833-TLC-MAMA. (DV Hotline is not on this screen — it is not the relevant resource here; it appears on C3 and Help & Safety.)
- **T8 (Stress, Load & Mental Health):** **988** ✓, Crisis Text Line (HOME to 741741) ✓, Maternal Mental Health Hotline ✓, international fallback ✓.
- **C3 (Safety & Violence):** **National Domestic Violence Hotline 1-800-799-SAFE (7233)** ✓ — this is the Hotline's official number format; the digits are 1-800-799-7233 — plus **988** ✓ and Crisis Text Line ✓.
- **PMDD screen (T1, Cycle & Mood — the app's PMDD screen, 6 PMDD mentions):** help box "If symptoms are severe or frightening" with **988** ✓ and Crisis Text Line ✓ on the same screen.
- Help & Safety page carries the full verified set (988; DV Hotline; PSI with not-for-emergencies wording; Maternal Hotline; Find A Helpline) headed "Crisis and support lines (verified 2026-12-19)."

---

## 8. Limits of this test run (stated explicitly, per instructions)

1. **Hosted artifact (`artifact.inspect`):** the inspect/render tool was not available in this Testy subagent's toolset (the artifact namespace exposed only restore/share/unshare), so the hosted copy could not be probed directly. All functional testing was done on the exported HTML, which is **byte-identical to the copy packaged in the APK** (md5-verified). The parent agent should confirm the hosted artifact serves this same file; if it does, every result above applies to it unchanged.
2. **360px rendering:** no headless Chromium was available (Playwright browser download failed — CDN connection reset), so pixel-level layout could not be screenshot-verified. §5 is a CSS/markup inspection — viewport meta, fluid wrapper, 360-wide SVG viewBoxes, breakpoint analysis, and 44px tap-target rules — which covers horizontal-scroll and tap-target risk, but a real-device or emulator screenshot pass at 360px is still recommended before any wider release.
3. **Back navigation** was verified through the app's hash-history mechanism in the DOM (back returned to the previous view). The Android hardware-back behaviour of the WebView wrapper was not exercised — no emulator/device was available in this run.

---

## Summary for the gate

| Area | Result |
|---|---|
| Navigation (38 views, all links, back/home) | ✅ PASS |
| Myth-vs-fact reveal | ✅ PASS |
| Overlap slider (d=0.35 → 86%) | ✅ PASS |
| Learning-check quiz (right + wrong, no type result) | ✅ PASS |
| Journal (verbatim, no interpretation, delete-all) | ✅ PASS |
| Dimension explorers | ❌ **FAIL — absent (Defect 1)** |
| Conversation cards advance | ❌ **FAIL — static, no Next/swipe (Defect 2)** |
| Feature absence (types / diagnosis / journal share) | ✅ PASS |
| Offline / zero external references | ✅ PASS |
| 360px rendering (CSS inspection) | ✅ PASS (device screenshot still advised) |
| APK signature, contents, byte-identity | ✅ PASS |
| Help resources on L3 / T8 / C3 / PMDD screens | ✅ PASS |

**Fix path:** add (1) the dimension explorer component exactly per UXy §217/§317 — draggable native-range marker, descriptive readouts only, stores nothing, outputs no position label — and (2) a Next/swipe advance to the Together conversation cards with no scoring. Re-run Testy on those two components only; all other results stand.
