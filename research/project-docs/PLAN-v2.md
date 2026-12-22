# PLAN v2 — Women's Psychology App

**Project:** Deep-research-based app on women's psychology
**Owner / Requester:** Manish Shukla (Malik)
**Date Created:** 2026-12-01 (v1) · **v2 Date:** 2026-12-01
**Supersedes:** `~/workspace/womens-psychology-app/PLAN.md` (Plan v1)
**Audit addressed:** `~/workspace/womens-psychology-app/CHECKY-AUDIT-PLAN.md` — Verdict FIX, 25 gaps
**Status:** PLAN v2 ONLY — No build started. Research dossier status: see §5.0.
**Harness Status:** Awaiting Checky re-audit of this v2 (Gate 1 re-run). Research execution beyond the existing draft dossier does NOT start, and the draft dossier is NOT approved content, until Checky PASSes v2.

> This document is the PLAN under Manish's Harness Plan-First Rule (2026-11-27). No execution without: Plan → Checky Audit → Gaps Fixed → Research → Design (UXy) → Build → Checky + UXy + Testy PASS.
>
> **How v2 differs from v1:** v1 stated guardrails as intentions. v2 converts every Checky-required guardrail into (a) a testable criterion with a numeric or binary pass/fail, (b) a named owner, and (c) a hard stop (HS-#) that blocks a named step until the criterion is met. Intentions alone do not satisfy any criterion in v2.

---

## 0. Hard Stops Index (binding throughout this plan)

| ID | Hard Stop | Blocks | Owner of release |
|---|---|---|---|
| HS-1 | No typology / type content ships unless ALL Gap-1 validation criteria (§5.3.1) are met and logged | Step 6 (content drafting) for any type content; Step 10 (launch) if type content present | Facty (evidence) + Checky (audit of log) |
| HS-2 | No percentage ships in any form unless the % Card Rule (§5.3.2) is fully satisfied on that same card | Step 6, Step 7, Step 10 | Facty |
| HS-3 | No "which type are you?" / type-assignment quiz, result, score, or shareable type badge in v1 — absolute ban, no exception route in v1 | Step 6, Step 7 | Coordinator; Testy verifies absence |
| HS-4 | No prohibited medical content (§7.4 list) and no diagnostic / symptom-checker feature in v1 | Step 6, Step 7, Step 10 | Clinician reviewer (content) + Testy (feature absence) |
| HS-5 | Named high-risk modules (§7.5) do not launch without clinician sign-off recorded per module | Step 10 | Clinician reviewer |
| HS-6 | Launch geography (D9) undecided → crisis-resource, abuse-resource, and privacy-legal content cannot be finalised | Step 6 (those modules), Step 10 | Manish (decision); Coordinator (recording) |
| HS-7 | Tracker / journal data is local-only by default (§7.8). Any change to this default requires a new Checky audit + Manish's written approval | Step 7 | Checky + Manish |
| HS-8 | Facty has not re-verified 100% of numeric claims in the BUILT app (§5.5.4) → no launch | Step 10 | Facty; Checky samples the re-check |
| HS-9 | Real-user pilot (§9) FAIL or not run → no launch | Step 10 | Coordinator (pilot); Checky (verdict on results) |
| HS-10 | External psychology reviewer (§7.6) has not reviewed at research-synthesis AND pre-launch stages, or an unresolved reviewer-vs-panel disagreement exists on safety/accuracy → no launch | Step 5 checkpoint, Step 10 | External reviewer; Manish resolves deadlock only by removing/quarantining the disputed content (§7.6.3) |
| HS-11 | Any Step 9 (panel / external review) FIX returns work to Step 6/7 and Step 8 must be fully re-run before launch (§8, Step 9) | Step 10 | Checky |
| HS-12 | Database access for the bibliometric protocol (§5.1.2) unconfirmed → book/paper counts may not be published; research may proceed on other questions with the count marked BLOCKED | Step 4 deliverable, Step 6 | Coordinator; Facty (method check) |
| HS-13 | No copyrighted questionnaire items, instrument scoring, or book text reproduced without a documented licence / public-domain record (§7.9) | Step 6, Step 7 | Proofy (log) + Coordinator |
| HS-14 | Age scope is adults 18+ only in v1 (§3.3). Including minors requires a new plan version, safeguarding design, and Checky re-audit | Step 5, Step 6, Step 7 | Manish (decision) + Checky |

---

## 1. Vision & Purpose

Build a trustworthy, visual-first, research-backed app that helps people understand women's psychology — without stereotyping, without pop-psychology myths, and without medical diagnosis.

The app should answer, with evidence:
- What does science actually know about women's psychology?
- How is it studied, at what levels, and in how many books / sources?
- Are there useful categories / patterns — and what are their limits? (Default answer structure in v2: life-stage + dimensional traits, NOT types — see §5.3.)
- What should men understand better? What should women understand about themselves?
- Where do men and women differ psychologically — and where are they far more similar than different?
- What are the real challenges (biological, social, cultural, life-stage) that shape women's mental experience?

**Success definition (now measurable — tested in the pilot, §9):** A user finishes a module and can say "I understand this better, I know what is evidence vs. opinion, and I know what NOT to generalise." Pilot pass/fail criteria for this definition are defined in §9.2; the definition is not treated as met by assertion.

---

## 2. User's Exact Asks — Coverage Map

| # | Manish's Ask | Where Covered in This Plan |
|---|---|---|
| 1 | Deep research on women's psychology | Phase 1 — Research Plan (§5) |
| 2 | How many books written on it | Research Q1 (§5.1) — count ONLY under the pre-registered bibliometric protocol (§5.1.1) |
| 3 | At how many levels can it be defined | Research Q2 (§5.2) — levels model must be tested against ≥2 authoritative structures (§5.2.1) |
| 4 | Categorisation into ~6–7 types | Research Q3 (§5.3) — searched against pre-registered validation criteria (§5.3.1). **Default if criteria unmet: types are DROPPED; the app uses a life-stage + trait (dimensional) framework. Archetypes are NOT an equal-standing fallback (see §5.3.3).** |
| 5 | What % of women worldwide belong to each type | Research Q3 + % Card Rule (§5.3.2) — a % is shown ONLY if it carries, on the same card: representative sample basis, population, country/region, year, and sample size; "worldwide/global" wording additionally requires cross-cultural replication. Otherwise the card prints: **"no reliable global % exists"** — per claim, not once globally. **Never invented.** |
| 6 | How to handle / understand women better | Content Track A — For Men (§6.1) — reframed as communication & empathy, not "handling"; abuse-distinction rule applies (§7.3) |
| 7 | What men must know | Content Track A (§6.1) |
| 8 | What women need to know about themselves | Content Track B — For Women (§6.2) |
| 9 | Challenges with women's psychology | Content Track C (§6.3) — life stages, hormonal, societal, mental-health burden, bias in research itself |
| 10 | How men and women are different psychologically | Content Track D (§6.4) — Gender Similarities Hypothesis vs. difference findings, effect sizes shown |

---

## 3. Target Users

### 3.1 Segments — DECISION D1 (blocks Step 5, see §11)

Proposed segments:

- **Primary A — Men (partners, colleagues, managers, fathers, sons):** want to understand, communicate, and support better.
- **Primary B — Women (self-understanding):** want evidence-based insight into their own patterns, cycles, life stages, strengths.
- **Secondary C — Couples / Families:** shared modules, conversation prompts.
- **Secondary D — Professionals (coaches, HR, educators, creators):** use as reference / teaching aid — *not* as clinical tool.

**Recommendation (unchanged):** Build for **Both (A + B)** from start, with two personalised entry paths in the same app, plus a shared "Together" section. Single-audience build risks sounding one-sided and stereotyping.

### 3.2 Language at launch
English first, with Hinglish-friendly simple explanations. Hindi version is decision D7 (§11).

### 3.3 Age scope — NEW in v2 (Gap 12, HS-14)
- **v1 of the app is for adults 18+ only.** This is stated on the home screen and in onboarding.
- Content about puberty is written *for adults* (parents, educators, adults reflecting on development), not addressed to minors.
- No account, tracker, or journal feature is offered to minors in v1; no minor-directed marketing.
- Including users under 18 requires: a new plan version, a safeguarding design (age-appropriate gating, content tiering, safeguarding owner named), and a fresh Checky audit. It is not a design-stage tweak.

---

## 4. App Format

Per Manish's standing preference (2026-11-28): **Visual-first, not plain text documents.**

- **Format:** Web app — separate linked HTML page per module, like his study-material format
- **Visuals:** Inline SVG / CSS visuals for *every* concept — no cap on number of visuals: timelines (life stages), cycle diagrams, brain / hormone charts, comparison sliders (similarity vs difference), category cards (life-stage / trait cards — not type cards, unless HS-1 is released)
- **Structure (DRAFT — UXy may restructure, §6 preamble):** Home → Learning Paths (For Him / For Her / Together) → Modules → Quizzes / Reflections / Scenarios
- **Tone:** Warm, respectful, non-judgemental, evidence-labelled (text-first labels, §5.5.5)
- **Platform decision deferred:** Web app first; native / PWA wrapper is decision D8, decided at Design Gate after UXy input, and D8 blocks Step 7 (§11)
- **Name / Branding:** Decision D2 (§11). Must NOT be reductive or objectifying. D2 blocks Step 7.

---

## 5. Phase 1 — Deep Research Plan

### 5.0 Status of the existing research dossier — NEW in v2

A deep-research dossier already exists at:
`~/workspace/research_notes/womens-psychology-app-research-20261201-2015/report.md`

**Its status in v2 is: DRAFT INPUT — NOT APPROVED CONTENT.**
- It must pass the Facty Operating Protocol (§5.5) in full — per-claim records, primary-source rule, retraction screening, triangulation, WEIRD labelling per claim, archiving — before ANY claim from it enters app content.
- Any claim in the dossier that lacks a complete §5.5.1 record is treated as unverified and is quarantined (listed in the "What we could NOT verify" list, §5.6), not silently carried forward.
- Its headline direction (no validated 6–7 typology found; dimensional frameworks instead) is consistent with the §5.3 default, but that direction itself must be Facty-verified under §5.5 before the §5.3 default is confirmed as the research outcome.
- Owner: Facty (verification) · Coordinator (quarantine log) · Hard stop: HS-8 applies to anything drawn from it that reaches the built app.

### 5.1 Research Q1 — Scale of the field, under a pre-registered bibliometric protocol (Gaps 6, 7, 8)

#### 5.1.1 Counting protocol — fixed BEFORE counting (Gap 6)
The count is reproducible only if all of the following are logged before any number is produced. The log (template in Appendix C) is part of the research deliverable; a count without a complete log may not be published (HS-12 applies by analogy: unpublished until protocol-complete).

1. **Definition of "a book on women's psychology":** a distinct work whose primary subject is the psychology of women / psychology of gender as applied to women, identified by EITHER:
   - Library of Congress Subject Headings from this closed list (exact strings logged in the protocol log): "Women — Psychology", "Feminist psychology", "Psychology of women" (and any additional heading may be added ONLY before counting starts, with the addition dated and logged), OR
   - Classification as a textbook / handbook / scholarly monograph on that subject by APA Books, Routledge, Cambridge University Press, or Oxford University Press catalogues.
   - **Excluded:** general self-help / dating / pop-psychology titles without a scholarly publisher or subject heading above; fiction; biographies; books where women are an incidental chapter topic. Borderline cases are decided by the Coordinator against this definition and each decision is logged with a one-line reason.
2. **Unit = distinct work, not edition, not copy:** deduplication by OCLC work cluster / ISBN family. New editions of the same work count once. Translations count as the same work. Reprints count once.
3. **Languages:** English-language cataloguing records counted in the headline figure; other languages reported separately if the catalogue supports it, never silently merged.
4. **Date range:** all years up to the snapshot date; counts also broken out by decade.
5. **Snapshot date:** a single named date on which all catalogue searches are run; the date is printed wherever a count is printed.
6. **Search strings / headings:** every query string and heading used is copied verbatim into the protocol log, per database.
7. **Peer-reviewed papers:** counted separately from books, by decade, and NEVER added to the book count. Databases used are named per count.
8. **Reporting format:** a range with method ("between X and Y distinct works under protocol P, snapshot [date]"), never a single fake-exact number. If databases disagree by more than an order of magnitude, the deliverable reports the disagreement and the reason, and no headline count is published.

**Testable criterion:** an independent person, given only the protocol log, can re-run the searches and land within the reported range. Facty checks this by re-running at least two of the logged searches (§5.1.2).
**Owner:** Research lead (counting) · Facty (protocol + reproduction check)

#### 5.1.2 Database access and source limits (Gap 7, HS-12)
- **Before Step 4 counting begins**, the Coordinator confirms in writing (in the protocol log) which of these are actually accessible: WorldCat, Google Books, Library of Congress, PsycINFO.
- **PsycINFO is paywalled.** If no access route is confirmed, PsycINFO is removed from the method and that removal is stated in the deliverable. Assuming access is a protocol failure.
- **PubMed limit, stated in the deliverable and in any app content using its counts:** PubMed under-represents psychology (it is a biomedical index); PubMed counts may not be presented beside book counts as if comparable, and may not be described as "papers on women's psychology" without the qualifier "indexed in PubMed (biomedical coverage)".
- **Method sanity-check:** Facty (or an external librarian / bibliometric reviewer if Manish approves under D10) reviews the §5.1.1 protocol itself BEFORE counting, not only the final number. Protocol review outcome (PASS / FIX) is logged; counting does not start on a FIX.
**Owner:** Coordinator (access confirmation) · Facty (method check)

#### 5.1.3 Landmark books list — selection criteria (Gap 8)
The curated list (target 25–30 works) uses ALL of these rules:
1. **Inclusion requires at least two of:** (a) high citation in peer-reviewed literature or textbooks, (b) documented influence on the field (e.g. founded a framework, journal, or APA division direction), (c) current or historical use in university curricula (syllabi / textbook references).
2. **Every entry carries:** author, year, one-line contribution, and an evidence-status note (mainstream / historical / contested).
3. **Every contested title** (e.g. pop-neuroscience works) carries a credibility note AND at least one named critique source (peer-reviewed review or academic critique). A contested title with no critique source is either removed or labelled "contested — critique not yet sourced" and may not be presented as evidence.
4. **Balance rule:** the list must include works critical of sex-difference claims (e.g. fine-grained critiques of neurosexism) alongside difference-finding works; a list in which contested difference claims appear without their critics fails this rule.
5. **Decider:** Coordinator proposes; Facty verifies citations/critique sources; disagreements are resolved in favour of adding the critique, not removing the note.
**Owner:** Coordinator · Facty (verification)

### 5.2 Research Q2 — Levels of definition (Gap 9)

Candidate levels carried over from v1 as a HYPOTHESIS to be tested, not as a finding:
1. Biological / Neuroendocrine
2. Cognitive
3. Emotional & Stress Response
4. Developmental / Life-Stage
5. Relational / Social
6. Cultural / Societal
7. Clinical / Wellbeing (information only, no diagnosis)

#### 5.2.1 Anchoring test (Gap 9)
- Research must compare this 7-level scheme against **at least two authoritative structures**, e.g. (a) the APA Handbook of the Psychology of Women organisation, and (b) at least one current university textbook structure (e.g. Matlin, *The Psychology of Women*; or Hyde, *Half the Human Experience*).
- Deliverable includes a **divergence table**: for each candidate level — kept / merged / split / renamed / dropped — with the authoritative source(s) behind the decision. Overlaps named in the audit (Biological vs Developmental vs Clinical; Emotional vs Relational) must each be explicitly resolved in the table, not left overlapping silently.
- The final levels model is labelled in the app with the same evidence-label system as all other content (§5.5.5), including the label "Organising model — based on [sources]" where it is a synthesis rather than a single source's structure.
**Testable criterion:** divergence table exists, covers all 7 candidate levels, and cites ≥2 authoritative structures. Absence = research deliverable incomplete.
**Owner:** Research lead · Facty (source check on the two structures)

### 5.3 Research Q3 — Categorisation: validation criteria, % rule, and the default (Gaps 1, 2, 3, 4, 5)

#### 5.3.1 Pre-registered validation criteria for ANY "type system" (Gap 1, HS-1)
A framework may be presented in the app as a *validated typology* ONLY if it meets **ALL** of the following. Criteria are fixed here, before further research; they may not be loosened after results are seen without a new plan version and a fresh Checky audit.

1. **Peer-reviewed primary source:** the typology is defined in a peer-reviewed journal article or academic handbook chapter (not a trade book alone, not a website, not a blog).
2. **Named instrument / framework:** there is a named, published measurement instrument or formal framework with stated classification rules (not just descriptive labels).
3. **Psychometric standard:** published reliability (e.g. internal consistency and/or test–retest) and validity evidence for the classification itself.
4. **Independent replication:** the classification has been replicated or validated by a research group independent of its originators.
5. **Defined population:** the population(s) in which it was validated are named (age, country/culture, sampling method); claims in the app are limited to those populations unless §5.3.2's cross-cultural rule is also met.
6. **Categorical, not dimensional:** the source itself treats the categories as types. A dimensional framework (e.g. Big Five traits, attachment anxiety/avoidance dimensions) may NOT be re-cut into "types" by the app and presented as the source's typology.

**Rejection rule:** failure of any one criterion = the framework is rejected as a validated typology. The rejection, and which criterion failed, is recorded in the research deliverable. Rejected frameworks may be discussed ONLY in a "popular ideas and what the evidence says" / media-literacy context, labelled as not validated.
**Owner:** Facty (criterion-by-criterion log) · Checky (audits the log at Step 8 sampling, §5.5.3)

#### 5.3.2 The % Card Rule (Gap 3, HS-2)
A percentage may appear in the app ONLY on a card (screen element) that carries ALL of the following **on that same card**, in text (not behind a tap, not only in a footnote, not only in the dossier):
1. The % figure itself.
2. **Population:** who was studied (e.g. "adult women in the United States"), stated in words.
3. **Country / region** of the sample.
4. **Year** of the data (publication year and, if different, data-collection years).
5. **Sample size (N).**
6. **Representative-sample basis:** the sampling must be representative (probability / nationally representative sample, or a meta-analysis of such samples). Convenience, student, clinic, app-user, or self-selected samples do NOT support a population %.
7. **Source:** primary source citation (§5.5.2).

Additional wording rules:
- **"Worldwide / global" wording** is permitted ONLY if the figure rests on cross-cultural replication: data from ≥3 countries across ≥2 world regions, or a WHO / multi-country study designed for global estimation. Otherwise the card names the actual population studied and no global wording is used anywhere in that module.
- If any element above is missing, the card must instead print: **"no reliable global % exists"** (for a global claim) or "no reliable % exists for [population]" (for a narrower claim). This substitution is **per claim**: each unsupported % gets its own statement; one disclaimer elsewhere in the app does not cover it.
- Percentages from a dimensional framework that does not define types (see §5.3.1 criterion 6) may not be presented as "% of women who are type X" under any wording.

**Testable criterion (Testy + Facty at Step 8):** every % in the built app is extracted into a list; each entry is checked against the 7 elements above. One incomplete card = Step 8 FAIL.
**Owner:** Facty (content) · Testy (extraction check)

#### 5.3.3 The default if no validated typology is found (Gap 2) — TYPES DROPPED
- **Default (pre-committed):** if no framework passes §5.3.1 — which the draft dossier (§5.0) indicates is the likely outcome — **types are DROPPED.** The app's organising framework is instead:
  - **Life-stage framework** (puberty → adulthood → pregnancy/postpartum where relevant → perimenopause/menopause → ageing), plus
  - **Dimensional trait framework** (Big Five dimensions, attachment dimensions, temperament dimensions — presented as continua with distributions and overlap, never as boxes).
- **Archetypes are NOT a fallback of equal standing.** They are not Plan B. An archetype / profile system may be introduced ONLY by an explicit exception requiring ALL of: (a) Manish's recorded written decision after seeing the Facty-verified research finding, (b) the archetype protocol in §5.3.4 completed in full, (c) external reviewer approval (§7.6), and (d) Checky re-audit of the exception. The exception is recorded in the decision log (§11) with date and rationale. Silence, enthusiasm, or user demand does not constitute the exception.
- Decision D6 in §11 is reframed accordingly: it is no longer a three-way choice of equal options; it records either "default accepted (types dropped)" or "exception requested" (which then triggers the exception route above and blocks only type content, not the rest of the app).

#### 5.3.4 Archetype protocol — ONLY if the §5.3.3 exception is granted (Gap 4)
If, and only if, an exception is granted:
1. **Inputs:** archetypes/profiles may be constructed ONLY from Facty-passed findings (§5.5). Every element of every profile traces to a §5.5.1 record. No element may be added for narrative completeness, symmetry, or to reach a target number (including 6–7).
2. **Construction log:** who constructed each profile, from which verified inputs, on what date — published internally with the content files and auditable by Checky.
3. **No new science:** combinations of attachment + Big Five + life-stage may be presented ONLY as an illustrative teaching model. Copy may not state or imply that the combination is a classification used or endorsed by psychology as a field.
4. **Review:** all archetype labels and copy pass Proofy AND the external reviewer (§7.6) before build.
5. **Comprehension test (binding):** in the pilot (§9), ≥80% of pilot users who see archetype content must, when asked, correctly identify it as "a teaching model, not a scientific classification or diagnosis." Below 80% = archetype content is removed or rewritten and re-piloted; it does not launch on a promise to "label it harder" without a re-test.
6. **No assignment mechanics:** HS-3 still applies in full — no quiz, result, badge, or "your archetype is…" output, even under an exception.
**Owner:** Coordinator (construction log) · Proofy + External reviewer (labels) · Checky (audit)

#### 5.3.5 Quiz ban (Gap 5, HS-3)
- **Banned in v1, without exception:** "which type are you?" quizzes; any quiz whose output assigns a user to a type, archetype, profile, or category of woman; type results pages; shareable type badges / cards; storing a user's "type" in a profile.
- **Permitted:** learning-check quizzes (questions about module content, scored right/wrong against the content, output = score + explanation + evidence label); reflection prompts with no scored output; scenario exercises whose output is a set of plausible readings, never a label for the user or for another person.
- **Testable criterion:** Testy's Step 8 checklist (§10) includes a feature-absence check: no assignment mechanic exists anywhere in the built app. Presence of one = Step 8 FAIL regardless of other results.

### 5.4 Research Q4–Q6 (carried from v1, with §5.5 applying to all claims)

**Q4 — Differences vs. Similarities (Men vs Women):**
- Hyde's Gender Similarities Hypothesis, meta-analyses, effect sizes (Cohen's d) visualised — small / medium / large shown honestly.
- Areas: cognition, emotion expression, aggression, sexuality, leadership, mental health prevalence, communication.
- Every effect size carries its §5.5.1 record; every comparison visual must show overlap/distribution, not only two mean bars, unless the source itself only supports the simpler display — in which case the limitation is captioned.

**Q5 — Challenges:**
- Research bias (historically male subjects), hormonal life transitions, postpartum, PMDD/PMS evidence, societal double-binds, safety & trauma statistics (sourced, sensitive handling under §7.3 and §7.5), workplace / caregiving load, body image pressures.

**Q6 — Practical understanding:**
- Evidence-based communication, empathy, conflict, support during cycle / pregnancy / menopause — sourced from relationship science (e.g. Gottman research, summarised in our own words subject to §7.9), not dating-coach opinion. Abuse-distinction rule (§7.3) applies to all Q6 material.

### 5.5 Source Hierarchy & Facty Operating Protocol (Gaps 16, 17, 18)

#### 5.5.0 Source hierarchy (from v1, retained)
- **Tier 1:** Peer-reviewed meta-analyses, APA / WHO / NIH, university textbooks
- **Tier 2:** Respected academic books, university course material
- **Tier 3:** Reputable journalism / expert interviews — used only for context, labelled as such
- **Banned as sole source:** Pop-psychology bestsellers, social-media influencers, dating-coach content, AI-generated summaries without primary source

#### 5.5.1 Per-claim record (Gap 16) — mandatory for every factual claim
Every claim entering the dossier or the app carries a record with ALL fields:
`Claim (exact wording) · Primary source (authors, title, journal/publisher, year, DOI/ISBN or stable identifier) · Population studied · Country/region · Year(s) of data · Sample size (N) where numeric · Effect size / statistic where relevant · Evidence level (§5.5.5) · WEIRD / population-limit label (§5.5.2) · Retraction check result + date (§5.5.2) · Archive reference (§5.5.2) · Verifier initials + date`
A claim with any missing field is UNVERIFIED and may not enter app content.

#### 5.5.2 Operating rules (Gap 16)
1. **Primary-source rule:** cite the study / handbook itself, never an article, post, or summary *about* the study. If the primary source cannot be obtained, the claim is downgraded to UNVERIFIED (abstract-only or secondary-only status is recorded; see rule 4).
2. **Retraction & correction check:** every journal source is screened (publisher page / Retraction Watch / PubMed notice) for retraction, expression of concern, or major correction. Result and date are recorded per claim. A retracted source may not support a claim, except in content *about* the retraction.
3. **Predatory-journal exclusion:** journals on standard predatory-publisher watch criteria, or journals with no identifiable peer-review process, are Tier-banned: they cannot be a sole or primary source.
4. **Full-text vs abstract:** verification is against full text where obtainable. Abstract-only verification is flagged in the record, and a headline claim (any claim shown as a module headline, card title, or % figure) may NOT rest on abstract-only verification.
5. **Triangulation:** a headline claim requires ≥2 independent sources (independent = different research groups / datasets, not two write-ups of one study), at least one of them Tier 1. Non-headline supporting claims require ≥1 Tier 1 or Tier 2 primary source.
6. **Recency:** for fast-moving topics (prevalence, treatment-adjacent information, digital/social effects), the verifier records the newest source found and flags any claim whose newest supporting source is >10 years old for explicit Coordinator review before use.
7. **WEIRD / population labelling PER CLAIM:** every claim record states the population actually studied (including WEIRD status where applicable). The app surfaces this as part of the card's population line (§5.3.2 for %; for non-% claims, a "studied in: …" line). A single general caveat in §7 does NOT satisfy this rule.
8. **Archiving:** every source is archived at verification time — stable identifier (DOI/ISBN) plus either a saved copy reference or an archived-URL reference, logged in the claim record, sufficient for a later verifier to re-check the claim even if the live link rots or the source is paywalled.
9. **Independence of verification:** the agent/researcher who GENERATED a claim may not be its Facty verifier. Facty verification is performed by a named verifier operating in a separate session/role from the generating research pipeline (Gemini / ChatGPT / DeepSeek generation per §9 team table). The verifier's identity/role is recorded per claim cluster. Self-verified claims are treated as UNVERIFIED.

#### 5.5.3 Checky sampling re-check (Gap 16)
At Step 8, Checky independently re-verifies a random sample of ≥20% of the built app's factual claims (minimum 20 claims if the app carries ≥20) against their §5.5.1 records and primary sources. Any fabricated, mis-cited, or record-less claim in the sample = Step 8 FAIL and the sample expands to 100% before re-audit.
**Owner:** Facty (protocol) · Checky (sampling)

#### 5.5.4 Final-built-content Facty re-check — 100% of numeric claims (Gap 17, HS-8)
Facty PASS at Step 4 covers the dossier only. It does NOT cover the app.
- At Step 8, **Facty re-verifies 100% — not a sample — of numeric claims in the BUILT app**: every %, count, effect size, prevalence rate, date, and N.
- Each built-app number is traced to its dossier §5.5.1 record; wording, rounding, population line, and evidence label must match the record. Any number present in the app but absent from, or differing from, the dossier record = Step 8 FAIL for that module until corrected and re-checked.
- Non-numeric factual claims in the built app are checked by Checky's §5.5.3 sample.
- This re-check is performed on the final build candidate, after Step 9 loop-backs (§8) — i.e. if Step 9 changes any number, the changed modules are re-checked at 100% for their numeric claims before launch.
**Owner:** Facty · Coordinator (build freeze during re-check)

#### 5.5.5 Evidence labels — text-first (Gap 18)
Labels are **words first, colour/emoji second**. Colour or emoji alone never carries the meaning.
- **"Strong evidence"** (meta-analysis / replicated findings)
- **"Moderate or mixed evidence"**
- **"Cultural / observational insight"**
- **"Teaching model — not a scientific classification"** (for any model/archetype/levels synthesis)
Each label is rendered as full text on the card, is readable by screen readers (proper text / aria, not an image of text), and meets the accessibility standard in §10. UXy accessibility-checks the label system at design and again on the finished build. Pilot comprehension of labels is tested under §9.2 (criterion P-3).
**Owner:** UXy (design/accessibility) · Proofy (wording) · Facty (correct assignment per claim)

### 5.6 Research Deliverable
- Research Dossier (markdown + visual HTML summary) with bibliography — incorporating the §5.0 draft dossier ONLY to the extent its claims pass §5.5.
- Facty verification log (PASS / FIX per claim cluster, with §5.5.1 records).
- Bibliometric protocol log (§5.1.1, Appendix C) + Facty method-check outcome (§5.1.2).
- Levels divergence table (§5.2.1).
- Typology criterion-by-criterion log (§5.3.1) — including rejections.
- "What we could NOT verify" list — explicitly included, not hidden. Quarantined draft-dossier claims (§5.0) appear here.

---

## 6. Phase 2 — Content Architecture

> **⚠ DRAFT STATUS (Gap 19): Everything in §6 is a DRAFT input to UXy, not a decided architecture.** UXy may restructure, merge, split, rename, or drop tracks, modules, and features in §6, and UXy's restructure does not require re-approval of this plan — it is recorded as the design output at Step 5. The only elements of §6 that UXy may NOT drop are the safety/ethics requirements of §7 (they are constraints, not architecture). Additionally, a **UXy checkpoint is inserted at research synthesis (end of Step 4, §8)** — before content drafting begins — at which UXy reviews the research shape and flags architecture problems while changing them is still cheap.

### 6.1 Track A — For Men: Understanding Better
- What science says (and doesn't say) about differences
- Listening & communication — evidence-based do's / don'ts (subject to §7.3 abuse-distinction rule)
- Cycle, pregnancy, postpartum, menopause — what actually changes, how to support (subject to §7.4/§7.5 medical gates)
- Myths vs Facts interactive module
- Scenarios: "She said X — what might be happening?" — every scenario answer must present multiple plausible readings AND carry the guardrail line: **"You cannot know what she is thinking — ask, don't infer."** (Gap 11). No scenario may present a single confident mind-reading answer.

### 6.2 Track B — For Women: Knowing Yourself
- Your cycle & mind, life-stage map
- Strengths research (empathy, verbal, social cognition — with nuance and §5.5 records)
- Stress, burnout, mental load
- Self-reflection tools (journals, pattern trackers — **local-only data, §7.8; not diagnostic, HS-4; no symptom-checker behaviour, §7.4**)
- Myths internalised from culture vs. evidence

### 6.3 Track C — Challenges
- Life transitions, hormonal health (info only, §7.4), societal pressures, bias, safety, caregiving load, ageing

### 6.4 Track D — Men & Women: Similarities & Differences
- Interactive similarity scale, effect-size visualiser, honest similarity framing where data supports it (any aggregate figure, e.g. a "78%…" style claim, is a numeric claim under §5.5.4 and the % Card Rule where applicable)

### 6.5 Shared Features (proposed, draft)
- Module quizzes (**learning-check only — HS-3 ban applies**)
- Reflection prompts, couple conversation cards
- Glossary (simple definitions, "Tech, Drawn Simple" style)
- "Ask with Evidence" — every answer shows its text evidence label + source + population line

---

## 7. Ethics & Safety Guardrails (Non-Negotiable)

1. **No stereotyping as fact:** Group averages ≠ any individual woman. Stated on home screen and repeated in modules. **Measured**, not just stated: pilot criterion P-1 (§9.2) and sensitivity review (§7.2).
2. **No diagnosis / medical advice:** see the operative controls in §7.4 and §7.5 — the disclaimer in this item is supporting wording, not the control. Disclaimer text: "Education only, not medical advice — consult a qualified professional."
3. **No "handling women" framing in product:** Language is understanding / communication / respect. Copy reviewed for objectification by Proofy, and scenario/relationship copy additionally under §7.3.

### 7.2 Sensitivity review (Gap 10) — NEW
- A **sensitivity-reader panel, separate from the external psychology reviewer (§7.6)**, reviews all content before the pilot and again on any module the pilot flags.
- **Composition (minimum, testable):** ≥4 women readers; spanning ≥2 cultural backgrounds; spanning ≥2 age groups (18–34, 35–54, 55+ — at least two of the three represented); at least one reader with lived experience relevant to a high-risk module she reviews (e.g. postpartum, menopause) where that module is in scope.
- **Task:** flag stereotyping, objectification, cultural mismatch, and harmful framing, per module, in writing. Every flag is dispositioned (fixed / removed / escalated to Manish with reason) in a log; undispositioned flags block Step 10.
- **Recruitment & payment:** decision D10 (budget, §11) covers whether readers are paid; recruitment does not start until D10's sensitivity-panel line is decided. The panel requirement itself is not optional.
**Owner:** Coordinator (recruitment, log) · Proofy (disposition tracking)

### 7.3 Abuse & relationship-safety rule (Gap 11) — NEW
1. **Distinction rule:** every module teaching communication/conflict skills must explicitly distinguish ordinary conflict from coercive / abusive relationships, and must state that communication techniques are not the remedy for abuse and are not a victim's responsibility.
2. **No endangerment framing:** no content may advise a user to apply "understanding" techniques to placate, monitor, track, or manage a partner. Trackers/journals (§6.2) may not be framed or designed for use ON another person (no partner-monitoring use case in copy, examples, or marketing).
3. **Misuse review:** all scenario and Track A content receives a trauma-informed review pass (by the clinician reviewer or a reviewer with trauma expertise under §7.6) specifically asking: "could this be repurposed for manipulation or surveillance of a partner?" Findings are logged; flagged items are rewritten or removed before build.
4. **Resources:** modules touching relationship conflict carry the localised help resources defined in §7.5.2 for the launch geography (D9 / HS-6).
5. **Mind-reading guardrail:** §6.1's "ask, don't infer" line is mandatory on every scenario answer.
**Owner:** Clinician/trauma reviewer (review) · Proofy (copy) · Coordinator (log)

### 7.4 Prohibited medical content & feature bans (Gap 14, HS-4) — NEW
The "education only" disclaimer is NOT the control. The controls are:
1. **Prohibited content list — the app must NOT contain:**
   - Hormone advice of any kind (including "balancing hormones", hormone testing recommendations, or interpreting hormone levels)
   - Supplement, medication, or treatment recommendations (including for PMS/PMDD, menopause, fertility, pregnancy, postpartum conditions)
   - Fertility or pregnancy recommendations beyond "consult a qualified professional"
   - Diagnostic criteria presented as a self-test ("do you have…?" checklists scored toward a condition)
   - Personalised health predictions or risk scores
2. **Feature bans in v1:** no symptom checker; no diagnostic quiz; no feature that takes symptoms as input and returns a condition, likelihood, or recommendation as output. Pattern trackers (§6.2) record user-entered observations and display the user's own entries back (charts/timeline) with NO interpretation, diagnosis, or recommendation attached.
3. **Testable criterion:** Testy's Step 8 checklist includes a prohibited-content search (term/feature list derived from this section) across the built app; any hit = Step 8 FAIL. Proofy runs the same search on copy at Step 6.
**Owner:** Proofy (Step 6) · Testy (Step 8) · Clinician reviewer (borderline calls — clinician's call prevails)

### 7.5 Crisis resources & high-risk modules (Gaps 14, 15; HS-5, HS-6) — NEW

#### 7.5.1 Clinician-review gate
The following are **named high-risk modules**. Each requires recorded clinician sign-off (per module, named clinician, date) before launch (HS-5): PMDD/PMS · postpartum depression & postpartum psychosis · menopause (information content) · depression & anxiety prevalence content · trauma / sexual-violence content · self-harm-adjacent content if any module touches it.
- "Clinician" = a licensed medical or clinical-psychology professional (criteria in §7.6.1 applied, with clinical licence). The external psychology reviewer may fill this role only if clinically licensed; otherwise a separate clinician is engaged under D5/D10.
- Sign-off covers: factual accuracy, prohibited-content compliance (§7.4), and resource placement (§7.5.2). Absence of sign-off for any in-scope high-risk module = that module is removed from the launch build (the rest of the app may launch without it, if all other gates pass).

#### 7.5.2 Crisis resources — localised, triggered, verified
1. **Launch geography first:** decision D9 (§11) names the launch market(s). Resource lists are built per launch market. Until D9 is decided, HS-6 blocks finalisation of these modules and launch.
2. **Default resource set (to be confirmed against D9; verified current at launch, rule 4):**
   - **United States:** 988 Suicide and Crisis Lifeline (call/text 988); National Domestic Violence Hotline (1-800-799-7233 / thehotline.org); Postpartum Support International Helpline (1-800-944-4773).
   - **India:** Tele-MANAS (14416); iCall (9152987821); AASRA (9820466726) — each re-verified at launch gate before use.
   - **International fallback (any market):** findahelpline / IASP crisis-centre directory link, plus a line advising users to contact local emergency services in immediate danger.
   - Resource names/numbers above are **placeholders pending launch-gate verification** (rule 4) — they are recorded here so the plan names exact resources per Checky Gap 15, and they may not be copied into the app without the rule-4 check.
3. **Trigger rule — these modules MUST carry the relevant resources on the same screen (not behind a menu):** any module touching depression, self-harm, trauma/sexual violence, postpartum mental health, or abusive relationships. Testy verifies presence per module at Step 8 against this trigger list.
4. **Currency verification:** within 30 days before launch, the Coordinator verifies every listed resource (official site check: number active, service operating) and logs date + source. Stale (>30 days) verification = Step 10 blocked until re-verified. The same re-verification runs at every maintenance review (§12.3).
**Owner:** Coordinator (list + verification log) · Clinician reviewer (placement) · Testy (trigger check)

### 7.6 External expert review (Gap 13, HS-10) — REVISED
1. **Credential criteria (§7.6.1):** the external psychology reviewer must have (a) a PhD/PsyD in psychology OR a current clinical/counselling psychology licence, (b) demonstrable expertise in psychology of women / gender psychology (publications, university post, or clinical specialisation), and (c) verifiable identity — credentials checked by the Coordinator against the issuing body's public register or the reviewer's institutional profile, with the check logged (register/profile, date). "Credential checked" without that log does not satisfy this section.
2. **Timing — three touchpoints, not one:** (i) **research synthesis** (end of Step 4 — reviews typology/levels conclusions and high-risk topic framing), (ii) **design/content outline** (Step 5/6 boundary — reviews architecture for structural stereotype/medical-boundary problems), (iii) **pre-launch** (Step 9 — reviews final built content). Reviewer input at (i)/(ii) is the fix for "too late" — structural findings land before the build hardens.
3. **Disagreement rule (§7.6.3):** if the external reviewer and the AI expert panel (Review Manager) disagree on a safety or accuracy matter, **the external reviewer's position prevails** and the content is changed or removed. If Manish wishes to override the external reviewer, the disputed content is quarantined (removed from the launch build) unless Manish records a written override accepting the risk — and no override is permitted on §7.4 prohibited content or §7.5 crisis-resource requirements. Unresolved disagreement = HS-10 blocks launch.
4. **Perspective limit:** one reviewer is one perspective. The sensitivity panel (§7.2) is the compensating control for cultural/lived-experience breadth; the two are not interchangeable and neither substitutes for the other.
5. **Engagement & payment:** decision D5/D10 (§11). Reviewer engagement must be confirmed before the Step 4 synthesis checkpoint can complete (touchpoint i) — i.e. **D5 blocks the end of Step 4**, not only launch (see §11 binding table).
**Owner:** Coordinator (sourcing, credential log) · Manish (D5/D10 approval)

### 7.7 Cultural sensitivity (from v1, strengthened)
Research is largely Western — stated in the app, AND enforced per claim via §5.5.2 rule 7 (population line per claim). Cross-cultural findings included where available; Western norms never presented as universal. "Worldwide" wording is governed by §5.3.2.

### 7.8 Privacy — default SET NOW, not deferred (Gap 23, HS-7)
Design implements this default; it does not decide whether it exists.
1. **Local-only by default:** journal, reflection, cycle/pattern-tracker data is stored **on the user's device only**. No server upload, no account requirement for these features in v1.
2. **Never sold, never shared, never used for analytics or advertising.** No analytics SDK / tracker runs on journal/tracker screens.
3. **Deletion & export:** users can delete all local data in ≤3 taps from within the feature, and export their own entries. Testy verifies both at Step 8.
4. **No partner access by design:** no sharing link, export-to-partner, or remote-view feature for tracker/journal data in v1 (links to §7.3 misuse rule).
5. **Privacy policy:** a plain-language privacy policy stating points 1–4 is published before launch; Proofy gates its copy; the policy must match the built behaviour (Testy verifies the data-flow claims: e.g. features work fully in airplane mode / offline).
6. **Legal note:** because this is health-adjacent data, the launch-geography decision (D9) triggers a Coordinator check of that market's applicable requirements (e.g. GDPR/CCPA-class obligations, US state health-data laws) recorded in the launch checklist. The local-only default is the primary mitigation and may not be weakened to satisfy a business preference without HS-7's re-audit route.
**Owner:** Coordinator (policy + legal check) · Testy (offline/deletion verification) · UXy (deletion/export UX)

### 7.9 Copyright & instrument licensing (Gap 24, HS-13) — NEW
1. **No reproduced questionnaire items or scoring** from any validated instrument (Big Five inventories, attachment scales, Gottman materials, screening tools, etc.) unless a licence permitting that exact use is documented in an IP log (instrument, rights holder, licence type, date checked). Public availability of a PDF is NOT a licence.
2. **No book text reproduction** beyond brief, attributed quotation within fair-use/fair-dealing limits; landmark works (§5.1.3) are summarised in our own words. Gottman and other branded frameworks are described, not adapted into worksheets/exercises, without a documented licence.
3. **IP check is a step, not an afterthought:** Proofy maintains the IP log during Step 6; Checky audits the log at Step 8 (every instrument/framework named in the app must have a log entry: licence / public-domain / own-words-summary-only).
4. Any item whose status cannot be confirmed is treated as unlicensed and is removed or rewritten as an own-words summary with no items/exercises.
**Owner:** Proofy (IP log) · Coordinator · Checky (Step 8 audit)

### 7.10 Review Manager Rule (from v1, sequenced in §8/Step 9)
Nothing public goes live without expert-panel PASS (Claude Opus first, then Gemini, ChatGPT, DeepSeek via 1minAI) + audit — applied to the FINAL built copy, with the loop-back in HS-11.

### 7.11 Gender inclusivity note (from v1)
Content focuses on women as per project scope, written respectfully toward all genders; no content that demeans men or women.

### 7.12 Post-launch correction mechanism (Gap 10) — NEW
- A visible "Report an error / concern" route is in the app from launch (feedback form or email), named in the launch checklist.
- Reports alleging factual error or stereotype harm are triaged by the Coordinator within 5 working days; confirmed factual errors are corrected and the correction is noted in a public changelog in the app; confirmed stereotype-harm findings go through §7.2 disposition and, if a module is implicated, that module is corrected or withdrawn pending re-review.
- The correction log is an input to every maintenance review (§12.3).
**Owner:** Coordinator

---

## 8. Harness Execution Loop (Mandatory Sequence) — REVISED (Gaps 19, 21, 22)

```
STEP 1  PLAN v2 (this document)
          ↓
STEP 2  CHECKY RE-AUDIT of Plan v2 (all 25 gaps, Appendix A)
        - Output: PASS or FIX list. Research does not (re)start on v1.
          ↓
STEP 3  GAP FIX (if FIX) — Plan updated, Checky re-verifies PASS
          ↓
STEP 4  DEEP RESEARCH (Phase 1, §5)
        - Existing draft dossier (§5.0) enters ONLY as draft input;
          Facty applies §5.5 in full; unverified claims quarantined
        - Bibliometric protocol method-checked BEFORE counting (§5.1.2)
        - FACTY verifies every number / % / claim → PASS required
        - ★ UXy CHECKPOINT AT RESEARCH SYNTHESIS (Gap 19):
          UXy reviews research shape + draft §6, flags/restructures
          architecture BEFORE content drafting
        - ★ EXTERNAL REVIEWER TOUCHPOINT (i) (§7.6.2) at synthesis
          [Blocked at this point if D5/D10 undecided — see §11]
          ↓
STEP 5  DESIGN STAGE — UXy LEADS; §6 IS DRAFT INPUT (§6 preamble)
        - UXy designs journeys for Track A / B / Together; may
          restructure §6; information architecture, visual system,
          text-first evidence labels (§5.5.5), accessibility (§10)
        - Privacy default (§7.8) implemented, not debated
        - [Blocked until D1 decided — see §11]
          ↓
STEP 6  CONTENT DRAFTING
        - Modules written from verified research only
        - Proofy gates all public-facing copy + IP log (§7.9) +
          prohibited-content search (§7.4)
        - Sensitivity panel review (§7.2) of drafted content
        - ★ EXTERNAL REVIEWER TOUCHPOINT (ii) at outline stage
        - [Blocked until D3, D6 (recorded), D7 decided; crisis/abuse
          modules additionally blocked until D9 — see §11]
          ↓
STEP 7  BUILD — Visual-first web app (HTML per module, linked)
        - [Blocked until D2, D8 decided — see §11]
          ↓
STEP 8  FULL VALIDATION LOOP on the FINISHED app itself (§10):
        - Checky: content accuracy + plan compliance + §5.5.3 sample
          re-check + IP log audit → PASS/FAIL
        - Facty: 100% re-verification of numeric claims IN THE
          BUILT APP (§5.5.4, HS-8) → PASS/FAIL
        - UXy: final UX + accessibility review of finished build
          → PASS/FAIL
        - Testy: functional testing per §10 checklist — open app,
          click every module, quizzes, links, mobile, offline
          tracker behaviour, prohibited-content & quiz-ban absence
          checks → PASS/FAIL
        - ★ REAL-USER PILOT (§9) runs on the Step-8 build candidate
          → PASS/FAIL (HS-9)
        - Any FAIL → fix → re-test of the affected module AND a
          regression pass over the full §10 checklist (Gap 21)
          ↓
STEP 9  EXPERT PANEL + EXTERNAL REVIEWER (touchpoint iii) ON THE
        FINAL BUILT COPY (§7.6, §7.10)
        - Proofy re-gates the FINAL built copy (not only Step 6 copy)
        - Any FIX → LOOP BACK to Step 6/7, then Step 8 re-runs in
          full before Step 10 (HS-11). No exceptions.
          ↓
STEP 10 LAUNCH GATE — Only if Checky + UXy + Testy + Facty (built
        app) ALL PASS, pilot PASS, clinician sign-offs recorded,
        crisis resources verified ≤30 days ago, D9/D5 satisfied
        - Nothing is called "done" before this
```

**No-parking rule:** Each gate PASS auto-starts the next step immediately. Only purchases, paid launches, sends, and genuine decision points (§11) wait for Manish.

---

## 9. Real-User Pilot (Gaps 10, 18, 20; HS-9) — NEW

Testy (agent, link-clicking) and UXy (expert inspection) do NOT substitute for real users. The product's core risks are user-interpretation risks, so a pilot with real target users is a launch gate.

### 9.1 Pilot design (minimum, testable)
- **Participants:** ≥12 real users, none of them agents or team members: ≥6 women and ≥5 men (both primary tracks represented); ≥2 age groups represented; participants recruited against D1's confirmed segments.
- **Tasks:** each participant completes ≥2 modules (at least one from their track, one shared module), uses the evidence labels, and (for women participants who opt in) the reflection/tracker feature.
- **Instruments:** (a) pre/post stereotype-endorsement check — a short set of stereotype statements rated before and after module completion; (b) label/model comprehension questions; (c) scenario-interpretation questions for Track A; (d) open feedback ("did anything here feel like a stereotype / a diagnosis / medical advice?").
- **Conduct:** Coordinator runs the pilot; results (including verbatim negative feedback) are recorded in a pilot report; the report — not a summary assertion — is what Checky judges.

### 9.2 Pilot PASS / FAIL criteria (all must pass)
| ID | Criterion | PASS threshold | FAIL consequence |
|---|---|---|---|
| P-1 | **Stereotype harm** | Mean stereotype-endorsement does NOT increase post-module; AND no more than 10% of participants individually increase by >0.5 scale points (on the instrument's scale, fixed in the pilot protocol before the pilot runs) | FAIL → implicated modules rewritten, sensitivity panel re-reviews (§7.2), pilot re-run on those modules |
| P-2 | **Model comprehension** (if any model/archetype content exists) | ≥80% correctly identify model content as "teaching model, not science/diagnosis" (§5.3.4) | Archetype/model content removed or rewritten + re-pilot; does not launch on labelling promises alone |
| P-3 | **Evidence-label comprehension** | ≥80% can correctly rank/explain what "Strong evidence" vs "Moderate or mixed evidence" vs "Teaching model" mean after use | Label system redesigned by UXy + re-pilot of affected modules |
| P-4 | **No diagnosis/medical misreading** | ≥90% answer "education, not medical advice / not a diagnosis of me" correctly when asked what the app gave them; zero participants report being given a diagnosis or treatment recommendation | FAIL → implicated copy reviewed by clinician reviewer, rewritten, re-piloted |
| P-5 | **Crisis-resource findability** (participants shown a high-risk module) | ≥90% can locate the help resources on that module's screen within 10 seconds when asked | Resource placement redesigned (UXy + clinician), re-tested |
| P-6 | **Scenario guardrail (Track A)** | ≥80% of men participants, after a scenario module, choose/endorse "ask her / I can't know" over a confident mind-reading interpretation | Scenario module rewritten, re-piloted |

- The pilot protocol (exact statements, scales, questions) is written and dated BEFORE the pilot runs; thresholds may not be adjusted after results are seen without a Checky-noted plan amendment.
- A pilot that is not run, or run below the §9.1 minimums, counts as FAIL (HS-9).
**Owner:** Coordinator (run + report) · Checky (verdict) · UXy (redesigns on FAIL)

---

## 10. Step 8 Acceptance Checklists (Gap 21) — NEW

A reviewer's PASS is valid only against their checklist below. "Looks fine" is not a PASS.

### 10.1 Testy — functional (ALL must hold; any failure = FAIL)
- **Device/browser matrix:** latest Chrome + Safari (mobile), latest Chrome + Firefox (desktop); viewports: 360px, 390px, 768px, 1280px widths. Every module opened on every matrix cell (automated pass acceptable for rendering, manual pass required for interactions on ≥1 mobile + ≥1 desktop cell).
- **Links:** 100% of internal links and navigation resolve; **broken-link tolerance = 0**. External evidence links checked; dead external links are replaced with the §5.5.2 archive reference or removed.
- **Quizzes (learning-check only):** every quiz question's scoring verified against its answer key (100% of questions, test cases per question: correct answer scores, incorrect does not); **quiz-ban absence check (§5.3.5): no assignment mechanic exists.**
- **Trackers/journals:** work fully offline (airplane-mode test); data persists locally across restart; delete-all works in ≤3 taps and actually clears data; export produces the user's entries; NO network request carrying journal/tracker content (network log inspected).
- **Prohibited-content check (§7.4):** full-text/feature search of the built app against the prohibited list; any hit = FAIL.
- **Crisis-resource trigger check (§7.5.2 rule 3):** every trigger-listed module displays its resources on-screen; any miss = FAIL.
- **% Card check (§5.3.2):** every % extracted; each has all 7 elements; any incomplete card = FAIL (jointly with Facty).
- **Regression rule:** after any FAIL fix, the affected module is re-tested in full AND the complete checklist re-runs as a regression pass. A fix verified only at the point of failure is not a PASS.

### 10.2 UXy — final review (ALL must hold)
- Journeys for both tracks completable end-to-end without dead ends; home screen carries the §7.1 group-average disclaimer and the 18+ scope (§3.3).
- **Accessibility standard: WCAG 2.2 AA** for the built app (contrast, focus order, keyboard operability, screen-reader labels — including §5.5.5 text-first evidence labels).
- Evidence labels present, text-first, and consistent on every content card.
- Privacy UX: local-only statement shown before first journal/tracker use; deletion/export reachable per §7.8.

### 10.3 Checky — final review (ALL must hold)
- Plan-compliance: every HS-# in §0 verified against the built app / logs.
- §5.5.3 sampling re-check passed (≥20%, min 20 claims).
- IP log (§7.9) complete: every named instrument/framework has an entry.
- Sensitivity-panel log (§7.2) has zero undispositioned flags; pilot report (§9) judged PASS on all of P-1…P-6.
- Clinician sign-offs (§7.5.1) recorded for every in-scope high-risk module, or the module is absent from the build.

### 10.4 Facty — final review
- §5.5.4: 100% of numeric claims in the built app traced to §5.5.1 records — PASS only at 100%, with the traced list filed.

---

## 11. Decision Points That Need Manish — BOUND TO THE STEP EACH BLOCKS (Gap 25)

A decision "needed before Build" is no longer sufficient. Each decision below names the exact step it blocks. Work on unblocked steps proceeds (no-parking rule); blocked steps do not start.

| ID | Decision | Options / Note | **Blocks** | Needed by |
|---|---|---|---|---|
| **D1** | Target user confirmation | Both men + women (recommended) / Men only / Women only | **Step 5 (Design start)** — design cannot start without D1. Steps 1–4 may proceed. | Before Step 5 |
| **D2** | App name & brand | New standalone brand? Under Divine Studio / CedarSparrow umbrella, or fully separate? (Recommendation: fully separate, respectful name) | **Step 7 (Build)** — build/public branding cannot start. Design may proceed with a working title. | Before Step 7 |
| **D3** | MVP scope | (a) 7 modules core, (b) Full 15–20 modules, (c) Research dossier as visual course first, app second | **Step 6 (Content drafting start)** | Before Step 6 |
| **D4** | Monetisation | Free / Freemium / Paid + price point | **Step 7 (Build of any paywall/account-gating features only)** — core build may proceed free-at-launch if D4 is deferred in writing | Before Step 7 paywall work; otherwise before Step 10 |
| **D5** | External human psychology reviewer — approve engaging + paying | Strongly recommended; in v2 the review itself is mandatory for launch (HS-10), so D5 is approval to engage/pay, not whether review happens | **End of Step 4** (synthesis touchpoint (i) cannot complete without an engaged reviewer) **and Step 10** | Before Step 4 synthesis checkpoint |
| **D6** | Types approach | **Reframed in v2 (§5.3.3):** default = types DROPPED, life-stage + trait framework. Manish records either "default accepted" or "exception requested" (exception triggers §5.3.4 + §7.6 + Checky re-audit) | **Only type/archetype content within Step 6** — the rest of Step 6 proceeds on the default without waiting | Recorded before Step 6; exception (if any) before any type content is drafted |
| **D7** | Language | English only at launch / English + Hindi | **Step 6 (Content drafting)** — drafting language(s) must be known | Before Step 6 |
| **D8** | Platform | Web app only / PWA (installable) / Native later | **Step 7 (Build start)** | Before Step 7 |
| **D9** | **Launch geography — NEW (Gaps 15, 23, 25)** | Name the launch market(s), e.g. US only / US + India / other named markets. Drives crisis resources (§7.5.2), abuse resources, privacy-legal check (§7.8 rule 6), and all cultural-claim wording | **Step 6 for crisis/abuse-resource modules; Step 10 (launch) absolutely** | Before Step 6 (those modules); before Step 10 (all) |
| **D10** | **Budget approval — NEW (Gap 25)** | Approve the §12.1 budget headings (figures may be capped per heading). Covers: database access (PsycINFO etc.), external reviewer, clinician reviewer if separate, sensitivity readers, hosting | **Each spend item blocks only its dependent step:** database spend → Step 4 counting (HS-12); reviewer spend → end of Step 4 (via D5); sensitivity-panel spend → Step 6 panel review; hosting spend → Step 7 deployment | Per item, before its dependent step |
| **D11** | Age scope change (if ever) | v1 is fixed at 18+ (§3.3). Any change = new plan version + safeguarding design + Checky re-audit (HS-14) | **Step 5/6/7 for any minor-directed content** | Only if Manish raises it |

*Decisions needed to start Checky re-audit of v2: NONE. Decisions needed to complete Step 4: D5 + D10 (reviewer/database items). Decisions needed to start Step 5: D1. Step 6: D3, D6 (recorded), D7, D9 (resource modules). Step 7: D2, D8.*

---

## 12. Budget & Maintenance (Gap 25) — NEW

### 12.1 Indicative budget headings (figures TBD — approval is D10)
No figure is invented in this plan. Each heading must carry a Manish-approved cap (or "no-cost route confirmed") before its dependent step (§11, D10).
| Heading | Covers | Dependent step |
|---|---|---|
| Database access | PsycINFO or equivalent access if not institutionally available | Step 4 counting |
| External psychology reviewer | §7.6 reviewer, three touchpoints | End of Step 4; Step 9 |
| Clinician reviewer | §7.5.1 sign-offs (if not the same person as the psychology reviewer, §7.6) | Step 9 / Step 10 |
| Sensitivity readers | §7.2 panel (honoraria if paid — D10 decides) | Step 6 |
| Pilot costs | §9 participant recruitment/incentives if any | Step 8 |
| Hosting / domain | Web app hosting under the D2 brand | Step 7 deployment |
| Maintenance | §12.3 reviews (reviewer time if paid) | Post-launch |

### 12.2 Team / Agents (from v1, with independence clarified — Gap 16)
| Role | Responsibility | Independence note |
|---|---|---|
| **Coordinator (Muse / QT)** | Plan, coordination, decisions log, build oversight, pilot, resource verification | — |
| **Checky** | Audit this plan, research-use audit, finished-app audit (§10.3), §5.5.3 sampling | Does not generate content it audits |
| **Facty** | Source-verify every number, %, book count, claim (§5.5); 100% built-app numeric re-check (§5.5.4) | **Separate session/role from the generating researchers; never verifies own generated claims (§5.5.2 rule 9)** |
| **Research agents (Gemini-first per standing rule)** | Deep research dossier — Gemini / ChatGPT / DeepSeek via 1minAI used first for generation & critique; Muse steps in on limits | Generation only; verification is Facty's |
| **UXy** | Research-synthesis checkpoint (Step 4), design stage (Step 5, may restructure §6), final UX review (§10.2) | — |
| **Proofy** | Gate all public copy (Steps 6 AND 9), IP log (§7.9), prohibited-content search (§7.4) | — |
| **Testy** | Test finished app per §10.1 by actually opening & using it | — |
| **External reviewer (human)** | §7.6 — three touchpoints, credential-logged | Human; prevails over AI panel on safety/accuracy (§7.6.3) |
| **Clinician reviewer (human)** | §7.5.1 high-risk module sign-offs; §7.3 trauma review | May be the external reviewer only if clinically licensed |
| **Sensitivity panel (human readers)** | §7.2 reviews | Separate from external reviewer |

### 12.3 Post-launch maintenance (Gap 25) — NEW
1. **Re-review cadence:** full content re-review every **6 months** (Facty re-check of numeric claims at 100% for any changed module; Checky sample per §5.5.3 for the whole app annually).
2. **Retraction watch:** at each re-review, all cited journal sources are re-screened per §5.5.2 rule 2; a retracted source triggers correction of dependent content within 10 working days of discovery, noted in the changelog (§7.12).
3. **Link/resource maintenance:** evidence links and crisis resources re-verified at each re-review (crisis resources also per §7.5.2 rule 4 before any re-launch/promotion push).
4. **Correction log input:** §7.12 reports are reviewed at each re-review; recurring themes trigger module-level re-review by the sensitivity panel.
**Owner:** Coordinator · Facty · Checky

---

## 13. Risks (v1 risks retained, updated for v2 controls)

1. **The 6–7 types + global % ask may have no scientific basis.** (Confirmed direction by the draft dossier, §5.0, pending Facty verification.) *Control in v2: §5.3.1 criteria + §5.3.3 pre-committed default (types dropped) + HS-1/HS-2/HS-3.*
2. **Book count has no single true number.** *Control: §5.1.1 pre-registered protocol; range-with-method; HS-12.*
3. **Stereotype harm risk.** *Control: §7.2 sensitivity panel + §9 pilot P-1 + §7.12 correction route.*
4. **Western research bias.** *Control: §5.5.2 rule 7 per-claim population labelling; §5.3.2 cross-cultural rule for "worldwide".*
5. **Medical boundary risk.** *Control: §7.4 prohibited list + feature bans; §7.5.1 clinician gate; HS-4/HS-5.*
6. **"For Men" track tone / misuse risk.** *Control: §7.3 abuse-distinction + misuse review + scenario guardrail.*
7. **Scope creep.** *Control: D3 binding Step 6 (§11).*
8. **Monetisation undefined.** *Control: D4 binding scope limited to paywall features (§11).*
9. **No qualified human expert attached yet.** *Control: §7.6 credential criteria + three touchpoints; D5 blocks end of Step 4 — this remains an OPEN dependency (§14).*

---

## 14. What Is NOT In This Plan / Not Authorised Yet / Still Open

- ❌ No app has been built or designed yet — v2 authorises nothing beyond Checky re-audit.
- ❌ The existing research dossier (§5.0) is NOT approved content; no percentage, type system, or book count from it (or anywhere) may be quoted as a finding until §5.5 verification is complete.
- ❌ No spend, no external hiring, no public post — all wait for their gates and D10 caps.
- **Open items that are decisions/dependencies, not plan gaps:** D5/D10 (reviewer engagement & budget — blocks end of Step 4), D9 (launch geography — blocks Step 6 resource modules & Step 10), database-access confirmation (blocks published counts, HS-12), D1 (blocks Step 5). Each is bound to its blocked step in §11; the plan does not pretend these are resolved.

---

## Appendix A — Gap-Fix Log (Checky Audit → Plan v2)

Status key: **FIXED IN PLAN** = v2 contains the testable criterion / owner / hard stop; execution proof comes at the gated step. **FIXED IN PLAN — EXECUTION PENDING NAMED DECISION** = the plan rule is complete, but carrying it out waits on the bound decision in §11 (named per row).

| Gap | Fix made in v2 (exact change) | Section | Owner | Hard stop / test | Status |
|---|---|---|---|---|---|
| 1 | Pre-registered 6-criterion validation bar for any typology (peer-reviewed primary source; named instrument; psychometrics; independent replication; defined population; genuinely categorical) + any-one-failure rejection rule, fixed before research, loosenable only via new plan + re-audit | §5.3.1 | Facty; Checky audits log | HS-1; criterion-by-criterion log in deliverable (§5.6) | FIXED IN PLAN |
| 2 | Hard default encoded: types DROPPED in favour of life-stage + dimensional trait framework. Archetypes removed as an equal fallback; available only via recorded exception requiring Manish's written decision + §5.3.4 + external reviewer + Checky re-audit. D6 reframed | §5.3.3, §11 D6 | Coordinator (log); Manish (any exception) | HS-1; exception record required | FIXED IN PLAN |
| 3 | % Card Rule: 7 mandatory on-card elements (figure, population, country/region, year, N, representative-sample basis, primary source); convenience/student samples barred; "worldwide" requires ≥3 countries / ≥2 regions or WHO multi-country design; otherwise the card prints "no reliable global % exists" — per claim | §5.3.2 | Facty; Testy extracts & checks | HS-2; Step 8 check at 100% of % cards (§10.1) | FIXED IN PLAN |
| 4 | Archetype protocol (exception-only): Facty-passed inputs only, construction log, no elements added to reach a number, Proofy + external review of labels, ≥80% pilot comprehension test, no assignment mechanics even under exception | §5.3.4 | Coordinator; Proofy; External reviewer; Checky | HS-1, HS-3; pilot P-2 (§9.2) | FIXED IN PLAN (dormant unless exception granted) |
| 5 | Absolute v1 ban on type-assignment quizzes, results, badges, stored "types"; permitted quiz types defined; Testy feature-absence check | §5.3.5 | Coordinator; Testy | HS-3; §10.1 absence check = FAIL if present | FIXED IN PLAN |
| 6 | Bibliometric protocol pre-registered: closed LCSH list + publisher rule, explicit exclusions, distinct-work deduplication (editions/translations = 1), language rule, decade breakout, single snapshot date, verbatim search-string log, papers counted separately, range-with-method reporting, reproducibility test | §5.1.1, App. C | Research lead; Facty | Count unpublished without complete protocol log; Facty re-runs ≥2 searches | FIXED IN PLAN |
| 7 | Access confirmation required in writing before counting; PsycINFO paywall named, removed from method if unconfirmed; PubMed biomedical-coverage limit stated in deliverable + app; Facty/external method sanity-check of the protocol BEFORE counting | §5.1.2 | Coordinator; Facty | HS-12 | FIXED IN PLAN — EXECUTION PENDING D10 (paid access, if needed) |
| 8 | Landmark-list rules: ≥2 of citation/influence/curricular-use; evidence-status note per entry; critique source mandatory for contested titles; balance rule (critics included); decider + tie-break defined | §5.1.3 | Coordinator; Facty | List fails audit if a contested title lacks a critique source | FIXED IN PLAN |
| 9 | 7 levels demoted to hypothesis; must be tested against ≥2 authoritative structures (APA Handbook + ≥1 textbook) with a divergence table resolving every level and both named overlaps; final model evidence-labelled as synthesis where applicable | §5.2, §5.2.1 | Research lead; Facty | Deliverable incomplete without divergence table (§5.6) | FIXED IN PLAN |
| 10 | Stereotype-harm now measured: (i) sensitivity panel §7.2 (≥4 women, ≥2 cultures, ≥2 age groups, separate from psychology reviewer, written flags, zero undispositioned flags at launch), (ii) pilot pre/post stereotype-endorsement check P-1, (iii) published correction mechanism + changelog §7.12 | §7.2, §9.2, §7.12 | Coordinator; Proofy; Checky | HS-9 (via pilot); §10.3 launch check | FIXED IN PLAN — panel recruitment pending D10 |
| 11 | Abuse-distinction rule for all communication content; no partner-monitoring framing/use; trauma-informed misuse review of all scenario/Track A content; localised resources on conflict modules; mandatory "ask, don't infer" line on every scenario answer | §7.3, §6.1 | Clinician/trauma reviewer; Proofy | §10.1/§10.3 checks; resources under HS-6 | FIXED IN PLAN — resource finalisation pending D9 |
| 12 | Age scope fixed: v1 is adults 18+ only, stated on home/onboarding; puberty content written for adults; no minor accounts/trackers/marketing; minors require new plan + safeguarding design + re-audit | §3.3 | Coordinator; Manish (any change) | HS-14; §10.2 home-screen check | FIXED IN PLAN |
| 13 | External reviewer specified: credential criteria + register/institution verification log; three touchpoints (synthesis, outline, pre-launch) instead of post-build only; disagreement rule — reviewer prevails on safety/accuracy, override only by quarantining content, never for §7.4/§7.5 | §7.6 | Coordinator; Manish (D5) | HS-10 | FIXED IN PLAN — EXECUTION PENDING D5/D10 (engagement & payment) |
| 14 | Disclaimer demoted to supporting wording. Controls added: prohibited-content list (hormone advice, supplements/treatments, fertility/pregnancy recommendations, self-test diagnostics, personalised risk), v1 feature bans (no symptom checker, no diagnostic quiz, trackers display-only with no interpretation), clinician gate for named high-risk modules, Testy/Proofy prohibited-content searches | §7.4, §7.5.1 | Proofy; Testy; Clinician reviewer | HS-4, HS-5; §10.1 search = FAIL on any hit | FIXED IN PLAN — clinician engagement pending D5/D10 |
| 15 | Crisis resources localised & triggered: D9 launch geography created and bound; exact default resource sets named per market (US / India / international fallback) as launch-verification placeholders; same-screen trigger list; ≤30-day currency verification before launch and at each maintenance review | §7.5.2, §11 D9 | Coordinator; Clinician reviewer; Testy | HS-6; §10.1 trigger check | FIXED IN PLAN — EXECUTION PENDING D9 (launch geography — Manish's decision) |
| 16 | Facty Operating Protocol written: per-claim record (14 fields, App. C), primary-source rule, retraction/correction screening, predatory-journal exclusion, full-text rule + abstract-only flag (no headline claim on abstract-only), triangulation (headline = ≥2 independent sources, ≥1 Tier 1), recency flag >10 yrs, WEIRD labelling per claim, source archiving, verifier independence (generator ≠ verifier, separate session/role), Checky ≥20% sampling re-check | §5.5.1–§5.5.3 | Facty; Checky | §5.5.3 sample failure expands check to 100% | FIXED IN PLAN |
| 17 | Final-built-content Facty gate added: 100% of numeric claims in the BUILT app traced to dossier records (wording, rounding, population, label must match); re-run on changed modules after any Step 9 loop-back; dossier PASS explicitly does not cover the app | §5.5.4 | Facty; Coordinator (build freeze) | HS-8 | FIXED IN PLAN |
| 18 | Evidence labels made text-first (full wording for all four levels, "Teaching model — not a scientific classification"), screen-reader-readable, WCAG-checked by UXy at design + final build, and pilot-tested for comprehension (P-3, ≥80%) | §5.5.5, §9.2, §10.2 | UXy; Proofy; Facty | Pilot P-3; §10.2 accessibility check | FIXED IN PLAN |
| 19 | §6 explicitly marked DRAFT that UXy may restructure without plan re-approval (safety constraints of §7 excepted); UXy checkpoint inserted at research synthesis (end of Step 4) before content drafting | §6 preamble, §8 Step 4 | UXy; Coordinator | Step 4 cannot complete without the checkpoint record | FIXED IN PLAN |
| 20 | Real-user pilot added as a launch gate: ≥12 real users (≥6 women, ≥5 men, ≥2 age groups), defined tasks/instruments, pilot report judged by Checky; not-run or under-minimum = FAIL | §9.1 | Coordinator; Checky | HS-9 | FIXED IN PLAN — pilot cost line pending D10 |
| 21 | Step 8 PASS criteria defined per reviewer: Testy device/browser/viewport matrix, 0 broken links, 100% quiz-scoring verification, offline/deletion/network tracker tests, prohibited-content & trigger checks; UXy WCAG 2.2 AA; Checky/Facty checklists §10.3–10.4; FAIL fix triggers affected-module re-test AND full regression pass | §10 | Testy; UXy; Checky; Facty | §10 checklists are the only valid PASS basis | FIXED IN PLAN |
| 22 | Sequence conflict resolved: panel + external reviewer + Proofy re-gate the FINAL built copy at Step 9; any Step 9 FIX loops back to Step 6/7 and Step 8 re-runs in full before Step 10 | §8 Steps 9–10, §7.10 | Checky; Proofy | HS-11 | FIXED IN PLAN |
| 23 | Privacy default set in the plan (not deferred): local-only storage, no account required, never sold/shared/no analytics on tracker screens, ≤3-tap delete + export, no partner-access features, plain-language policy verified against built behaviour (offline test), D9-triggered legal check; weakening the default requires re-audit + Manish's written approval | §7.8 | Coordinator; Testy; UXy | HS-7; §10.1 offline/network tests | FIXED IN PLAN |
| 24 | IP/licensing check added as a step: no questionnaire items/scoring or branded-framework exercises without a documented licence in an IP log; brief attributed quotation only; own-words summaries otherwise; unconfirmed status = treated as unlicensed and removed/rewritten; Checky audits the log at Step 8 | §7.9 | Proofy; Coordinator; Checky | HS-13; §10.3 log-completeness check | FIXED IN PLAN |
| 25 | Geography, budget, maintenance, decision-binding all added: D9 launch geography; §12.1 budget headings with D10 caps bound per dependent step; §12.3 maintenance (6-month re-review, retraction watch with 10-working-day correction, link/resource re-verification); §11 rebuilt so EVERY decision (D1–D11) names the exact step it blocks and when it is needed | §11, §12 | Coordinator; Manish (decisions) | HS-6, HS-12; per-decision blocks in §11 | FIXED IN PLAN — EXECUTION PENDING Manish's decisions D1–D10 as bound in §11 |

---

## Appendix B — Decision Log (to be filled as Manish decides)

| ID | Decision | Manish's decision | Date | Recorded by |
|---|---|---|---|---|
| D1 | Target users | **Both men and women** — two entry paths (For Him / For Her) + Together section (matches §3.1 recommendation; UXy brief basis confirmed) | 2026-12-19 | Coordinator (per Manish's build order) |
| D2 | Name & brand | **Working name: "Women's Psychology — With Evidence"**, standalone brand (not under Divine Studio / CedarSparrowPrints). Final brand decision = public-launch item only | 2026-12-19 | Coordinator |
| D3 | MVP scope | **UXy design-brief sitemap scope** (Home, Start Here, 3 entry paths, Life Stages L1–L5, Topics T1–T8, Similarities & Differences S1–S3, Challenges C1–C4, Reflect & Practise, Library, Help & Safety), built as one self-contained app file. Recorded per Checky build-gate FIX-2 closure rule (plan/UXy scope as the recorded default) | 2026-12-19 | Coordinator |
| D4 | Monetisation | — pending — (not required for a free personal-use build; required before launch) | | |
| D5 | External reviewer engagement/payment | — pending — (carried open; blocks public launch, not this personal build — see CHECKY-BUILD-GATE.md §6) | | |
| D6 | Types: default accepted / exception requested | **Default accepted — types DROPPED**; organising spine = Life Stages × Dimensions. Archetypes only as Model-Only reflection themes per Checky build-gate §3.3 (no %, no quiz, no type assignment) | 2026-12-19 | Coordinator (per Manish's settled decision) |
| D7 | Language | **English first, Hinglish-friendly simple English** (plan §3.2 default) | 2026-12-19 | Coordinator |
| D8 | Platform | **Mobile-first web app → exported self-contained HTML → WebView APK** for Manish's own Google Pixel (sideload, personal use) | 2026-12-19 | Coordinator (per Manish's direct order) |
| D9 | Launch geography | — pending — (no launch in this run; de facto context = US, Manish's own use; formal decision required before any public launch) | | |
| D10 | Budget caps per §12.1 heading | — pending — (no spend in this run; required before launch decisions that depend on it) | | |

> **Scope note (recorded 2026-12-19, Coordinator):** This build is for Manish's personal use on his own device. Public launch is out of scope for this run; all Step 9/10 gates remain in force before any distribution (see CHECKY-BUILD-GATE.md §6).

---

## Appendix C — Templates

### C.1 Facty per-claim record (§5.5.1)
```
Claim (exact wording):
Primary source (authors / title / journal or publisher / year / DOI or ISBN):
Population studied:            Country/region:
Data years:                    Sample size (N):
Effect size / statistic (if any):
Evidence level (§5.5.5):       WEIRD / population-limit label:
Retraction check (result + date):
Full-text or abstract-only:    Triangulation sources (headline claims):
Archive reference:             Verifier (name/role, ≠ generator) + date:
```

### C.2 Bibliometric protocol log (§5.1.1)
```
Snapshot date:
Databases accessed (confirmed, §5.1.2):   Access route per database:
LCSH headings used (verbatim):
Search strings per database (verbatim):
Inclusion decisions (borderline cases + reasons):
Deduplication method (OCLC work cluster / ISBN family):
Counts: distinct works (by decade) / papers (by decade, per database, with PubMed qualifier if used):
Facty method-check outcome (PASS/FIX + date):   Facty reproduction re-runs (which searches, result):
```

### C.3 % Card layout (§5.3.2) — every % card must show, in text, on the card
```
[Figure]% — [what it measures]
Studied in: [population], [country/region], [data years] (N = [sample size])
Basis: [representative sample / meta-analysis of representative samples]
Source: [primary citation] · Evidence: [text label, §5.5.5]
— or, if any element is unavailable —
"no reliable global % exists" / "no reliable % exists for [population]"
```

---

*End of Plan v2 — Next step (auto-advance): Checky re-audit of Plan v2 against Appendix A. Research execution does not (re)start, and the existing draft dossier is not approved content, until Checky PASSes v2.*
