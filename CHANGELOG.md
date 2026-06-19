# Changelog

## [0.2.0] - 2026-06-20

### Added

- **5-state exploration cycle per D**: S1 divergent exploration → S2 first-principles convergence → S3 falsification challenge → S4 answer scoring → S5 integrated delivery. Each D is now a coaching session, not a linear questionnaire.
- **Industry-standard answer scoring**: Insufficient / Basic / Excellent with custom rubrics per question point. Insufficient blocks progress.
- **Falsification challenges**: Every prompt includes S3 counterfactual challenges that actively try to disprove the user's conclusions.
- **First-principles anchors**: Physical mechanism, design assumptions, control loop, human factors, and organizational layer追问 chains at key investigation nodes.
- **Exploration direction matrices**: Each D has 5-12 exploration directions with concrete example questions. Agent tracks covered/uncovered angles and prioritizes gaps.
- **Dual root cause system**: Technical Root Cause (TRC) + Managerial Root Cause (MRC, 4 elements: Management System, Business Processes, Personnel, Organization) + Escape Point — per ASQ/MAHLE/BSH standards.
- **Poka-Yoke hierarchy enforcement**: elimination > detection > mitigation. Every PCA must be classified.
- **Statistical evidence requirements in D6**: Cpk≥1.33, confidence intervals, Red Rabbit testing, plan-vs-actual consistency check.
- **D5 Verification vs D6 Validation** distinction with separate criteria for each.
- **D7 Yokoten + four-document sync** (FMEA/Control Plan/SOP/drawings) requirements.
- **D8 Truth Chain encoding + uncertainty declaration + meta-learning**.
- **Basic/Excellent dual deliverable templates** for every stage.
- **42 prompts rewritten** from ~500B to 2-8KB each with full S1-S5 structure.
- **9 methodology docs rewritten** to 5-10KB each with exploration matrices and first-principles anchors.
- **Industry standards referenced throughout**: ASQ, Ford 8D, IATF 16949, AIAG CQI-20, VDA 8, MAHLE, BSH.

### Changed

- SKILL.md: replaced linear workflow with 5-state cycle model.
- AGENTS.md: added exploration direction matrices, scoring dimensions, decision rules, and first-principles追问 examples per D.
- gates.md: added scoring-based gate rules (Insufficient blocks progress at any D).
- deliverables.md: Basic + Excellent templates for all 9 stages.
- All methodology and prompt files: complete rewrite from v0.1.0 skeleton.

### Removed

- Nothing. All v0.1.0 content was expanded, not deleted.

## [0.1.0] - 2026-06-19

### Added

- Initial release: D0-D8 methodology, 42 question-point prompts, gate checklists, deliverables
- Pure markdown format, zero Python, zero dependencies
- Stateless skill design for agent marketplaces
