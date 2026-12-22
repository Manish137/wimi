# CHECKY STEP 8 CONTENT AUDIT — Women's Psychology App (finished build)

**Auditor:** Checky (audit reviewer, Manish's harness)
**Gate:** Plan v2 Step 8 — CONTENT AUDIT of the finished build (HS-8: 100% of numeric claims)
**Build audited:** `~/workspace/womens-psychology-app/apk/assets/index.html` (1,644 lines, 146,924 bytes). Verified byte-identical to `~/workspace/your_files/women-s-psychology-with-evidence/women-s-psychology-with-evidence.html` (`diff` — IDENTICAL), so this verdict covers both copies.
**Approved source:** research dossier Appendix A records A1–A28 (`~/workspace/research_notes/womens-psychology-app-research-20261201-2015/report.md`) + `CHECKY-BUILD-GATE.md` (§2.1 approved set, §2.2 quarantine, §2.3 A17 condition, §3.1 high-risk conditions, §7 build instructions).
**Date:** 2026-12-19
**Method:** every number/percentage/effect size extracted from the HTML by grep + scripted card parse and traced to its A-record; full quarantine sweep by pattern search; all 27 `%`-card components parsed for the 7 required elements; guardrail, resource, flag, scenario and landmark-list checks read in full at source.

---

## VERDICT: FAIL

The build is close — the quarantine sweep is clean, A17 is correctly version-stamped, and every formal % card is complete — but HS-8 is a 100% standard, and the build contains **two numeric claims with no Appendix A record** and **percentages printed outside the mandatory % card component on two screens**. Under the build gate (§2.4 / HS-8: "A number in the app that is absent from, or differs from, its A-record = module FAIL"), the app **may not be called done** until defects 1–4 are fixed and re-audited. Defect 5 is a wording variance to correct in the same pass.

---

## Defect list

### 1. FAIL — Untraced number: "at least about 20 minutes" break (T6)
- **Location:** `index.html` line 771 (T6 · Relationships & Communication, Stonewalling card).
- **Quote:** "agree a real break — **at least about 20 minutes of genuine calming** — and a time to return."
- **Problem:** No Appendix A record carries a 20-minute figure. A24 (the only Gottman record) carries the 5:1 / 20:1 ratios only. The dossier body (§6) mentions breaks/self-soothing with no duration. Per build gate §2.2 item 8, a claim with no A-record is quarantined; per HS-8 an untraced number = module FAIL. This is also prescriptive advice built on the untraced figure.
- **Fix:** delete the duration ("agree a real break of genuine calming — and a time to return"), or obtain a Facty-verified §5.5.1 record for it before it ships.

### 2. FAIL — Untraced number: perimenopause duration "4–8 years" (Life timeline, L4)
- **Locations:** line 368 (Life Stages SVG description: "a range lasting about 4 to 8 years"), line 387 (figcaption: "a range of about 4–8 years"), line 392 (L4 tile: "A transition of about 4–8 years"), line 503 (L4 body: "It commonly lasts about **4–8 years**").
- **Problem:** No Appendix A record carries this figure. A22 — the only perimenopause record — covers depression-risk wording only (subgroup + symptom-vs-diagnosis). The "4–8 years" range appears only in dossier body prose (§2/§7, "commonly cited clinical range"), which build gate §2.2 item 8 expressly quarantines: the builder works from Appendix A, not the dossier body at large.
- **Fix:** remove the figure (draw/describe the transition as a bracketed range without a number), or complete a Facty-verified record for it first.
- **Related, same class (fix in the same pass):** L4 line 503, "Menopause itself is a single point: **12 months** after the final period" — a definitional duration with no A-record. Same treatment.

### 3. FAIL — Percentages printed outside the full % card component (S3 and C1)
Build instruction §7.2 / dossier §5.3.2: every % ships only on the single % card component (label + figure + what it measures + "Studied in:" + N + primary source + limit). Two screens print % figures with none of that apparatus on the screen:
- **S3 · Myths vs Facts, lines 1003–1004:** "38.3% found no association between mood and any cycle phase, and only 14.9% found negative mood solely in the premenstrual phase" and "a community-based confirmed figure of 1.6% (Reilly et al., 2024; full card in Body & Hormones)". The figures themselves are exact (A14, A15) and an evidence label is present, but there is no % card on this screen — no Studied-in population, no N, no limit line. A cross-reference to a card on another screen is not the card.
- **C1 · Research Bias, line 1069 (prose):** "96% of participants from Western industrialised countries, 68% from the US alone (Arnett 2008, via Henrich et al. 2010)". Figures exact (A16), but printed as naked prose % on a screen with no % card at all.
- **Fix:** put the full % card component on the S3 reveal and on C1 (or remove the figures from those screens and keep only the qualitative statement + link to the carded module).
- **Lesser instances, same rule, noted for the fix pass (figures identical to a full card on the *same* screen, so no reader can meet them unscoped):** S1 data table + figcaption (lines 915, 921–924 — 30%/48%/78%/22% beside the A1 card at line 927); T7 figcaption (lines 833–836 — 96%/68%/≈12% beside the A16 card at line 816); S2 overlap table (lines 970–974 — derived overlaps, see Pass item P4). These do not independently fail the gate; the S3/C1 instances do, because no card exists on those screens.

### 4. FAIL — Sources record A7 misstates its A-record's provenance (Lippa)
- **Location:** line 1379 (Sources & Methods, A7 details block).
- **Quote:** "Claim: agreeableness d ≈ 0.40, neuroticism d ≈ 0.34 (women higher), from cross-cultural summaries; **the people–things summary figure is attributed in A8's tradition, not to Lippa's own 53-nation study.**"
- **Problem:** The A7 record states the opposite structure: people–things **d≈1.18 is Lippa's summary of interest meta-analyses** (not his 53-nation study) — the figure belongs to A7's record, not "A8's tradition" (A8 is Su et al., d=0.93). The build drops the 1.18 figure entirely (safe direction — it appears nowhere in the app, verified) but prints a provenance sentence that differs from its A-record. A Sources page that garbles the record it cites fails the traceability standard this app sets for itself.
- **Fix:** reprint A7 faithfully: d≈0.40 / d≈0.34, and either carry d≈1.18 with its exact A7 scope ("a summary of interest meta-analyses, not Lippa's own 53-nation study") or omit the people–things sentence from the A7 block.

### 5. MINOR — High-risk flag wording differs from the gate's prescribed flag
- **Locations:** lines 456 (L3), 502 (L4), 585 (T1/PMDD content), 849 (T8), 1110 (C3).
- **Quote (all five):** "Personal-use build — no clinician sign-off yet"
- **Problem:** Build gate §3.1 item 6 prescribes the flag "NO clinician sign-off — personal use only, NOT launch-ready". The built wording carries the same two facts (personal use; no clinician sign-off) but not the prescribed text, and omits "NOT launch-ready". Substance is not misleading; wording is not the gate's.
- **Fix:** standardise all five flags (and the Help-screen restatement, line 1473) to the prescribed wording in the same fix pass.

---

## What PASSED (checked at source, 2026-12-19)

- **P1 — Quarantine sweep: CLEAN.** Pattern-searched and absent from the build: any total book count (the "How many books?" page, lines 1248–1285, prints "no reliable total exists" and shows no number); any archetype/type % (only "XX%" broken placeholders, lines 1025, 1292); any women-specific global attachment % (expressly denied, line 748); Gottman "94%" (absent); Feingold tender-mindedness d (absent — "Feingold"/"tender" do not occur); Carothers & Reis (absent); all dossier §9 app claims (Woebot/Youper/Wysa/Soula absent); PMDD "1.3%" (absent); mental rotation "0.66" (absent — 0.56 used, A10); WEIRD "~70%" (absent — 68% used, A16); overlap "~90%" for d=0.35 (absent — 86% used); Hazan & Shaver "~60/20/20" / "60/20/20" (absent — 56/25/19 used, A5). The only "1985" hits are legitimate A5/A9 dates.
- **P2 — A17 version stamp: PASS (§2.3 condition met).** Both A17 cards (T8, line 852; Sources, line 1408) print "WHO Depressive Disorder fact sheet, 2025 version, GBD 2021 data" with 6.9% women / 4.6% men / ~1.5× and the >10% perinatal note; the Sources card's limit line even discloses the newer GBD 2023 version. No version mixing.
- **P3 — % card completeness: PASS for every formal card.** All 27 `pcard` components (13 module cards + 14 Sources cards, including the UNVERIFIED "XX%" card) were parsed: **every one** carries all 7 elements — evidence label in full words ("Strong evidence" / "Moderate or mixed evidence" / "UNVERIFIED — no reliable evidence found"), figure, what it measures, "Studied in:" (population/country/data years), Sample N (or an explicit "modelled estimates / not applicable — attributed statement" where the A-record has no N: A17, A20, A21, A23, A24), primary source, and a Limit line. Every figure on those cards matches its A-record exactly in figure and scope (A1 30/48/78; A3 59/25/11 + ≈4.5%; A4 63.5/22.2/5.5/8.8; A5 56/25/19, N=620, 1985–87; A6 58/23/19 +18%, North American mothers only; A14 38.3/14.9, 47 studies; A15 1.6 headline / 3.2 pooled, CI 1.7–5.9 / 7.7 provisional, I²=99%, N=50,659, 44 studies, Mixed label shown; A16 96/68/~12; A18 5.1/3.6, 4.6/2.6, 2015 data; A19 10.3/6.2, US 2021; A20 "almost 1 in 5" + 20%, WHO-attributed, dated 19 Sep 2022, no implied N; A21 "1 in 7", labelled "perinatal depression, ACOG", US; A23 31.6% / 840 million, WHO 2023 estimates; A24 5:1 during conflict / 20:1 outside, descriptive, WEIRD couples samples).
- **P4 — Effect sizes and derived overlaps: PASS.** All d values trace exactly: A8 d=0.93 (N=503,188); A9 d≈2.18/1.98 carried **only** in the Sources block with its ages 3–20 scope and "never presented as an adult difference" limit (line 1383) — it appears in no module as an adult claim; A10 d=0.56 (up to ~0.73+); A11 d=0.21 / 0.33; A12 d=0.59 / 0.53 cited by method; A13 qualitative "medium" only, no numeric range; A22 OR 1.78 (NS) in Sources, L4 prose uses the corrected subgroup + symptom-vs-diagnosis wording with no invented figure. Derived overlaps were recomputed (OVL = 2Φ(−d/2)): d=0.56→78%, 0.93→64%, 0.21→92%, 0.59→77%, 0.53→79%, 0.35→86% — all correct, and the S2 method note (line 1449) discloses the formula. The interactive slider computes overlap live from the same formula; it is a teaching visual, not a claim.
- **P5 — Guardrails: PASS.** No "types" navigation, type cards, or assignment mechanic anywhere (the only "type" pages are the UNVERIFIED explainer and "What % of women are each type?", which prints no figure). The one quiz is a content learning-check (JS, lines 1585+): no % figures in options, no result about the user, explicitly "it says nothing about you". No diagnosis/symptom-checker/treatment/hormone advice — repeated explicit refusals (lines 518, 587, 1472); PMDD diagnosis is deferred to professionals with prospective tracking. Topics index (line ~555) carries the full-text label **"Teaching model — not a scientific classification"**. All five scenario cards (T6 ×2, Reflect ×3) end with the exact line **"You cannot know what she is thinking — ask, don't infer."** Abuse distinction present and prominent in relationship content (T6 abuse box, line ~800: skills "not a remedy for coercion or abuse… never a victim's responsibility"; repeated on C3). Disclaimer **"Education only, not medical advice"** present (lines 226, 610, 889, 1472).
- **P6 — Resources on trigger screens: PASS.** Help & Safety screen (line 1457+) carries all six verified resources exactly as verified 2026-12-19: 988; Crisis Text Line HOME→741741; DV Hotline 1-800-799-7233 / START→88788; PSI 1-800-944-4773 marked "Not for emergencies — in a crisis call 988"; Maternal Mental Health Hotline 1-833-852-6262; findahelpline.org. Same-screen presence confirmed: **L3** — PSI + Maternal + 988 + findahelpline on the L3 screen; **T8** — 988 + Crisis Text Line + Maternal + findahelpline on the T8 screen; **C3** — DV Hotline + 988 + Crisis Text Line + findahelpline on the C3 screen; **PMDD (T1)** — 988 + Crisis Text Line + findahelpline on the T1 screen; T6 also carries the DV Hotline in its abuse box.
- **P7 — Landmark books: PASS.** List (lines 1222–1245) matches the corrected table: Hyde *Half the Human Experience* **first edition 1976** (7th ed. 2007); APA Handbook (Travis & White, 2017/2018) with **ISBN 9781433827921**; Bolen *Goddesses in Everywoman* (1984) labelled **Jungian/clinical, "not experimental evidence"**; Division 35 1973 / PWQ fall 1976 (A26); no book count, no dropped OCLC, no "1985" Hyde error, no Maccoby & Jacklin study count.

---

## Required to convert to PASS

Fix defects 1–4 (defect 5 in the same pass), then Step 8 re-runs on the changed screens only for those items (full % re-check of any screen touched). No other content changes are authorised by this audit. The §6 public-launch gate set in `CHECKY-BUILD-GATE.md` (HS-5 clinician sign-off, HS-9 pilot, HS-11 Step 9 panel, etc.) remains fully in force — this audit, pass or fail, concerns the personal-use build only, and nothing here authorises distribution beyond Manish's own device.

*— Checky, Step 8 content audit. FAIL — 4 gate defects + 1 minor. The app may not be called done.*
