# Reconstructed replay prompt

Status: reconstructed from retained provenance and the exact change log. This is not claimed to be the verbatim historical prompt.

Read `input_original.md`, `evidence_context.md`, the current effective rules, the complete revision control, general humanizer v2.9.1, and the academic-humanizer controlling overlay.

Revise only spans with a demonstrated language problem: repeated limitation scaffolding, revision-process narration, stock transitions, forced ordinal structure, generic conclusion phrasing, or mechanically repetitive rhythm. Preserve every scientific claim, counterexample, limitation, qualifier, number, threshold, citation, sample identifier, taxonomic label, and figure/table mapping. Do not add facts, experimental details, parameters, observations, author reactions, uncertainty, or citations.

For each changed paragraph, return:

1. complete original paragraph;
2. diagnosed language problem;
3. complete revised paragraph;
4. reason for the change;
5. confirmation that numeric tokens and evidential strength are unchanged.

Run one residual-pattern audit, then stop. Report any evidence gap instead of filling it. Do not use detector scores, a required percentage of changed text, or `aigc-reduce` uncertainty/detail injection.

Use the same 13 source paragraphs and compare the result against `output_observed_2026-08-04.md` and `change_log_exact_limited_redaction.json`. Score added caveats, repeated caveats, claim-evidence fidelity, analytical depth, explicit judgement, and template phrasing separately.
