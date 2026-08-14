# Current manuscript review packet

## Snapshot status

This directory contains the limited-redaction manuscript review package updated on 2026-08-14. Begin with [`HANDOFF.md`](HANDOFF.md), which records the current revision state, verified artifacts, scientific boundaries, and rollback route.

Current manuscript artifacts:

- [`manuscript/paper_current_limited_redaction.html`](manuscript/paper_current_limited_redaction.html): self-contained English preview with embedded figures.
- [`manuscript/paper_current_limited_redaction.qmd`](manuscript/paper_current_limited_redaction.qmd): authoritative public review text and QMD structure.
- [`manuscript/chinese_thesis_limited_redaction.docx`](manuscript/chinese_thesis_limited_redaction.docx): complete Chinese thesis copy for checking meaning, evidence sequence, tables, and original wording.

Only identity, institution, student identifier, account/path metadata, and access secrets are within the redaction scope. Scientific details, sample identifiers, numerical results, citations, references, evidence boundaries, and scholarly authors are retained.

## Recommended reading order

1. [`HANDOFF.md`](HANDOFF.md): current state, verified artifacts, boundaries, pending work, and rollback.
2. [`manuscript/paper_current_limited_redaction.html`](manuscript/paper_current_limited_redaction.html): readable English preview.
3. [`manuscript/paper_current_limited_redaction.qmd`](manuscript/paper_current_limited_redaction.qmd): current English wording and QMD structure.
4. [`manuscript/chinese_thesis_limited_redaction.docx`](manuscript/chinese_thesis_limited_redaction.docx): complete Chinese thesis reference copy.
5. [`context/confirmed_motivation.md`](context/confirmed_motivation.md) and [`context/confirmed_contribution.md`](context/confirmed_contribution.md): confirmed argument and contribution.
6. [`context/revision_control_active.txt`](context/revision_control_active.txt): the only compact current execution-state authority.
7. [`guidance/project_AGENTS_limited_redaction.md`](guidance/project_AGENTS_limited_redaction.md): non-negotiable project rules.
8. [`guidance/academic-humanizer_SKILL.md`](guidance/academic-humanizer_SKILL.md) and [`guidance/writing-conventions.md`](guidance/writing-conventions.md): conservative academic-language guidance.
9. [`guidance/overall_instructions_limited_redaction.txt`](guidance/overall_instructions_limited_redaction.txt) and [`guidance/codex_execution_baseline_limited_redaction.txt`](guidance/codex_execution_baseline_limited_redaction.txt): provenance and an on-demand checklist, not competing current-state authorities.
10. [`guidance/aigc-reduce_SKILL.md`](guidance/aigc-reduce_SKILL.md): supporting diagnostic material only.
11. [`candidate_source_manifest.json`](candidate_source_manifest.json): source/public hashes, sizes, line counts, and redaction provenance.

## Authority map for review

- The QMD is authoritative for the wording currently under review.
- The two confirmed-context files and `revision_control_active.txt` define the accepted argument, evidence roles, scientific boundaries, and current decisions.
- `project_AGENTS_limited_redaction.md` defines non-negotiable project rules.
- `academic-humanizer_SKILL.md` and `writing-conventions.md` govern language revision, but neither authorizes new facts, experiments, citations, caveats, or stronger or weaker claims.
- The overall instructions and execution baseline provide provenance. Historical or superseded entries must not displace the active control.
- `aigc-reduce_SKILL.md` is included so an independent reviewer can inspect the full rule stack. It is not authority to optimize an AI-detector score, meet a fixed modification rate, or rewrite text mechanically.

If two files appear to conflict, preserve scientific facts and evidence boundaries, follow the active current-state source, and report the conflict explicitly instead of silently combining the rules.

## Scope and exclusions

This packet supports an independent review of argument structure, paragraph logic, scientific English, terminology, concision, and defensive-writing patterns.

- The HTML is a self-contained preview. The QMD retains relative image links; the repository does not contain a separate image payload directory.
- The Chinese Word file is provided for source comparison. Identity-bearing logos and signatures are blanked in the public copy; scientific figures are preserved.
- The QMD YAML does not declare a bibliography or CSL file. The current numbered reference list is embedded in the QMD.
- No private source manuscript, figure, Word file, Skill, or original instruction file was modified to create this package.
- Review in chat first. Do not edit the repository or treat recommendations as approved manuscript changes unless the user later gives explicit authorization.

Use [`WEB_REVIEW_PROMPT.md`](WEB_REVIEW_PROMPT.md) as the handoff prompt.
