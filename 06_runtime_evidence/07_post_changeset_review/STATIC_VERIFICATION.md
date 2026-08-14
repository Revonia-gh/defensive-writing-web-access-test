# Post-ChangeSet static verification

Validation date: 2026-08-11

## Result

`PASS` for publication integrity, strict-privacy redaction, execution-record completeness and retained core scientific constraints. This was a static verification only. No model behavior test, manuscript revision or model/configuration change was run.

## Evidence generation and parsing

- `build_post_changeset_evidence.ps1` generated 22 limited-redaction source copies.
- Every generated target matched the output SHA-256 recorded in `source_manifest.json`.
- All 14 JSON files in the repository parsed successfully before final manifest generation, including the CS checkpoints, migration map, schemas, outputs and acceptance records.
- The current source hashes and normalized output hashes are recorded separately so line-ending normalization is not confused with source mutation.
- The untouched historical `revision_control.txt` remained at SHA-256 `E8EEE9CB7978778F3D88F456F899AFB1F78404E3CFACB707872F1BF9F480F756`.

## Executed ChangeSets

- Round 1 acceptance is `PASS` for CS-03 and CS-04: 9 cases, zero unsupported caveats, zero repeated caveats, zero template phrases, all scientific constraints retained.
- Round 2 acceptance is `PASS` for CS-01, CS-03 and CS-04: 13 recorded paragraphs plus 2 no-edit controls, archive not read, zero unsupported caveats, zero repeated caveats, numeric and citation tokens preserved, controls byte-identical and all scientific constraints retained.
- The checkpoints and rollback patches exist for CS-01, CS-03 and CS-04. CS-01's old routing patch is retained as historical rollback evidence and is not asserted to apply cleanly to the later `AGENTS.md`.
- No record claims that model tier, Pro mode or reasoning effort caused the writing behavior.

## Core constraints retained in the current stack

Literal checks confirmed the current active control still contains:

- Crocodylidae coverage of 0/11;
- absence of local Meiling-Zhaoyangshan MALDI-TOF-MS evidence;
- within-dataset, within-tissue AmI/P scope;
- the catalogue-label-only boundary for `catalogued as “cave bear” (*Ursus* sp.)`;
- absence of a located procedural, extraction or digestion blank;
- separate authorization for figure payload changes;
- the prohibition on adding facts, methods, limitations, uncertainty, citations or judgement during language-only revision.

The current public copies also retain the accepted CS-03 rule in project `AGENTS.md` and the accepted CS-04 evidence test in writing conventions.

## Overlap signal

- Exact comparison of trimmed non-heading lines at least 12 characters long found zero pairwise copied lines among project `AGENTS.md`, `总体指令.txt`, `Codex执行基线.txt`, `revision_control_active.txt` and writing conventions.
- Topic-presence checks nevertheless found the *Ursus* boundary in five sources, figure authorization in four, history routing in three, language-only no-new-caveat control in three, artifact authority in three, local-MALDI status in two and QA requirements in two.
- These counts support a semantic authority/role audit. They do not prove that each occurrence is redundant.

## Secret and identity scan

The final non-Git working-tree scan found zero disclosed values matching OpenAI-style keys, GitHub tokens, Slack tokens, AWS access-key identifiers, private-key headers, email addresses, `xsec_token` assignments, direct personal name, student identifier, local username, concrete Windows user paths or the private project root. Generic redaction code and placeholders are not treated as disclosed identity values.

## Interpretation limit

The two behavioral rounds validate the stack that their checkpoints identify. They do not validate the later three-file loading route. The next decision should therefore be a static Web review of authority, overlap and drift before any additional ChangeSet or bounded behavior test.
