# CHECKY AUDIT — Women's Psychology App PLAN

**Auditor:** Checky (audit reviewer, Manish's harness)
**Document audited:** `~/workspace/womens-psychology-app/PLAN.md` (Plan v1, 2026-12-01)
**Date of audit:** 2026-12-01
**Scope:** Audit only. No research executed, nothing built.

---

## VERDICT: FIX

The plan is unusually honest for this topic — it names its #1 risk itself (§10.1), refuses invented percentages in principle, bans pop-psychology as a sole source, puts UXy before build, and requires Checky + UXy + Testy PASS on the finished app. That is the right skeleton.

It is **not** a PASS. The guardrails are stated as intentions, but several have no testable criteria, no owner, and no hard stop. On a product where the central user ask (6–7 types + worldwide %) may have no scientific answer, "we will label it carefully" is not enough — the plan needs pre-committed rejection criteria *before* research starts, so research cannot drift into producing what was asked for instead of what exists. The gaps below must be fixed in Plan v2 and re-verified by Checky before Step 4 (Research) begins.

---

## GAP LIST

### A. The 6–7 Types + Worldwide % Claim (highest risk)

1. **No pre-registered validation criteria for a "type system."** §5.1 Q3 says search for *validated* typologies first, but never defines "validated": peer-reviewed where, replicated by whom, what sample size / population, what psychometric standard? Without criteria fixed *before* research, any blog framework or single study can be declared "validated" after the fact. **Fix:** Plan v2 must state the acceptance bar (e.g. peer-reviewed source, replication, named instrument/framework, population studied) and the rejection rule.

2. **No hard default if no typology is found.** D6 leaves the types decision to Manish *after* research, with option (a) "labelled archetypes" still available. That creates pressure to deliver 6–7 types regardless of evidence. **Fix:** Default must be (b)/(c) — drop types or use life-stage + trait framework — unless the Gap 1 criteria are met. Archetypes must require an explicit, recorded exception, not be a fallback of equal standing.

3. **No acceptance criteria for any worldwide %.** §5.2 says percentages only if "peer-reviewed population data exists" — insufficient. One study on one country's convenience sample is peer-reviewed population data, and it does not support a *worldwide* %. **Fix:** Any % shown must require: representative (not convenience/student) sample, country/population and year named on the same card as the %, sample size, and cross-cultural replication for any "global/worldwide" wording. Otherwise the app must print "no reliable global % exists" — per claim, not once in a dossier.

4. **Archetype construction method is missing.** If archetypes are used (§5.1 Q3 a/b), the plan does not say who creates them, from what verified inputs, how combinations of attachment + Big Five + life-stage become 6–7 profiles without inventing new science, or how they are tested for stereotype harm. **Fix:** Add an archetype protocol: source inputs only from Facty-passed findings, construction logged, labels reviewed by Proofy + external reviewer, and comprehension testing that users actually read them as "model, not science" (see Gap 17).

5. **Quiz / self-identification contradiction unresolved.** §6.5 says quizzes are "learning check, not personality labelling," but type/profile cards (§5.1, §6) invite users to self-sort into a type. The plan does not forbid a "which type are you?" quiz, type result, or shareable type badge — the exact mechanism that turns a labelled model into perceived diagnosis. **Fix:** Explicitly ban type-assignment quizzes/results in v1, or gate them behind the same validation bar as Gap 1.

### B. Book-Count Method (Q1)

6. **Bibliometric method is named, not specified.** §5.1 lists WorldCat / Google Books / Library of Congress / publishers, but defines none of: inclusion/exclusion criteria (subject heading vs. title keyword vs. textbook-only), what counts as "a book on women's psychology" vs. feminist psychology / gender psychology / women's mental health, editions vs. distinct works vs. translations (deduplication), languages covered, or date range. Different choices will produce counts differing by orders of magnitude. **Fix:** Pre-register the counting protocol in the plan (definitions, deduplication rule, snapshot date, search strings/headings logged) so the result is reproducible — a range with method (§10.2) is only honest if the method is fixed before counting.

7. **Access and source-coverage assumptions unverified.** PsycINFO — the primary psychology index — is paywalled; the plan assumes access without confirming it. PubMed counts (§5.1) under-represent psychology and will mislead if presented beside book counts. No bibliometric/librarian check of the method is planned. **Fix:** Confirm database access before research, state PubMed's limits in the deliverable spec, and add a method sanity-check (Facty or external) on the counting protocol itself, not just the final number.

8. **Landmark-books list has no selection criteria.** The curated 25–30 (§5.1) names authors spanning mainstream science and contested pop-neuroscience (e.g. Brizendine "with critique") with no stated inclusion rule, balance rule, or who decides credibility notes. **Fix:** State selection criteria (influence, citation, curricular use) and require a credibility note + critique source for every contested title.

### C. Levels Framework (Q2)

9. **The 7 levels are themselves an unsourced framework.** §5.1 Q2 presents 7 levels that overlap (Biological vs. Developmental vs. Clinical; Emotional vs. Relational) and are not anchored to any textbook structure, APA framework, or curriculum. The plan risks inventing the very kind of tidy scheme it forbids for types. **Fix:** Research must test the 7 levels against at least two authoritative textbook/curriculum structures, report where they diverge, and label the final levels model with the same evidence labels used elsewhere in the app.

### D. Ethics, Stereotyping & Sensitive Content

10. **No stereotype-harm test, only stereotype-harm intentions.** §7.1–7.3 state principles; nothing measures them. There is no diverse women sensitivity-reader panel, no pilot check that users leave with *less* stereotype endorsement (the plan's own success definition in §1 is unmeasured), and no post-launch correction/complaint route. **Fix:** Add (i) sensitivity review by women readers from more than one culture/age group, separate from the single psychology reviewer, (ii) a pilot pre/post stereotype-endorsement check, (iii) a published correction mechanism.

11. **Abuse / relationship-safety case is missing.** Track A communication content and §6.1 scenarios ("She said X — what might be happening?") do not distinguish ordinary conflict from coercive/abusive relationships, where "communicate better" advice can endanger or blame a victim. No domestic-abuse resources or misuse analysis (content repurposed for manipulation/surveillance of a partner) are planned. **Fix:** Add an abuse-distinction rule, trauma-informed review of all scenario content, and localised help resources wherever relationship conflict is taught. Scenario answers must also carry a "you cannot know — ask, don't infer" guardrail to prevent mind-reading use.

12. **Age / minors boundary undefined.** Target users (§3) state no age floor, yet content covers puberty, sexuality, trauma and cycle tracking. Safeguarding, age-appropriateness, and whether minors are in or out of scope are unaddressed. **Fix:** State the intended age range, and either design safeguarding/age-appropriate gating or explicitly scope v1 to adults.

13. **Single external reviewer is under-specified and too late.** §7.8 / D5: one reviewer, credential criteria undefined ("credential checked" — by whom, against what standard?), cultural/gender perspective singular, and in the loop (§8 Step 9) they review only *after* the full build — when structural flaws cost a rebuild. AI expert panel (Review Manager) is not a substitute and the plan correctly senses this (§10.9) but does not fix it. **Fix:** Define credential criteria, bring the reviewer (or reviewer input) in at research/design stage as well as pre-launch, and state what happens if the reviewer and the AI panel disagree.

### E. Medical Boundaries

14. **Disclaimer is treated as the main control. It is not one.** §7.2 relies on "education only" wording, but the plan lists no prohibited-content list (hormone advice, supplements, treatments, "balancing hormones," fertility/pregnancy recommendations), no separate clinician sign-off for high-risk topics (PMDD, postpartum depression/psychosis, menopause treatment), and no rule against symptom-checker-style features. The pattern trackers in §6.2 can drift into de-facto health monitoring. **Fix:** Add a prohibited-content list, a clinician-review gate for named high-risk modules, and an explicit ban on diagnostic/symptom-checker functionality in v1.

15. **Crisis resources are unlocalised and untriggered.** §7.2 says crisis resources are "shown where topics touch depression, trauma, postpartum" — no resource list, no geography (US 988 vs. India vs. worldwide users — the plan claims worldwide scope in Q3 but never settles the launch market), no rule for which modules must carry them, no self-harm content protocol. **Fix:** Name the launch geography, the exact resources per market, and the module triggers; verify resources are current at launch gate.

### F. Source Standards & the Facty Gate

16. **Facty gate lacks operating rules.** §5.2 gives a tier hierarchy but no: recency/retraction check (retracted-paper screening), predatory-journal exclusion, primary-source rule (cite the study, not an article about the study), triangulation rule (how many independent sources a headline claim needs), full-text vs. abstract-only verification, WEIRD-population labelling *per claim* (not just a general §7.5 caveat), or archiving of sources (links rot; paywalled sources must be logged with enough detail to re-verify). Independence is also unclear — if the same Gemini/ChatGPT/DeepSeek pipeline generates research (§9), who is Facty and how is verification independent of generation? **Fix:** Write the Facty protocol into the plan: per-claim record (claim, primary source, year, population, effect size where relevant, evidence level, retraction check, archive reference), a named verifier separate from the generating agent, and a sampling re-check by Checky at Step 8.

17. **No gate on the dossier → app transcription.** Facty PASSes the research dossier (Step 4), Proofy gates copy at Step 6, but nothing re-verifies that numbers, %, and evidence labels survived drafting and building unchanged. Content drift between dossier and finished app is a known failure mode in this workspace. **Fix:** Add a final-content Facty check at Step 8: every number/%/effect size *in the built app* traced back to the dossier, with evidence label present — 100% of numeric claims, not a sample.

18. **Evidence labels rely on colour/emoji alone.** §5.2's 🟢🟡🔵⚪ system will fail colour-blind users and screen readers, and "⚪ Model" is the label the entire types risk rests on — if users skim past it, the guardrail fails silently. **Fix:** Labels must be text-first (words, not only colour), accessibility-checked by UXy, and user-tested for comprehension in the pilot (see Gap 10).

### G. UXy, Design & Validation Loop

19. **UXy arrives after content architecture is already decided.** §6 fixes tracks, modules and features in the plan; Step 5 then asks UXy to design journeys *within* that structure. That is UXy reviewing a pre-made architecture, not UXy at design stage in the sense of Manish's 2026-11-28 rule (design input and problem-flagging *before* the build decisions harden). **Fix:** State explicitly that §6 is a draft UXy may restructure, and add a UXy checkpoint at research synthesis (end of Step 4) before content drafting begins.

20. **No real-user testing anywhere in the loop.** Testy (Step 8) is an agent clicking links; UXy review is expert inspection. Neither tests whether actual men and women understand the evidence labels, feel stereotyped, or misread archetypes as diagnosis — the product's core risks are user-interpretation risks. **Fix:** Add a small pilot with real target users (both tracks) before launch gate, with pass/fail criteria tied to §1's success definition.

21. **Validation PASS criteria are undefined.** Step 8 requires Checky + UXy + Testy PASS but sets no thresholds: what device/browser matrix Testy covers, quiz-scoring and link checks, mobile viewports, accessibility standard (e.g. WCAG level), maximum broken-link tolerance (should be zero), or regression re-test scope after a FAIL fix. **Fix:** Write the acceptance checklist per reviewer into the plan; a FAIL fix triggers re-test of the affected module *and* a regression pass, per the every-creation rule.

22. **Launch-gate sequence conflict.** Step 9 places the expert panel + external reviewer *after* Step 8 validation, but §7.10 / Review Manager rule says nothing public goes live without panel PASS — and Proofy is placed only at Step 6. The plan does not state that panel/Proofy must re-gate the *final built* copy, nor what happens if Step 9 returns FIX after Step 8 PASS (presumably loop back — unstated). **Fix:** Make the loop-back explicit: any Step 9 FIX returns to Step 6/7 and re-runs Step 8 before launch.

### H. Privacy, Legal & Practical Gaps

23. **Sensitive-data privacy is deferred, and this is health-adjacent data.** §7.7 postpones privacy to the Design Gate, but §6.2 proposes journals and cycle/pattern trackers — intimate health data with real legal sensitivity (GDPR/CCPA health data; cycle data is legally sensitive in parts of the US). No local-only default, encryption, retention/deletion, analytics exclusion, or privacy-policy requirement is stated. **Fix:** Plan v2 must set the default now: tracker/journal data local-only by default, never sold or used for analytics, deletion supported — design may implement it, not decide whether it exists.

24. **Copyright / instrument licensing ignored.** Summarising landmark books, adapting Gottman material, and building profiles from Big Five / attachment frameworks (§5.1, §6) can involve copyrighted text and licensed instruments (several validated questionnaires may not be reproduced or scored without licence). No IP check exists in the plan. **Fix:** Add an IP/licensing check to research and content steps: no reproduced questionnaire items or book text without confirmed licence/public-domain status.

25. **Geography, budget and maintenance are absent.** The plan claims worldwide relevance but never settles launch market (drives Gaps 15, 23 and all cultural claims); contains no cost line at all (database access, external reviewer D5, hosting, sensitivity readers); and has no post-launch maintenance rule (source retractions, broken evidence links, periodic content re-review for a science product). Decisions D1–D8 also lack a *when-by* mapping — §11 says D1/D3/D6 are needed "before Build" but §12 sequences them after research while Step 5 design starts before build, leaving it ambiguous whether design can start without D1. **Fix:** Add launch-market decision, an indicative budget heading (even if figures are TBD), a maintenance/re-review cadence, and bind each decision ID to the step it blocks.

---

## WHAT THE PLAN GETS RIGHT (keep in v2)

- §5.1 Q3 / §10.1: refusing to invent types or percentages; naming this as the #1 risk unprompted.
- §5.2: tiered sources, banned sole sources, per-fact claim + source + year + evidence level, and a "What we could NOT verify" list (§5.3).
- §4 / §6: visual-first format per Manish's standing preference, with effect sizes visualised honestly (§5.1 Q4, §6.4) including the Gender Similarities Hypothesis — similarity given equal billing with difference.
- §7: no-diagnosis boundary, anti-objectification language rule (§2 #6 reframing "handling"), Western-bias caveat, sensitive-topics protocol.
- §8: correct harness order — Checky on plan → Facty on research → UXy before build → Checky + UXy + Testy on the *finished* app → launch gate, with no-parking auto-advance.
- §13: explicit statement that no research, build, percentages or counts are claimed yet.

---

## REQUIRED FIXES BEFORE RE-AUDIT (summary)

Plan v2 must, at minimum: (1) pre-register validation/rejection criteria for types and for any % [Gaps 1–3]; (2) default to dropping types if criteria unmet [Gap 2]; (3) ban type-assignment quizzes in v1 or gate them identically [Gap 5]; (4) specify the book-count protocol and confirm database access [Gaps 6–7]; (5) add prohibited medical content + clinician gate + localised crisis resources [Gaps 14–15]; (6) write the Facty operating protocol and a final-built-content Facty re-check [Gaps 16–17]; (7) set the sensitive-data privacy default [Gap 23]; (8) add real-user pilot + sensitivity readers + stereotype-harm check [Gaps 10, 20]; (9) define Step 8 PASS criteria and the Step 9 loop-back [Gaps 21–22]; (10) clarify UXy's authority over §6 and add a research-synthesis checkpoint [Gap 19].

**Next step:** Planner revises plan → Checky re-audit of v2. Research (Step 4) does **not** start on Plan v1.

*— Checky, audit only. No research done, nothing built.*
