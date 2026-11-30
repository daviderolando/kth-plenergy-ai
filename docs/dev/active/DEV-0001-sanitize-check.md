---
title: "DEV-0001 Sanitize check"
id: DEV-0001
project: "kth-plenergy-ai"
type: implementation-plan
status: active
created: "2026-11-30"
tags: [slides, fact-check, kickoff]
related:
  - site/slides/wp3-kickoff.md
  - resources/README.md
---

## Overview

A check of every presentation under `site/slides/` against the project sources in `resources/`. The goal: no slide states something as fact that the sources do not support. Highest priority: `wp3-kickoff.qmd`.

## Context

The decks were written for the Plenergy.AI kickoff meeting in Vienna (30 November and 1 December 2026). Some content had drifted from the sources during drafting: partner contributions, review processes, dates and backup tables.

Sources used:

| Source | File | Used for |
|:--|:--|:--|
| International full proposal (CETP-2025-00540) | `resources/full_proposal_international.pdf` | Objectives and KPIs (1.1), use cases (1.2), methodology and workshops (1.3), WP and task descriptions, deliverables (Table 3c), milestones (Table 3d), risks (Table 3e), partner roles (3.2), staff effort (Table 3f), dissemination (2.4) |
| Swedish proposal (Energimyndigheten) | `resources/full_proposal_swedish.pdf` | Project period (1 November 2026 to 31 October 2029), Swedish partner roles per WP, EIN funding (2 002 182 SEK, 100%), IDUN to ProptechOS name change |
| Kickoff agenda | `resources/kickoff_agenda.pdf` | Session times and topics |
| Kickoff notes | `docs/meeting/kickoff.md` | KTH and IMT propose advisory board names |

The PDFs were converted to text with Ghostscript (`txtwrite`). The agenda is image-based and was read from rendered pages.

## Objectives

- Every factual claim on a slide traces to a source.
- Plans made by KTH that are not in the sources stay, but are labelled on the slide ("Proposed by KTH", "to agree", "Added by KTH").
- Facts with no source and no planning value are removed or corrected.

## Scope

### In Scope

- `wp3-kickoff.qmd` (priority)
- `wp6-kickoff.qmd`
- `electricity.qmd`
- `pilots.qmd`
- `kth-one-slide.qmd`, `electricity-one-slide.qmd`, `proptechos-one-slide.qmd`
- Speaker notes, where they state facts

### Out of Scope

- `kickoff.qmd`: Quarto demo deck with no project content.
- General style and wording (done in an earlier pass, see `site/slides/wp3-kickoff.md`, Notes 1 to 4).

## Implementation Tasks

### Phase 1: Preparation

- [x] Extract text from the two proposals and render the agenda pages.
- [x] List claims per slide and look up each one.

### Phase 2: Core Implementation

- [x] Fix `wp3-kickoff.qmd`.
- [x] Fix `wp6-kickoff.qmd`.
- [x] Fix `electricity.qmd` and the one-slide decks.
- [x] Check `pilots.qmd` (no changes needed).

### Phase 3: Testing and Validation

- [x] Render all decks to RevealJS and PDF (DeckTape), check changed slides visually.
- [x] `git diff --check` passes.

## Findings and changes

Status per claim: **Corrected**: wrong or unsupported, now fixed from the source. **Labelled**: a KTH proposal, now marked as such on the slide. **Removed**: no source and not needed.

### WP3 kickoff (`wp3-kickoff.qmd`)

| Slide | Finding | Action | Source |
|:--|:--|:--|:--|
| Overview | "WP4 (models), WP5 (data and tools)" did not match WP titles | Corrected: WP4 (methods), WP5 (platform and toolboxes) | Table 3a |
| Effort by partner | "Main contribution" column partly invented (e.g. AIT "Austrian use-case requirements", UNICA "Italian planning requirements") | Corrected: replaced by task lists per partner and roles named in the proposals | WP3 task partner lists, 3.2, Table 3f, Swedish proposal |
| Deliverables | D3.3 shown feeding WP4 ("guardrails and explanations") | Corrected: D3.3 feeds WP5 only (T5.1 to T5.4) | T3.3 WP-Link |
| Deliverables (notes) | "Change request" process after M09 | Removed: MS3 is a freeze with specs and KPIs signed off; change handling is open | Table 3d |
| Three tasks (notes) | "KTH makes sure the architecture meets the requirements" | Corrected: AIT leads T3.3, KTH is a task partner; D3.3 lead listed as KTH in Table 3c | WP3 description, Table 3c |
| Timeline | Phases inside tasks and "drafts shared with WP4 at M05" shown like proposal facts | Labelled: proposal dates (M01, WS1 M03, WP4 M06, MS3 M09) separated from KTH proposals | 1.3.1, Table 3d |
| Timeline (notes) | WS1 date unknown, "confirm start date with AIT" | Corrected: project starts 1 November 2026, so WS1 (M03) is January 2027 | Swedish proposal |
| T3.1 steps | Stakeholder map, data inventory fields, requirements register presented as the T3.1 method | Corrected: steps rewritten from the T3.1 text (co-design, user journeys, data streams, CIM/PECO mapping, regulatory constraints, MSAB review); inventory and register moved to notes as proposals | T3.1, T3.2, Phase 1 |
| Use cases | "How national incentives become rules" | Corrected: which national rules apply and how they are encoded | 1.3.1 (regulatory compliance models) |
| Use cases (notes) | Pilot hosts draft blueprints from a template | Labelled | none |
| T3.2 | "Shadow-mode protocol" listed as D3.2 content | Corrected: KPI logging per pilot; column labelled "proposed" | Table 3c, O4 verification |
| T3.2 (notes) | "Pilot host measures the baseline, KTH defines how" | Labelled | none |
| T3.3 | "Deployment target" open; "one decision record each" | Corrected: deployment is cloud-native (open item now "sizing"); decision records removed | WP5 objectives |
| WP3 to WP4 and WP6 | M05 and M07 dates looked fixed; "D3.1 to D3.3 approved" | Labelled (proposed dates); corrected to "submitted (MS3)" | Table 3d |
| How we decide | Internal review by two partners, sign-off by pilot hosts, disagreements to the technical board | Removed. Slide renamed "How we review": co-design, MSAB review (T3.2), MS3 at M09, open peer review by CETP experts; requirement IDs labelled as proposal | T1.1, T3.2, Table 3d, 1.3.3 |
| Next steps | All rows looked agreed; advisory board owners "AIT, KTH"; WS1 owners "AIT, KTH" | Labelled (lead line); advisory board corrected to KTH and IMT; WS1 row "KTH, pilot hosts" as proposal | Kickoff notes |
| Next steps (notes) | "Access conditions follow what the Consortium Agreement session settled" | Removed (outcome unknown) | none |
| Backup: KPIs | Means of verification assigned per KPI | Corrected: verification and timing per objective, as in the proposal | 1.1 KPI table |
| Backup: architecture questions | "Edge devices at pilots" | Corrected: edge caching | Table 3e |
| Backup: risks | Three risks not in the proposal; "access status in data inventory" as mitigation | Labelled "Added by KTH"; mitigations corrected (WP4 alignment tools, M7 readiness checkpoint, WP5 UI testing, WP6 Trust-Score) | Table 3e |
| Backup: deliverable contents | Personas, requirement IDs, pilot environment, TRL 3/4/5 criteria, shadow-mode protocol, traceability matrix, decision log | Removed: lists now hold only what the proposal names | T3.1 to T3.3, Table 3c |

### WP6 kickoff (`wp6-kickoff.qmd`)

| Slide | Finding | Action | Source |
|:--|:--|:--|:--|
| Overview (notes) | "WP6 has the least time of all" (false: WP3 has 9 months, WP6 21) | Corrected | Table 3a |
| What we measure | O2 evidence assigned to T6.4 | Corrected: T5.2 benchmark, all pilots | O2 verification |
| What we measure (notes) | "A partner who did not run the pilot reviews" | Corrected: independent verification by partners, stakeholders, community managers; MS10 audit | O4 verification, Table 3d |
| Timeline | "Dry run (M7)", "Beta (M8)" read like months | Corrected: MS7, MS8; internal phases labelled as KTH proposal | Table 3d |
| Use case evaluation | "Review sessions with operators"; T6.4 "guardrail tests" | Corrected from T6.2 and T6.4 text | T6.2, T6.4 |
| Use case evaluation (notes) | Who writes protocols, who recruits users | Labelled; recruitment marked as not stated | Phase 4, 1.3.2 |
| From KPI to evidence | One questionnaire in local language; non-running partner reviews | Corrected: KPI logging, pilot surveys, independent verification | O3, O4 verification |
| Ready before M30, Next steps | Looked agreed | Labelled (lead line) | none |
| Needs from other WPs | D3.2 "shadow-mode protocol"; WP1/WP2 "ethics support" | Corrected: KPI scorecard, Trust-Scores, method; DMP (D1.2) and reporting dates; WP5 fix cycle marked "our request" | Table 3c, T2.1 |
| Backup: effort | FLOSS "fixes and releases" | Corrected: task lists and roles per partner | WP6 task lists, Table 3f |
| Backup: evaluation design | ESLA "one or two reference services" | Corrected: examples named in T6.3 | T6.3, 1.2 |
| Backup: robustness | "10, 50 and 100 communities", "violations rejected (100%)" | Corrected: risk threshold of 10 communities or 100 agents; examples and metrics labelled as KTH proposal | T6.4, Table 3e |
| Backup: roles and meetings | Whole slide invented | Labelled: renamed "proposed roles and meetings"; readiness review tied to MS7 (M26) | Table 3d |
| Backup: risks | Four risks not in the proposal | Labelled "Added by KTH" | Table 3e |

### ElectriCITY and one-slide decks

| File | Finding | Action | Source |
|:--|:--|:--|:--|
| `electricity.qmd`, `electricity-one-slide.qmd` | EIN "working with energy communities" (vague) | Corrected: NGO running Living Lab work in the ElectriCITY innovation ecosystem, Hammarby Sjöstad | 3.2, T6.2 |
| `electricity.qmd` | "EIN checks whether the tools meet needs in Sweden" | Corrected: EIN leads market validation in Sweden | 2.4 |
| `electricity.qmd` | WP6 activity slide, stakeholders by M02, next steps | Labelled as proposals | none |
| `kth-one-slide.qmd` | "Check the architecture against pilot needs" | Corrected: lead blueprints and KPI framework, take part in T3.3 | WP3 task lists, Swedish proposal |
| `proptechos-one-slide.qmd` | "Access rules and data formats" | Corrected: requirements for building data integration and platform interoperability | Swedish proposal |
| `pilots.qmd` | All claims supported | No change | 1.2, 2.2, T6.1 to T6.3 |

### Verified without change

Effort figures (WP3 37.6 PM, WP6 53.1 PM, per-partner values), WP durations, task leads, deliverable months, milestones, KPI targets, use case countries, kickoff session times, EIN funding and effort split, ProptechOS and KTH effort, Swedish pilot setup (real data, DSO-informed simulated grid constraints, shadow mode).

## Risks and Open Questions

### Open Questions

- [ ] D3.3 lead: Table 3c names KTH, the Gantt and WP3 description name AIT as T3.3 lead. Clarify with AIT. Noted in WP3 speaker notes only.
- [ ] Keep or drop the slides and rows labelled as KTH proposals? They are now marked, not removed.
- [ ] WS1 place and exact date (only M03 is fixed).

## Completion Summary

### Implemented

- Files changed: `wp3-kickoff.qmd`, `wp6-kickoff.qmd`, `electricity.qmd`, `electricity-one-slide.qmd`, `kth-one-slide.qmd`, `proptechos-one-slide.qmd`.
- Change log for WP3 also kept in `site/slides/wp3-kickoff.md` (Notes 5).

### Remaining Work

- Answer the open questions above.
- Rerun this check if the proposals or meeting outcomes change the plan.

### Validation Results

- All seven decks render to RevealJS and PDF (`_site/site/slides/*.pdf`); changed slides checked visually, no overflow.
- `git diff --check` passes.
