# Questioning Guide

## Contents

- Questioning philosophy
- Layer 1: Problem essence
- Layer 2: Solution direction
- Layer 3: Success definition
- Adaptive behavior
- Completeness scoring
  - Problem Framing scoring
  - SRD additional scoring
  - PRD additional scoring

---

## Questioning philosophy

Extract information from natural conversation rather than interrogating
field by field. The user describes their project; you identify what's
covered and what's missing, then ask only about the gaps.

One open question often fills multiple fields. For example, "Tell me
about the project background" might reveal WHO, WHAT Problem, and WHEN
in a single answer.

---

## Layer 1: Problem essence

Goal: understand the core problem and who it affects.

Start with an open question like:
> "What problem is this project or feature meant to solve? A quick bit of background is a fine place to start."

From the answer, extract signals for:
- **WHO**: target users, segments, personas
- **WHAT Problem**: pain points, current issues, status quo
- **WHEN**: scenario, trigger, touchpoint where the problem occurs
- **Current workaround**: how users cope today (enriches Problem description)

Follow-up only on what's unclear. Examples:
- WHO unclear: "The users you mentioned: are they mostly new or returning? Is there a more specific group?"
- Problem vague: "When you say 'the experience is bad', can you give a concrete example? Where do users get stuck?"
- WHEN missing: "When does this problem come up, or during which action?"

---

## Layer 2: Solution direction

Goal: understand what the user wants to build and the boundaries.

Transition naturally:
> "That covers the problem. How are you planning to solve it? Do you have an initial idea?"

From the answer, extract signals for:
- **WHAT Job**: the core task users need to accomplish (JTBD)
- **Solution outline**: high-level approach
- **Scope**: what's in, what's out for this version
- **Benchmark**: any competitive or industry references
- **Before/After**: expected change after launch
- **Project type signals**: single page? cross-page flow? multiple user segments? phased rollout?

Follow-up examples:
- Job unclear: "What is the user ultimately trying to achieve? What task are they completing?"
- Scope undefined: "Which features does this version cover? Is anything explicitly out of scope?"
- No benchmark: "Have you looked at how other products handle a similar problem?"

---

## Layer 3: Success definition

Goal: understand how to measure success and validate the solution.

Transition:
> "Last, let's talk about measuring success. Once this ships, which metric would tell you it worked?"

From the answer, extract signals for:
- **Customer benefit**: value to users
- **Business benefit**: value to company, ideally quantifiable
- **Brand impact**: brand perception change (optional)
- **Success metrics**: primary + observation metrics
- **A/B testing**: hypothesis, groups, trigger conditions
- **Stakeholders**: who needs to be aligned

Follow-up examples:
- Benefits vague: "What is the most direct improvement for users? And for the company?"
- No metrics: "If you had to prove with data that this feature succeeded, which metric would you look at?"
- A/B unclear: "Do you need an A/B test? How would you split the control and test groups?"

---

## Adaptive behavior

Adjust based on how much information the user provides:

**User gives detailed context in one message:**
Skip most questions. Summarize what you extracted, highlight any gaps,
and ask about gaps only.

**User gives minimal context:**
Go through all three layers. But keep each round to 1-2 questions max.

**User is unsure about something:**
Offer concrete options to help them decide. Example:
> "Success metrics are usually things like conversion rate, average order value, or user retention. Which is most relevant to your project?"

**User wants to skip a section:**
Allow it. Mark as TBD in the document. Don't block progress.

---

## Completeness scoring

Before generating a document, score each required field.

### Problem Framing scoring

| Field | 🟢 Sufficient | 🟡 Thin | 🔴 Missing |
|-------|-------------|--------|-----------|
| WHO | Can answer "who" AND "why this group specifically" | Can answer "who" but not "why this group" | Cannot identify target users |
| WHAT Problem | Specific pain points with concrete examples or data | Has a problem direction but too abstract | No problem articulated |
| WHEN | Clear scenario/touchpoint/trigger | Vague context | No scenario described |
| WHAT Job | Clear task the user is trying to accomplish | Task implied but not explicit | No task defined |
| Customer Benefit | Specific, tangible user value | Directional but generic ("better experience") | Not mentioned |
| Company Benefit | Quantifiable or clearly measurable business value | Has direction but no metric ("increase revenue") | Not mentioned |

Rules:
- All 🟢 → generate
- Any 🟡 → inform user, ask if they want to supplement or proceed as-is
- Any 🔴 → ask follow-up for red fields, do not generate until resolved

### SRD additional scoring

All Problem Framing fields plus:

| Field | 🟢 Sufficient | 🟡 Thin | 🔴 Missing |
|-------|-------------|--------|-----------|
| Solution / Scope | Clear approach with defined boundaries | Has approach but no scope boundaries | No solution direction |
| Success Metrics | Primary metric + at least 1 observation metric | Only directional ("improve conversion") | No metrics |
| Risks | At least 1 identified risk with mitigation | Risks acknowledged but no mitigation | Not considered |

Optional fields (Brand Impact, Benchmark, A/B Testing, Stakeholders, Phasing)
do not block generation — mark as TBD if missing.

### PRD additional scoring

All SRD fields plus:

| Field | 🟢 Sufficient | 🟡 Thin | 🔴 Missing |
|-------|-------------|--------|-----------|
| Frontend requirements | Platform-specific behavior described | General description only | No frontend spec |
| Data/business logic | Rules, sources, and edge cases defined | Some rules but gaps in edge cases | No logic described |
| Backend/API needs (PM layer) | Interfaces and data sources identified | Vague description | Not mentioned |

Optional fields (CMS, i18n, content specs, non-functional requirements,
launch strategy) do not block generation — mark as TBD if missing.
