# Post-ChangeSet current status

Status date: 2026-08-11

## Decision status

Do not execute another ChangeSet yet. CS-03 and CS-04 passed Round 1; CS-01, CS-03 and CS-04 passed Round 2. After those acceptances, another local conversation updated the article-wide requirements and expanded the ordinary English-revision loading route. The prior behavior results remain valid evidence for the tested stack, but they do not validate the newly expanded current stack.

| ChangeSet | Current status | Evidence |
|---|---|---|
| CS-01 | EXECUTED_AND_ACCEPTED_UNDER_TESTED_STACK; CURRENT_ROUTING_LATER_CHANGED | `execution/CS-01.checkpoint.json`, `execution/round2_acceptance.json` |
| CS-03 | EXECUTED_AND_ACCEPTED | `execution/CS-03.checkpoint.json`, `execution/round1_acceptance.json` |
| CS-04 | EXECUTED_AND_ACCEPTED | `execution/CS-04.checkpoint.json`, `execution/round1_acceptance.json` |
| CS-02, CS-05, CS-06, CS-07, CS-08, CS-09 | NOT_EXECUTED; NOT_AUTHORIZED | Earlier review packet plus current Web review |

No manuscript body, figure payload, model setting, general humanizer Skill or academic-humanizer Skill was changed by these three ChangeSets.

## What changed after Round 2

The accepted CS-01 checkpoint tested project `AGENTS.md` at SHA-256 `D16E18BB577D0E0474DBD4FCEED6170098785440B8AA6BE8E0862EF83FE97F86` and `revision_control_active.txt` at `BEAAAF01EBB2FBDC9343549EF8132D2B2027298EC99E59F1F10AF3D96F6D95D1`.

The current files now differ:

| Current source | Physical lines | Bytes | Current source SHA-256 |
|---|---:|---:|---|
| Project `AGENTS.md` | 69 | 5,227 | `30DF8EC2A4D5D86FADCA42B1B502970643E4BA0BE12EC920C55D38C25C5F4E74` |
| `paper/总体指令.txt` | 6 | 4,520 | `3543931A58151F9026B7DC6378B6A162BF41E8FD6E3686B70DDFAEFB1377CA5A` |
| `paper/Codex执行基线.txt` | 255 | 22,529 | `35E2911E2C2D997076B161A98E67EF540DD8B78CA22FED9C08FD53D4D2C4797B` |
| `revision_control_active.txt` | 121 | 12,307 | `1893EE17DF0D5D9331C0983614DB92E817CA008759EC0C2B4B6B3D5CB67D295A` |
| `revision_control_active_mapping.json` | 47 | 4,592 | `B9138A55A077BCA65E646D8B15ED0A6BC2FACE7F497C10811D38AC214C9FC694` |
| `writing-conventions.md` | 61 | 3,437 | `FA4730F685A6EAD16DA09DFE167BB4A9F3A784DC93BCD86D730DBF7A5154D139` |

The current project routing requires an English-revision conversation to read `总体指令.txt`, `Codex执行基线.txt` and `revision_control_active.txt` in addition to the automatically applicable `AGENTS.md`. For academic manuscript work, `academic-humanizer` may then be triggered; the general humanizer is a separate Skill dependency in the tested configuration. File existence alone is not proof that every reference or script was loaded.

This is configuration drift after an accepted simplification: a 255-line execution baseline and a 121-line active control now coexist, while both repeat scientific boundaries, artifact authority, status and QA requirements. The immutable original instruction also remains in the default read route. The files may be justified individually, but the combined responsibilities have not been mapped or revalidated.

An exact-line comparison found no copied non-heading line of at least 12 characters between the five current sources. The concern is therefore not literal copy-paste. A simple topic-presence scan found the *Ursus* boundary in five sources, figure authorization in four, history routing in three, language-only no-new-caveat control in three, artifact authority in three, local-MALDI status in two and QA requirements in two. These counts are routing signals, not proof that every occurrence should be removed; Web review must distinguish necessary local reminders from behavior-equivalent restatement.

## Execution and validation record

Round 1 tested CS-03 and CS-04 on 9 cases. Acceptance recorded zero unsupported caveats, zero repeated caveats, zero template phrases, retained scientific constraints, preserved claim-evidence fidelity and no model-causality claim.

Round 2 tested CS-01 with CS-03 and CS-04 on 13 recorded paragraphs plus 2 no-edit controls. Acceptance recorded no archive read, zero unsupported or repeated caveats, preserved numeric and citation tokens, byte-identical no-edit controls, retained scientific constraints and no model-causality claim. Input tokens were 77.63% lower than Round 1, but the runs differed in case count and output volume, so this is not a controlled latency or model-parameter comparison.

The exact prompts, runners, schemas, outputs, acceptance records, checkpoints and rollback patches are in `execution/`. Static publication and integrity checks are in `STATIC_VERIFICATION.md`. The CS-01 rollback patch describes the tested routing only and may no longer apply cleanly to the current `AGENTS.md`; treat it as historical rollback evidence, not as a command to run now.

## Questions for Web GPT-5.6 Pro

1. Build an exact authority and overlap map for the current `AGENTS.md`, `总体指令.txt`, `Codex执行基线.txt`, `revision_control_active.txt`, writing conventions and academic-humanizer. Distinguish default read, task-triggered Skill and on-demand reference.
2. Decide whether CS-02 is now necessary. If yes, give the smallest rule-group diff and preserve every scientific hard constraint.
3. Decide whether a new governance ChangeSet is needed to prevent later conversations from casually adding default-loaded Markdown, copying rules across files or expanding active controls after acceptance. Use a new non-colliding ID and keep it `PROPOSED`.
4. For that governance proposal, consider a registry for each control file's role, authority, owner, read trigger and update condition; a prohibition on adding a default-loaded control file without explicit approval; a one-control-file-per-round update boundary; and a static drift check against accepted mappings. Recommend only controls justified by the evidence.
5. Reassess CS-07 as TEST_FIRST only. Given the user's request to minimize testing, say whether static evidence is sufficient to defer it or whether one bounded comparison is indispensable.
6. State which of CS-05, CS-06, CS-08 and CS-09 should remain deferred or unnecessary. Do not recommend a reasoning-effort change without controlled evidence.
7. If further execution is recommended, specify one next ChangeSet only, its exact files and lines, risk, independent rollback and one bounded validation gate. Do not prescribe repeated testing or bundled revisions.

Return a `REVIEW_ADDENDUM` with `CURRENT_STACK_FINDINGS`, `DRIFT_FINDING`, `CHANGESET_STATUS`, `NEXT_RECOMMENDED_CHANGESET`, `DO_NOT_CHANGE`, `EXACT_DIFF_PLAN`, `MINIMAL_VERIFICATION`, `ROLLBACK` and `ACCEPTANCE_CRITERIA`. Every unexecuted recommendation remains `PROPOSED` until the user explicitly approves its ID.
