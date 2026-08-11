# Runtime evidence supplement

This directory contains the original runtime supplement and a later post-ChangeSet snapshot. Redaction is deliberately narrow: API or access secrets, email addresses, direct personal names, student identifiers, local account names, and private path roots are removed. Research topics, specimen identifiers, scientific constraints, historical order, repeated rules, timestamps, model settings, and machine-check results are retained.

## Reading order for GPT-5.6 Pro

1. `07_post_changeset_review/CURRENT_STATUS.md`: current decision state, later configuration drift and questions for the next Web review.
2. `07_post_changeset_review/current_stack/`: the current three-file control route, project rules, writing conventions and CS-01 migration map.
3. `07_post_changeset_review/execution/`: CS-01/03/04 checkpoints, rollback patches and both validation rounds.
4. `02_revision_control/revision_control_limited_redaction.txt`: the untouched 432-line historical archive.
5. `01_effective_rules/`: the pre-ChangeSet rule snapshot; do not label it current.
6. `03_skills/humanizer/SKILL.md` and `03_skills/academic-humanizer/SKILL.md`: unchanged Skill evidence used in the observed run.
7. The existing repository files under `03_skills/aigc-reduce/`, followed by `03_skills/aigc-reduce/references/detection-principles.MISSING.md`.
8. `04_configuration/config_limited_redaction.toml` and `04_configuration/effective_loading_notes.md`: configuration snapshot, not proof of run-specific causality.
9. `05_reproducible_task/` and `06_cases/`: original run evidence and focused cases.

## Evidence status

| Requested evidence | Status | File |
|---|---|---|
| Complete `revision_control.txt` | Available, limited redaction only | `02_revision_control/revision_control_limited_redaction.txt` |
| User-level `humanizer` Skill | Available, byte-identical after LF normalization; no redaction required | `03_skills/humanizer/SKILL.md` |
| `detection-principles.md` | Missing from every searched local Skill and repository location | `03_skills/aigc-reduce/references/detection-principles.MISSING.md` |
| Actual Codex configuration | Available with account and private path roots redacted | `04_configuration/config_limited_redaction.toml` |
| Actual loading record or reproducible task | Partial observed record plus replay package | `05_reproducible_task/` |
| Real defensive-writing before/after cases | Five focused cases plus all 13 unfiltered changes | `06_cases/` and the exact change log |
| Executed CS-01/03/04 records | Available with prompts, outputs, acceptances, checkpoints and rollback patches | `07_post_changeset_review/execution/` |
| Current post-acceptance control stack | Available with limited redaction | `07_post_changeset_review/current_stack/` |
| Post-acceptance drift status | Available; prior tests do not validate the expanded stack | `07_post_changeset_review/CURRENT_STATUS.md` |

## Causal limits

- The current configuration records `gpt-5.6-sol` with reasoning effort `max`.
- The observed humanization run occurred on 2026-08-04. Its per-run reasoning effort was not separately recorded, so the output must not be presented as proof of a `max` effect.
- No current-stack/lean-stack by max/xhigh four-cell experiment has been run.
- The historical prompt was not preserved verbatim. `prompt_reconstructed.md` is a replay prompt derived from the retained provenance and change log, not a claimed transcript.
- `aigc-reduce` was inspected and explicitly rejected for the observed run; it was not applied to the 13 paragraph changes.

`source_manifest.json` records original byte counts, physical line counts, source SHA-256 hashes, output hashes, and redaction-marker counts without publishing original private paths.

`07_post_changeset_review/source_manifest.json` provides the same traceability for the current control stack and executed ChangeSet evidence.
