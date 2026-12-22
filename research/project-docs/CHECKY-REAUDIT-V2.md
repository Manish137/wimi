# CHECKY RE-AUDIT — Women's Psychology App PLAN v2

**Auditor:** Checky (audit reviewer, Manish's harness)
**Document audited:** `~/workspace/womens-psychology-app/PLAN-v2.md` (Plan v2, 2026-12-01)
**Original audit:** `~/workspace/womens-psychology-app/CHECKY-AUDIT-PLAN.md` — Verdict FIX, 25 gaps
**Date of re-audit:** 2026-12-01
**Scope:** Audit only. No research executed, nothing built. Each gap was checked against Appendix A AND against the operative section Appendix A cites — an Appendix A claim was not accepted on its own word.

---

## VERDICT: PASS

Plan v2 fixes all 25 gaps from the original audit. This is not a pass on intentions: in each case v2 supplies what v1 lacked — a testable criterion (numeric or binary), a named owner, and a hard stop (HS-#) blocking a named step. The fixes for the highest-risk areas (types + worldwide %, Gaps 1–3, 5) are pre-registered *before* research, with rejection as the default, which is exactly what the original audit demanded.

**No remaining gaps.**

Research (Step 4) may now proceed under Plan v2, subject to the plan's own bound dependencies — these are gated decisions inside a passing plan, not plan gaps:

- D5 + D10 (reviewer/database spend) block the **end** of Step 4, not its start (§11).
- HS-12: if database access is unconfirmed, counts are marked BLOCKED and may not be published.
- D1 blocks Step 5; D3/D6-recorded/D7/D9 (resource modules) block Step 6; D2/D8 block Step 7.
- The existing draft dossier (§5.0) remains DRAFT INPUT — NOT APPROVED CONTENT — until it passes the §5.5 Facty protocol in full.

---

## GAP-BY-GAP VERIFICATION

### A. The 6–7 Types + Worldwide % Claim

**Gap 1 — Pre-registered validation criteria for a "type system" — FIXED.**
§5.3.1 states six ALL-required criteria fixed before research: (1) peer-reviewed primary source, (2) named instrument/framework with classification rules, (3) published reliability/validity for the classification itself, (4) independent replication by a group other than the originators, (5) defined population with claims limited to it, (6) source itself treats categories as categorical — dimensional frameworks (Big Five, attachment dimensions) may not be re-cut into types. Any-one-failure = rejection, with the failed criterion logged in the deliverable (§5.6). Criteria may not be loosened without a new plan version + fresh Checky audit. Owner: Facty (log), Checky (audit of log). Hard stop: HS-1. *Testable: yes — criterion-by-criterion binary log.*

**Gap 2 — Hard default if no typology found — FIXED.**
§5.3.3 pre-commits the default: types are DROPPED; organising framework = life-stage + dimensional traits. Archetypes are explicitly "NOT a fallback of equal standing" and "not Plan B" — available only via a recorded exception requiring ALL of: Manish's written decision after seeing the Facty-verified finding, the §5.3.4 protocol in full, external reviewer approval, and Checky re-audit. D6 (§11) is reframed to match and blocks only type content, not the rest of Step 6. *Testable: yes — default applies unless a dated exception record exists.*

**Gap 3 — Acceptance criteria for any worldwide % — FIXED.**
§5.3.2 (% Card Rule) requires all 7 elements ON the same card, in text, not behind a tap/footnote: figure, population in words, country/region, year, sample size N, representative-sample basis (convenience/student/clinic/self-selected samples expressly barred), and primary-source citation. "Worldwide/global" wording additionally requires ≥3 countries across ≥2 world regions or a WHO/multi-country design. Any missing element → the card itself prints "no reliable global % exists" (per claim, not once globally). Step 8 check is at 100% of % cards (§10.1), jointly Facty + Testy. Hard stop: HS-2. *Testable: yes — extraction-and-check procedure with a one-incomplete-card = FAIL rule.*

**Gap 4 — Archetype construction method — FIXED (dormant).**
§5.3.4 applies only if the Gap 2 exception is granted: inputs only from Facty-passed findings with §5.5.1 traceability, a construction log (who/from what/when), no elements added for symmetry or to reach a target number (including 6–7), no implication the combination is a field-endorsed classification, Proofy + external reviewer approval of labels, a binding pilot comprehension test (≥80% must identify archetypes as "teaching model, not science/diagnosis" — below 80% the content is removed/rewritten and re-piloted), and HS-3 still applies in full. *Testable: yes.*

**Gap 5 — Quiz / self-identification contradiction — FIXED.**
§5.3.5 + HS-3: absolute v1 ban, no exception route, on "which type are you?" quizzes, type/archetype/profile assignment outputs, result pages, shareable badges, and storing a user's "type." Permitted quiz types are defined positively (learning-check scored against content; unscored reflections; scenarios whose output is plausible readings, never a label). Testy runs a feature-absence check at Step 8; presence = FAIL regardless of other results. *Testable: yes — absence check.*

### B. Book-Count Method

**Gap 6 — Bibliometric method specified — FIXED.**
§5.1.1 pre-registers the protocol before counting: a closed LCSH list (exact strings logged; additions only before counting, dated/logged) plus a named-publisher rule, explicit exclusions (pop self-help without scholarly heading/publisher, fiction, biography, incidental-topic), borderline decisions logged with reasons, unit = distinct work with deduplication by OCLC work cluster / ISBN family (editions, translations, reprints = 1), English headline figure with other languages reported separately, decade breakout, single named snapshot date printed wherever the count is printed, verbatim search strings per database (Appendix C log), papers counted separately and never added to books, and range-with-method reporting (order-of-magnitude disagreement → no headline count). Reproducibility test stated: an independent person with only the log lands within the reported range; Facty re-runs ≥2 logged searches. *Testable: yes.*

**Gap 7 — Access and source-coverage assumptions — FIXED IN PLAN; execution pending D10.**
§5.1.2 requires written access confirmation (WorldCat, Google Books, Library of Congress, PsycINFO) in the protocol log *before* counting; PsycINFO's paywall is named and the database is removed from the method if unconfirmed; PubMed's biomedical under-representation must be stated in the deliverable and in any app content using its counts, and PubMed counts may not be presented beside book counts as comparable; Facty (or an external librarian/bibliometric reviewer) sanity-checks the protocol itself BEFORE counting, with PASS/FIX logged — counting does not start on a FIX. Hard stop: HS-12 (unconfirmed access → counts unpublished/BLOCKED, other research proceeds). Paid access, if needed, waits on D10 — correctly bound in §11, not a plan defect.

**Gap 8 — Landmark-books selection criteria — FIXED.**
§5.1.3: inclusion requires ≥2 of citation, documented field influence, curricular use; every entry carries an evidence-status note; every contested title requires a credibility note AND ≥1 named critique source or is removed/labelled "critique not yet sourced" and barred as evidence; balance rule requires critics of sex-difference claims alongside difference-finding works; decider (Coordinator proposes, Facty verifies) and tie-break (add the critique) are named. *Testable: yes — a contested title without a critique source fails the audit.*

### C. Levels Framework

**Gap 9 — 7 levels as unsourced framework — FIXED.**
§5.2 demotes the 7 levels to a HYPOTHESIS; §5.2.1 requires comparison against ≥2 authoritative structures (APA Handbook of the Psychology of Women + ≥1 named textbook, e.g. Matlin or Hyde) and a divergence table deciding kept/merged/split/renamed/dropped for every candidate level, explicitly resolving both overlaps named in the original audit. The final model carries the §5.5.5 evidence labels, including "Organising model — based on [sources]" for syntheses. Deliverable is incomplete without the table (§5.6). *Testable: yes.*

### D. Ethics, Stereotyping & Sensitive Content

**Gap 10 — No stereotype-harm test — FIXED IN PLAN; panel recruitment pending D10.**
All three required controls are present and measurable: (i) §7.2 sensitivity panel separate from the psychology reviewer — ≥4 women, ≥2 cultural backgrounds, ≥2 of 3 age groups, lived-experience reader for high-risk modules in scope, written per-module flags with zero undispositioned flags permitted at launch (§10.3); (ii) §9.2 pilot criterion P-1 (pre/post stereotype endorsement — mean must not increase; ≤10% of participants may individually increase by >0.5 points on a scale fixed in the pilot protocol before the pilot runs); (iii) §7.12 published correction mechanism — in-app report route, 5-working-day triage, public changelog, module withdrawal route. The D10 dependency covers only whether readers are paid, and §7.2 states the panel itself is not optional.

**Gap 11 — Abuse / relationship-safety case — FIXED IN PLAN; resource finalisation pending D9.**
§7.3: distinction rule on every communication/conflict module (techniques are not a remedy for abuse, not a victim's responsibility); ban on placate/monitor/manage-a-partner framing and on any partner-monitoring use of trackers/journals; trauma-informed misuse review of all scenario/Track A content with the explicit "could this be repurposed for manipulation or surveillance?" question, logged, flagged items rewritten/removed before build; localised resources on conflict modules (§7.5.2, HS-6/D9-bound); §6.1's mandatory "You cannot know what she is thinking — ask, don't infer" line on every scenario answer, with multiple plausible readings required and single confident mind-reads banned.

**Gap 12 — Age / minors boundary — FIXED.**
§3.3 + HS-14: v1 is adults 18+ only, stated on home screen and onboarding (checked in §10.2); puberty content written for adults; no minor accounts/trackers/marketing. Including minors requires a new plan version, safeguarding design, and fresh Checky audit.

**Gap 13 — Single external reviewer under-specified and too late — FIXED IN PLAN; engagement pending D5/D10.**
§7.6: credential criteria are concrete — PhD/PsyD or current clinical/counselling licence, demonstrable women/gender-psychology expertise, identity/credentials verified by the Coordinator against the issuing body's public register or institutional profile with the check logged; three touchpoints replace post-build-only review — (i) research synthesis (end of Step 4), (ii) design/content outline (Step 5/6 boundary), (iii) pre-launch (Step 9); disagreement rule — the external reviewer prevails over the AI panel on safety/accuracy, Manish may override only by quarantining the content, and no override is permitted on §7.4/§7.5. §7.6.4 honestly retains the one-perspective limit and names §7.2 as the compensating control, not a substitute. Hard stop: HS-10; D5 blocks the end of Step 4 (§11).

### E. Medical Boundaries

**Gap 14 — Disclaimer treated as the main control — FIXED IN PLAN; clinician engagement pending D5/D10.**
§7.4 demotes the disclaimer to "supporting wording, not the control" and installs operative controls: a prohibited-content list (hormone advice including "balancing hormones" and hormone-level interpretation, supplement/medication/treatment recommendations, fertility/pregnancy recommendations beyond referral, diagnostic self-test checklists, personalised risk scores); v1 feature bans (no symptom checker, no diagnostic quiz, no symptoms-in/condition-out feature of any kind); trackers are display-only with NO interpretation, diagnosis, or recommendation attached; Proofy (Step 6) and Testy (Step 8) both run prohibited-content searches where any hit = FAIL; §7.5.1 clinician gate for named high-risk modules (PMDD/PMS, postpartum depression & psychosis, menopause information, depression/anxiety prevalence, trauma/sexual-violence, self-harm-adjacent) with per-module recorded sign-off — no sign-off = module removed from the launch build. Hard stops: HS-4, HS-5.

**Gap 15 — Crisis resources unlocalised and untriggered — FIXED IN PLAN; execution pending D9.**
§7.5.2: D9 launch geography is created and bound (HS-6 blocks finalisation of these modules and launch until decided); exact default resource sets are named per market (US: 988, National Domestic Violence Hotline 1-800-799-7233, Postpartum Support International 1-800-944-4773; India: Tele-MANAS 14416, iCall, AASRA; international fallback: findahelpline/IASP directory + local-emergency line) and are expressly marked placeholders that may not be copied into the app without verification; a same-screen trigger list is defined (depression, self-harm, trauma/sexual violence, postpartum mental health, abusive relationships) with a Testy per-module presence check; currency verification within 30 days before launch, logged, re-run at every maintenance review, stale verification blocks Step 10. This is the correct plan-level form of the fix: the plan cannot itself decide Manish's launch market, and it does not pretend to.

### F. Source Standards & the Facty Gate

**Gap 16 — Facty gate lacks operating rules — FIXED.**
§5.5.1–§5.5.3 write the full operating protocol: a per-claim record with all fields mandatory (exact claim wording, primary source with DOI/ISBN, population, country/region, data years, N, effect size, evidence level, WEIRD/population-limit label, retraction-check result + date, archive reference, verifier + date — any missing field = UNVERIFIED, barred from content); primary-source rule (cite the study, never an article about it; unobtainable primary = downgraded); retraction/correction screening per journal source; predatory-journal exclusion; full-text verification rule with abstract-only flagged and barred for headline claims; triangulation (headline claims need ≥2 independent sources — different groups/datasets — at least one Tier 1); recency flag for claims whose newest source is >10 years old; WEIRD labelling PER CLAIM surfaced in the app as a "studied in:" line (a general caveat expressly does not satisfy the rule); archiving sufficient to re-verify despite link rot/paywalls; and verifier independence — the generator may not be its own Facty verifier, verification is a separate named session/role, self-verified = UNVERIFIED. Checky independently re-verifies a ≥20% random sample (minimum 20 claims) at Step 8, and any fabricated/mis-cited/record-less claim expands the sample to 100%. *This is the strongest section of v2 and directly answers the independence question the original audit raised about the Gemini/ChatGPT/DeepSeek generation pipeline (§12.2 team table confirms the split).*

**Gap 17 — No gate on dossier → app transcription — FIXED.**
§5.5.4 + HS-8: Facty's Step 4 PASS covers the dossier only, explicitly not the app. At Step 8 Facty re-verifies 100% — not a sample — of numeric claims in the BUILT app (every %, count, effect size, prevalence rate, date, N), each traced to its §5.5.1 record with wording, rounding, population line, and evidence label required to match; any app number absent from or differing from the dossier = module FAIL until corrected and re-checked. The re-check runs on the final build candidate and re-runs at 100% for any module changed by a Step 9 loop-back. Coordinator build-freeze during the re-check is specified.

**Gap 18 — Evidence labels rely on colour/emoji alone — FIXED.**
§5.5.5: labels are text-first full wording ("Strong evidence", "Moderate or mixed evidence", "Cultural / observational insight", "Teaching model — not a scientific classification"), colour/emoji never carries meaning alone, labels are screen-reader-readable real text, UXy accessibility-checks them at design and on the finished build against WCAG 2.2 AA (§10.2), and pilot criterion P-3 requires ≥80% of users to correctly explain the label distinctions after use.

### G. UXy, Design & Validation Loop

**Gap 19 — UXy arrives after architecture is decided — FIXED.**
§6 is headed as DRAFT input in full: UXy may restructure, merge, split, rename, or drop tracks/modules/features without plan re-approval (only §7 safety constraints are non-droppable, correctly — they are constraints, not architecture), and a UXy checkpoint is inserted at research synthesis (end of Step 4, §8) before content drafting begins, so architecture problems are flagged while cheap to change. Step 4 cannot complete without the checkpoint record. This satisfies the 2026-11-28 UXy-at-design-stage rule as the original audit framed it.

**Gap 20 — No real-user testing — FIXED IN PLAN; pilot cost line pending D10.**
§9 + HS-9: a real-user pilot is a launch gate — ≥12 real users, no agents/team, ≥6 women and ≥5 men, ≥2 age groups, recruited against D1 segments; defined tasks (≥2 modules each, label use, opt-in tracker use) and instruments (pre/post stereotype endorsement, label/model comprehension, scenario interpretation, open harm feedback); the pilot REPORT — including verbatim negative feedback — is what Checky judges, not a summary assertion. Not run, or run below minimums, = FAIL. Six binary/numeric PASS criteria (P-1 to P-6, §9.2) each carry a named FAIL consequence (rewrite + re-review + re-pilot), and thresholds may not be adjusted after results are seen without a Checky-noted amendment.

**Gap 21 — Validation PASS criteria undefined — FIXED.**
§10 defines the only valid PASS basis per reviewer: Testy — device/browser matrix (latest Chrome + Safari mobile, Chrome + Firefox desktop; 360/390/768/1280px viewports; every module on every cell, manual interaction pass on ≥1 mobile + ≥1 desktop), broken-link tolerance = 0, 100% quiz-scoring verification, offline/airplane-mode + local-persistence + ≤3-tap delete + network-log tracker tests, prohibited-content search, crisis-trigger check, % Card check; UXy — WCAG 2.2 AA, both journeys end-to-end, home-screen disclaimer + 18+ scope, label consistency, privacy UX; Checky (§10.3) and Facty (§10.4, PASS only at 100%) checklists. A FAIL fix triggers re-test of the affected module AND a full regression pass — a point-of-failure-only verification is expressly not a PASS.

**Gap 22 — Launch-gate sequence conflict — FIXED.**
§8 Steps 9–10 + §7.10 + HS-11: the expert panel, external reviewer (touchpoint iii), and Proofy all re-gate the FINAL built copy at Step 9 (Proofy explicitly not only at Step 6); any Step 9 FIX loops back to Step 6/7 and Step 8 re-runs in full before Step 10 — "No exceptions." Step 10 itself requires Checky + UXy + Testy + Facty (built app) all PASS, pilot PASS, clinician sign-offs, and crisis resources verified ≤30 days ago.

### H. Privacy, Legal & Practical Gaps

**Gap 23 — Sensitive-data privacy deferred — FIXED.**
§7.8 + HS-7 set the default in the plan, as required: tracker/journal data local-only on-device by default, no account required in v1, never sold/shared/used for analytics, no analytics SDK on tracker/journal screens, delete-all in ≤3 taps plus export, no partner-access/sharing features by design, a plain-language privacy policy published pre-launch whose claims Testy verifies against built behaviour (including full offline function). D9 triggers a recorded legal check for the launch market. Weakening the default requires a new Checky audit + Manish's written approval — design implements the default, it does not decide it.

**Gap 24 — Copyright / instrument licensing ignored — FIXED.**
§7.9 + HS-13: no reproduced questionnaire items or scoring from any instrument (Big Five inventories, attachment scales, Gottman materials, screening tools named) without a documented licence in an IP log (instrument, rights holder, licence type, date checked) — public PDF availability expressly is not a licence; book text limited to brief attributed quotation, landmarks summarised in own words, branded frameworks described not adapted into exercises without licence; unconfirmed status = treated as unlicensed and removed/rewritten; Proofy maintains the log during Step 6 and Checky audits its completeness at Step 8 (§10.3).

**Gap 25 — Geography, budget, maintenance, decision-binding absent — FIXED IN PLAN; execution pending Manish's decisions.**
All four elements are present: D9 launch geography (§11, §7.5.2); §12.1 indicative budget headings (database access, external reviewer, clinician reviewer, sensitivity readers, pilot, hosting/domain, maintenance) with no invented figures, each heading requiring a D10 cap or a confirmed no-cost route before its dependent step; §12.3 maintenance (6-month full content re-review, annual Checky whole-app sample, retraction re-screening with 10-working-day correction of dependent content, link/resource re-verification, correction-log input); and §11 rebuilt so every decision D1–D11 names the exact step it blocks and when it is needed — including the previously ambiguous D1 (blocks Step 5 only; Steps 1–4 may proceed) and D4 (blocks only paywall/account-gating build work). Appendix B provides the decision log. The decisions themselves are Manish's to make at their bound steps; a plan that bound them correctly has done its job.

---

## NOTES (not gaps — do not block PASS)

1. **"Execution pending named decision" rows are correctly classified in Appendix A.** Gaps 7, 10, 13, 14, 15, 20, 25 carry dependencies on D5/D9/D10. In each case the plan rule is complete and testable and the dependency is bound to a specific step with a hard stop. Treating these as remaining plan gaps would be wrong: no plan revision by the planner can substitute for Manish's spend/geography decisions.
2. **Crisis-resource numbers in §7.5.2 must stay placeholders in practice.** The plan's rule-4 verification (official-site check ≤30 days before launch, logged) is the control; any future step that copies those numbers into content without the logged check would be a Step 8/10 failure under the plan as written, not a plan defect.
3. **Pilot instrument detail is deliberately deferred to a pre-pilot protocol** (§9.1–§9.2: statements, scales, and questions written and dated before the pilot runs, thresholds frozen thereafter). This is acceptable pre-registration at the correct stage; Checky should verify the dated protocol exists before the pilot runs at Step 8.
4. **§5.0 draft dossier direction is not endorsed by this PASS.** This re-audit passes the PLAN. The dossier's claims — including its "no validated typology" direction — remain unverified until the §5.5 protocol is applied to them under Step 4.

---

## REQUIRED MINIMUMS CROSS-CHECK (original audit summary)

| # | Required minimum | Where satisfied |
|---|---|---|
| 1 | Validation/rejection criteria for types and for any % pre-registered | §5.3.1, §5.3.2 — Gaps 1, 3 ✔ |
| 2 | Default to dropping types if criteria unmet | §5.3.3 — Gap 2 ✔ |
| 3 | Type-assignment quizzes banned in v1 or gated identically | §5.3.5 / HS-3 (banned outright) — Gap 5 ✔ |
| 4 | Book-count protocol specified; database access confirmed | §5.1.1, §5.1.2 / HS-12 — Gaps 6, 7 ✔ |
| 5 | Prohibited medical content + clinician gate + localised crisis resources | §7.4, §7.5 — Gaps 14, 15 ✔ |
| 6 | Facty operating protocol + final-built-content Facty re-check | §5.5, §5.5.4 / HS-8 — Gaps 16, 17 ✔ |
| 7 | Sensitive-data privacy default set in plan | §7.8 / HS-7 — Gap 23 ✔ |
| 8 | Real-user pilot + sensitivity readers + stereotype-harm check | §7.2, §9 — Gaps 10, 20 ✔ |
| 9 | Step 8 PASS criteria + Step 9 loop-back defined | §10, §8 / HS-11 — Gaps 21, 22 ✔ |
| 10 | UXy authority over §6 clarified + research-synthesis checkpoint | §6 preamble, §8 Step 4 — Gap 19 ✔ |

All ten minimums met.

---

**Next step (auto-advance, no-parking rule):** Step 4 (Deep Research under §5, with the §5.0 draft dossier entering only as draft input to the §5.5 Facty protocol, the §5.1.2 method check before any counting, and D5/D10 resolved before the Step 4 synthesis checkpoint). Nothing in this PASS authorises design, build, spend, or launch — those remain behind their own gates in Plan v2 §8/§11.

*— Checky, audit only. No research done, nothing built.*
