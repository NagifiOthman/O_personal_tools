# PRD Template

## Contents

- Template structure
- Optional sections (activated by project type)
- Section guidelines
- Acceptance criteria format
- Responsibility matrix

---

## Template structure

```markdown
# PRD — {PROJECT_TITLE}

> Version: V0.1
> Date: {DATE}
> Author: {AUTHOR}
> Related: {Link to Problem Framing / SRD if exists}

---

## 1. Revision History

| Version | Date | Author | Changes |
|--------|----------|--------|----------|
| V0.1 | {DATE} | {NAME} | Initial draft |

## 2. Background

{Project background and business motivation.
Reference or summarize Problem Framing / SRD conclusions.}

## 3. Overview

| Item | Details |
|------|------|
| Related requirement | {Requirement ID / link} |
| Design files | {Figma link} |
| Platforms | Desktop web / iOS / Android / Mobile web |
| Languages | {Supported languages} |
| Pages | {Pages involved} |
| Core feature | {One-sentence description} |

## 4. Product Requirements

### 4.0 User Flow Overview (if applicable — cross-page projects)

{User flow description or link to flow diagram}

| Flow step | Page | User action | Key metric | Branch condition |
|---------|------|---------|---------|---------|
| ... | ... | ... | ... | ... |

Data passed between pages:
- Page A → Page B: passes {parameter}, used for {purpose}

### 4.0 User Segment Definition and Strategy (if applicable — segmented projects)

**Segmentation criteria:**

| Segment | Definition / rule | Share |
|--------|-------------|------|
| ... | ... | ... |

**Strategy by segment:**

| Dimension | Segment A | Segment B | Segment C |
|------|-------|-------|-------|
| ... | ... | ... | ... |

**Segment switching / fallback logic:**
- {Switching conditions and behavior}

### 4.1 Frontend Requirements

#### 4.1.1 Desktop Web

{Component styles, display rules, interactions}

**Acceptance criteria (optional):**
- [ ] {Verifiable acceptance condition}

#### 4.1.2 App / Mobile Web

{Component styles, display rules, interactions}

**Acceptance criteria (optional):**
- [ ] {Verifiable acceptance condition}

#### 4.1.3 Cross-Platform Differences

| Dimension | Desktop web | App / Mobile web |
|------|-------|-------------|
| Items displayed | ... | ... |
| Interaction | ... | ... |
| Other differences | ... | ... |

### 4.2 Data / Business Logic

{Data sources, sorting rules, filtering logic, fallback strategy}

### 4.3 Admin / CMS Requirements

{Admin configuration pages, management UI, field descriptions, workflows}

### 4.4 Backend / API Requirements

**Filled in by PM — business summary:**
- New or changed APIs needed (described in plain language)
- Data sources and business rules
- Performance expectations

**Added by engineering — technical details:**
> ⚠️ The following is to be completed by the dev lead
- API design (path, request parameters, response, protocol)
- Technical implementation approach
- Caching strategy
- External service dependencies

### 4.5 Multi-language / Localization (if applicable)

- Differences between language sites
- Content fallback strategy
- Translation needs

### 4.6 Content / Asset Specifications (if applicable)

- Limits on format, dimensions and file size for uploaded assets
- Content review rules
- Asset update frequency

## 5. Data Requirements

### 5.1 Event Tracking

{Tracking requirements for impressions, clicks, add-to-cart and other events}

### 5.2 A/B Testing

| Item | Details |
|------|------|
| Test Owner | {Owner} |
| Background | {Test background} |
| Hypothesis | {Test hypothesis} |
| Trigger | {When users are assigned to a group} |
| Groups | V0: ... / V1: ... |
| Metrics (primary) | ... |
| Observation Metrics | ... |

## 6. Non-Functional Requirements

### 6.1 Performance

{Page load time, API response time, image/video loading strategy}

### 6.2 Degradation / Fault Tolerance

{Fallback when data fails to load, fallback display when a component fails to load}

### 6.3 Accessibility (ADA)

{ARIA labels, keyboard navigation, screen reader compatibility}

### 6.4 SEO Impact

{SEO impact of new components, whether SSR is needed, structured data}

### 6.5 Security

{Input validation, upload file type restrictions, XSS protection}

## 7. Launch Strategy

| Item | Details |
|------|------|
| Release method | Full / gradual / batched |
| Dependencies | {Prerequisites and dependencies} |
| Rollback plan | {How to roll back if something goes wrong} |
| Launch date | {Target date} |
```

---

## Optional sections

These sections are only included when the project type warrants them.
They are NOT boilerplate to fill for every project.

| Section | Activated when | Project type |
|---------|---------------|-------------|
| §4.0 User Flow Overview | Multiple pages, funnel, conversion path | Cross-page flow |
| §4.0 User Segment Definition | Different segments, personalization | Segmented |
| §4.5 Multi-language / Localization | Multi-language support needed | Any with i18n |
| §4.6 Content / Asset Specifications | User-uploaded or managed content | Content-heavy |
| SRD §5.4 Phasing | Multi-phase delivery | Holistic optimization |

If a section is not activated, omit it entirely from the output.
Do not include empty optional sections.

---

## Section guidelines

**§2 Background:** Keep this to 1-2 paragraphs. Its job is to provide
context, not to re-argue the case (that's what the SRD is for).

**§4.4 Backend / API Requirements:** Split into two layers by design.
PM fills business-level description; dev lead fills technical details.
Mark the dev section with `> ⚠️ The following is to be completed by the dev lead`.

**§6 Non-Functional Requirements:** For US-facing products, always include §6.3 ADA.
For homepage/high-traffic pages, always include §6.1 and §6.4.

**§7 Launch Strategy:** Keep it brief. If there's an A/B test, the launch
strategy should reference §5.2.

---

## Acceptance criteria format

When including acceptance criteria in §4.1, use testable checkbox items:

Good: `- [ ] When there are 6 videos, the previous/next buttons are grayed out and not clickable`
Bad: `- [ ] Pagination buttons work correctly`

Each criterion should be independently verifiable by QA.

---

## Responsibility matrix

| Section | PM | Design | Dev |
|---------|:--:|:------:|:---:|
| 1. Revision History | R | — | — |
| 2. Background | R | C | I |
| 3. Overview | R | C | I |
| 4.0 User Flow / Segments | R | C | C |
| 4.1 Frontend Requirements | R | R | C |
| 4.2 Data / Business Logic | R | I | C |
| 4.3 Admin / CMS | R | C | C |
| 4.4 Backend (business layer) | R | I | C |
| 4.4 Backend (technical layer) | I | I | R |
| 4.5 Multi-language / Localization | R | C | C |
| 4.6 Content / Asset Specifications | R | R | I |
| 5.1 Event Tracking | R | I | C |
| 5.2 A/B Testing | R | I | C |
| 6.1 Performance | C | I | R |
| 6.2 Degradation / Fault Tolerance | C | I | R |
| 6.3 ADA | C | R | C |
| 6.4 SEO | R | C | C |
| 6.5 Security | I | I | R |
| 7. Launch Strategy | R | I | C |

R = Writes it · C = Reviews it · I = Kept informed
