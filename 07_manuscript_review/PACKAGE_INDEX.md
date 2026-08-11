# Web independent-review packet

## Snapshot status

This directory is a text-only, limited-redaction snapshot prepared on 2026-08-11 after the user paused local English-manuscript revision. It preserves the latest draft for independent review; it does not imply that the language, logic, or argument has been accepted.

Canonical manuscript copy:

- File: [`manuscript/paper_current_limited_redaction.qmd`](manuscript/paper_current_limited_redaction.qmd)
- Local source SHA-256 at capture: `255972EF1668F556C08575B7554D7F00A43D9F3CAEABE68537392C86303E48A3`
- Public Git-blob SHA-256 after LF normalization: `EE1D232282B1832DED8A124306EE5A53694369192EFFDCF55543313E25A3ABB6`
- Physical lines: 415

Only the author identity and strictly private paths or identifiers were redacted. Scientific details, sample identifiers, numerical results, citations, references, qualifications, and the current wording were retained.

## Recommended reading order

1. [`manuscript/paper_current_limited_redaction.qmd`](manuscript/paper_current_limited_redaction.qmd): current manuscript wording and QMD structure.
2. [`context/confirmed_motivation.md`](context/confirmed_motivation.md): confirmed research motivation and argument sequence.
3. [`context/confirmed_contribution.md`](context/confirmed_contribution.md): confirmed contribution, evidence, missing evidence, and claim limits.
4. [`context/revision_control_active.txt`](context/revision_control_active.txt): the only compact current execution-state source.
5. [`guidance/project_AGENTS_limited_redaction.md`](guidance/project_AGENTS_limited_redaction.md): project hard constraints and governance.
6. [`guidance/academic-humanizer_SKILL.md`](guidance/academic-humanizer_SKILL.md): primary procedure for conservative academic-language revision.
7. [`guidance/writing-conventions.md`](guidance/writing-conventions.md): project-specific English and disciplinary conventions.
8. [`guidance/overall_instructions_limited_redaction.txt`](guidance/overall_instructions_limited_redaction.txt): high-level original requirements, for conflict tracing rather than routine loading.
9. [`guidance/codex_execution_baseline_limited_redaction.txt`](guidance/codex_execution_baseline_limited_redaction.txt): execution history and checklist; it is not a second current-state authority.
10. [`guidance/aigc-reduce_SKILL.md`](guidance/aigc-reduce_SKILL.md): supporting diagnostic material only. Its detector-oriented or fixed-change heuristics must not override scientific fidelity or require a target rewrite percentage.
11. [`candidate_source_manifest.json`](candidate_source_manifest.json): source/public hashes, byte counts, line counts, and redaction provenance.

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

- The rendered HTML, Word baseline, styles, images, and figure payloads are intentionally excluded. Figure captions and relative asset links remain in the QMD so their language and cross-references can still be reviewed.
- The QMD YAML does not declare a bibliography or CSL file. The current numbered reference list is embedded in the QMD.
- No source manuscript, figure, Word file, Skill, or local control file was modified to create this packet.
- Review in chat first. Do not edit the repository or treat recommendations as approved manuscript changes unless the user later gives explicit authorization.

Use [`WEB_REVIEW_PROMPT.md`](WEB_REVIEW_PROMPT.md) as the handoff prompt.
