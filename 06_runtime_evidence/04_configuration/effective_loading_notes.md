# Effective loading notes

## Configuration observed on 2026-08-11

- Model: `gpt-5.6-sol`
- Reasoning effort: `max`
- Service tier: `default`
- Project trust: the active project root is trusted.
- Enabled desktop effort choices include low, medium, high, xhigh, ultra, and max.

The complete limited-redaction TOML is in `config_limited_redaction.toml`. Runtime hashes, plugin enablement, and MCP settings remain visible because they are not API keys. User-home and project-root strings are placeholders.

## Rule-discovery classification

| Layer | Loading status for an English manuscript task | Evidence |
|---|---|---|
| User-level `AGENTS.md` | Discovered above the project | `../01_effective_rules/user_AGENTS_limited_redaction.md` |
| Project `AGENTS.md` | Discovered at project root | `../01_effective_rules/project_AGENTS_limited_redaction.md` |
| `revision_control.txt` | Project rule explicitly requires reading it before each English-revision execution | `../02_revision_control/revision_control_limited_redaction.txt` |
| Current Word master and necessary Chinese source | Project rule requires reading them for revision tasks | project `AGENTS.md` and revision control |
| `writing-conventions.md` | Project rule names it as the detailed writing reference; the observed run records active writing rules but does not retain a per-file read trace | `../01_effective_rules/writing_conventions_limited_redaction.md` |
| `academic-humanizer` | Task-triggered Skill; controlling academic overlay | `../03_skills/academic-humanizer/SKILL.md` |
| General `humanizer` | Used through the academic overlay when available | `../03_skills/humanizer/SKILL.md` |
| `aigc-reduce` | Project `.claude` reference, not part of the fixed Codex Skill stack; inspected but rejected in the observed run | existing `03_skills/aigc-reduce/` and provenance record |
| Skill references | Read on demand after a Skill is triggered, not automatically equivalent to fixed context | each Skill's own routing text |
| `aigc_scan.py` | Executable diagnostic script, not natural-language context by default | existing script and Skill instructions |

## Observed 2026-08-04 run

The retained provenance confirms that the project `AGENTS.md`, `revision_control.txt`, canonical English master, necessary Chinese-source passages, and active writing/document Skills were read. It confirms that general humanizer v2.9.1, `academic-humanizer`, and document-preservation rules were applied. It also confirms that `aigc-reduce` was inspected and not applied because it encouraged arbitrary modification targets and unsupported detail or uncertainty injection.

The record does not preserve a token-by-token prompt assembly, an exact ordered file-open trace, or the run-specific reasoning-effort value. These remain unknown and must not be reconstructed as facts.
