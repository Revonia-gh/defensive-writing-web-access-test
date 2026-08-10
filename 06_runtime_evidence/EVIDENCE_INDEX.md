# Runtime evidence supplement

This directory supplements the earlier public review package with the actual local rule stack and one observed manuscript-humanization run. Redaction is deliberately narrow: API or access secrets, email addresses, direct personal names, student identifiers, local account names, and private path roots are removed. Research topics, specimen identifiers, scientific constraints, historical order, repeated rules, timestamps, model settings, and machine-check results are retained.

## Reading order for GPT-5.6 Pro

1. `02_revision_control/revision_control_limited_redaction.txt`: all 432 physical lines, including active rules and chronological history.
2. `01_effective_rules/`: current user-level rules, project rules, and writing conventions with their original structure.
3. `03_skills/humanizer/SKILL.md` and `03_skills/academic-humanizer/SKILL.md`: the general Skill and academic controlling overlay used in the observed run.
4. The existing repository files under `03_skills/aigc-reduce/`, followed by `03_skills/aigc-reduce/references/detection-principles.MISSING.md`.
5. `04_configuration/config_limited_redaction.toml` and `04_configuration/effective_loading_notes.md`.
6. `05_reproducible_task/`: exact source/revision pairs, run provenance, verification, and a reconstructed replay prompt.
7. `06_cases/`: five focused evaluation cases. The unfiltered set of all 13 changed paragraphs remains in `05_reproducible_task/change_log_exact_limited_redaction.json`.

## Evidence status

| Requested evidence | Status | File |
|---|---|---|
| Complete `revision_control.txt` | Available, limited redaction only | `02_revision_control/revision_control_limited_redaction.txt` |
| User-level `humanizer` Skill | Available, byte-identical after LF normalization; no redaction required | `03_skills/humanizer/SKILL.md` |
| `detection-principles.md` | Missing from every searched local Skill and repository location | `03_skills/aigc-reduce/references/detection-principles.MISSING.md` |
| Actual Codex configuration | Available with account and private path roots redacted | `04_configuration/config_limited_redaction.toml` |
| Actual loading record or reproducible task | Partial observed record plus replay package | `05_reproducible_task/` |
| Real defensive-writing before/after cases | Five focused cases plus all 13 unfiltered changes | `06_cases/` and the exact change log |

## Causal limits

- The current configuration records `gpt-5.6-sol` with reasoning effort `max`.
- The observed humanization run occurred on 2026-08-04. Its per-run reasoning effort was not separately recorded, so the output must not be presented as proof of a `max` effect.
- No current-stack/lean-stack by max/xhigh four-cell experiment has been run.
- The historical prompt was not preserved verbatim. `prompt_reconstructed.md` is a replay prompt derived from the retained provenance and change log, not a claimed transcript.
- `aigc-reduce` was inspected and explicitly rejected for the observed run; it was not applied to the 13 paragraph changes.

`source_manifest.json` records original byte counts, physical line counts, source SHA-256 hashes, output hashes, and redaction-marker counts without publishing original private paths.
