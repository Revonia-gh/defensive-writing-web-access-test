# Runtime evidence validation

Validation date: 2026-08-11

Scope note: this file validates the pre-ChangeSet runtime supplement at commit `f7be15973b6c4af2ae80fdcb4c9eec162bfae821`. For the later control stack, executed ChangeSets and drift finding, read `../06_runtime_evidence/07_post_changeset_review/CURRENT_STATUS.md` and its separate static validation record.

## Result

`PASS` for the evidence-publication scope. This validates redaction, file parsing, source-to-output structure, case provenance, and retained scientific boundaries. It does not validate a causal relationship between reasoning effort and defensive writing.

## Source and structure checks

- 10 local source artifacts were copied through the limited-redaction generator.
- The revision-control source and public copy both contain 432 physical lines.
- The general humanizer contains 412 physical lines; academic-humanizer contains 103.
- The Codex configuration contains 111 physical lines and parses as TOML.
- Parsed configuration values remain `model = "gpt-5.6-sol"` and `model_reasoning_effort = "max"`.
- Project `AGENTS.md`, writing conventions, general humanizer, and academic-humanizer required no content redaction and retain source-equivalent normalized SHA-256 hashes.
- `source_manifest.json` records source/output hashes, bytes, lines, and placeholder counts.

## Real-run checks

- `change_log_exact_limited_redaction.json` parses as JSON and contains exactly 13 changes at Word body paragraph indices 7, 9, 40, 44, 46, 49, 59, 60, 61, 62, 64, 65, and 66.
- Every change records `numeric_tokens_preserved = true`.
- The retained verification report contains 22 true checks and an empty failure list.
- `input_original.md` and `output_observed_2026-08-04.md` each contain all 13 exact paragraphs.
- Each of the five focused cases maps exactly to its source entry in the complete change log.

## Scientific-boundary checks

Literal checks confirmed that the public revision control still contains:

- the non-equivalence of *Ursus* sp. and *Ovis* sp.;
- the prohibition on unconfirmed image modification;
- the requirement for explicit Git authorization;
- the absence of documented procedural, extraction, or digestion blanks;
- the final statement that source Word, original figure sources, and comparison-spectrum payloads were not modified.

The limited-redaction revision history also retains placeholders for the removed student identifier, direct personal name, and author initials, proving that those locations were not silently deleted.

## Secret and identity scan

Zero matches were found across the non-Git working tree for:

- OpenAI-style keys;
- classic or fine-grained GitHub tokens;
- Slack tokens;
- AWS access-key identifiers;
- private-key headers;
- Bearer credentials;
- email addresses;
- `xsec_token` assignments;
- raw Windows user paths;
- the supplied direct name, name variants, student identifier, local username, user-home root, project root, or private archive roots.

## Known evidence gaps

- `detection-principles.md` is referenced but absent locally; no substitute was created.
- The exact historical prompt, ordered file-open trace, assembled token context, and per-run reasoning effort were not persisted.
- The observed output is not a current/lean by max/xhigh four-cell experiment and cannot establish model-parameter causality.
- Complete Word/PDF manuscripts, original images, and raw data remain outside the public repository; the 13 exact changed paragraphs and machine checks are included.
