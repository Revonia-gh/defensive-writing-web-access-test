# Current manuscript review handoff

- Date: 2026-08-14
- Branch: `agent/add-runtime-evidence`
- Draft PR: <https://github.com/Revonia-gh/defensive-writing-web-access-test/pull/3>

## Start here

1. Open [`manuscript/paper_current_limited_redaction.html`](manuscript/paper_current_limited_redaction.html) for the current self-contained English preview.
2. Use [`manuscript/paper_current_limited_redaction.qmd`](manuscript/paper_current_limited_redaction.qmd) as the authoritative editable English text.
3. Consult [`manuscript/chinese_thesis_limited_redaction.docx`](manuscript/chinese_thesis_limited_redaction.docx) when the English wording, evidence sequence, table design, or original Chinese meaning is uncertain.
4. Read [`context/revision_control_active.txt`](context/revision_control_active.txt), [`context/confirmed_motivation.md`](context/confirmed_motivation.md), and [`context/confirmed_contribution.md`](context/confirmed_contribution.md) before proposing further changes.

## Current revision state

The English manuscript has received one bounded language revision. The revision reduced repeated defensive wording, removed several abstract or invented-sounding labels, clarified subjects and comparisons, and made the Abstract and Conclusion more direct. The scientific facts, numerical tokens, citation-marker sequence, reference list, main table, sample identifiers, taxonomy, and figure links were retained. Figure payloads were not edited.

Remaining caveats are concentrated in the dedicated limitations discussion or in method/reporting statements where they change interpretation. Further editing should be selective: identify an exact unclear sentence, explain the problem, and preserve its evidence strength when revising it.

## Scientific boundaries that must remain

- The project specimen is first described as catalogued as "cave bear" (*Ursus* sp.); its species is unresolved.
- No Meiling-Zhaoyangshan fossil has local MALDI-TOF-MS evidence.
- Project *Ursus* sp. FTIR and MALDI records derive from separately sampled preparations of the same source specimen and corresponding tissue.
- Preserve the mappings CKPT1 to CROC_PLATE_01 and GLP-4 to CROC_PLATE_02.
- The Crocodylidae reference-table gap does not justify treating zero matches as biological collagen absence.
- AmI/P ranks candidates within tissue groups. IRSF and C/P describe mineral alteration. Their literature-reference overlap is descriptive rather than a new joint threshold.
- Preserve substantive counterexamples, reporting limitations, and claim-specific qualifications; do not add routine disclaimers elsewhere.

## Verified artifacts

- English QMD SHA-256: `0D28B2ADE30839E6409889F2AB50F065B90A8D6C2BDEAD6C6E114903E7B0B1AD`
- English HTML SHA-256: `D9CFABD7E1D55688082359BD7FAFF613C1DAB75CD9AD52979FE2FD33B4240D27`
- Chinese Word SHA-256: `36C575960DEC6365555D77EFA3CBF536E79EA0EEE3B937ED2B0E604F7F9147BB`
- HTML contains 20 embedded figures, 20 figure captions, one main table with eight data rows, and 44 numbered references.
- QMD retains the starting table block, reference block, citation-marker sequence, and all 20 image paths.
- The Chinese Word copy opens as a valid 46-page document with eight tables and 24 media items. Twenty scientific images are byte-identical to the private source; four identity-bearing logo/signature images were replaced by blank images of the same dimensions.

The public Word copy redacts personal names, student identifier, school or institutional identity, private path/account metadata, and document-author metadata. Scholarly authors in the bibliography, scientific content, data, sample identifiers, tables, and scientific figures remain.

## Pending work

- Review only the remaining sentences that are genuinely unclear, overly defensive, repetitive, or artificially labelled.
- Check any proposed English revision against the Chinese thesis and the active scientific boundaries.
- Do not alter figures, add citations, change data, create a new threshold, or produce a revised English Word without explicit authorization.
- Treat the private canonical QMD as the editing source; this repository is a limited-redaction review copy.

## Rollback

The private pre-revision QMD is preserved at:

`<PROJECT_ROOT>/independent_english_revision_20260812/github_update_20260814/paper_before_8BA3C89B.qmd.bak`

Restore that file to the private canonical QMD location and render once with the approved Quarto version if rollback is required. Do not use the public redacted QMD as a private-source replacement.

## Short continuation prompt

> Read `07_manuscript_review/HANDOFF.md`, then review the current English QMD against the Chinese thesis and active control. Propose only high-value fixes for unclear, overly defensive, repetitive, or invented-sounding language; preserve every fact, value, citation, sample mapping, evidence boundary, table, and figure. Do not edit files until I confirm the proposed changes.
