---
name: academic-humanizer
description: Revise or audit English scientific and academic manuscripts so they read naturally while preserving claims, evidence, citations, terminology, numerical data, and disciplinary register. Use for abstracts, introductions, methods, results, discussions, conclusions, captions, reviewer responses, or requests to reduce AI-like phrasing in research writing.
---

# Academic English humanizer

Use the general `humanizer` pattern catalogue when available. Apply this skill as the controlling overlay for academic text whenever the two sets of instructions conflict.

## Non-negotiable boundaries

1. Preserve every scientific claim and its strength. Keep facts, numbers, units, ranges, thresholds, statistical notation, sample IDs, figure and table references, citation numbers, quotations, dates, taxonomic names, and stated limitations unchanged unless the user explicitly authorizes a substantive correction.
2. Never invent a factual anchor, experimental detail, parameter, exception, source, author judgement, uncertainty statement, observation, or citation. If the source lacks needed specificity, flag the gap after the revision.
3. Optimize for credible scholarly prose, not a detector score. Do not use detector-scored best-of-N selection, paraphrase chains, decoding-temperature manipulation, embedding-guided substitutions, disfluency injection, deliberate errors, watermark manipulation, or fabricated personal voice.
4. Keep the disciplinary register. Do not add first-person reactions, second-person address, humour, slang, rhetorical punchlines, conversational fragments, or emotional language. Do not force active voice when passive voice is conventional or keeps the scientific actor appropriately backgrounded.
5. Make the smallest change that fixes a demonstrated problem. Do not globally replace a word because it appears on an AI-vocabulary list; judge clusters, function, and context.

## Workflow

### 1. Freeze the evidence layer

Before rewriting, record or protect:

- all numbers, units, equations, symbols, thresholds, confidence language, and statistical expressions;
- all in-text citations, reference numbers, figure and table numbers, captions, sample identifiers, and accession identifiers;
- canonical technical terms and Latin taxonomic names;
- qualifiers that encode epistemic strength, including `may`, `suggest`, `consistent with`, `associated with`, and stated limitations;
- section function and paragraph-level claim order.

Treat this inventory as a validation contract, not material to paraphrase.

### 2. Diagnose before editing

Flag specific spans and explain why they need revision. Look for clusters rather than isolated words:

- significance inflation or promotional claims unsupported by data;
- vague attribution where a citation or named source is required;
- generic evaluation sentences that add no evidence or mechanism;
- participial tails that repeat or over-interpret the main clause;
- synonym cycling that changes a stable scientific term;
- formulaic transitions, forced tricolons, mirrored syntax, or repeated paragraph templates;
- redundant restatement across Results, Discussion, and Conclusion;
- uniformly similar sentence openings or several consecutive sentences with the same grammatical shape;
- chatbot framing, revision-process narration, or reader-address artefacts.

Do not flag correct academic vocabulary, necessary logical connectives, passive voice, repeated canonical terminology, standard reporting formulas, or disciplined hedging merely because they are formal.

### 3. Revise conservatively

- Replace inflated framing with the concrete, source-supported claim.
- Name a cited source when the source text provides it; otherwise preserve the citation or flag the attribution gap.
- Keep one canonical label for each specimen, taxon, method, index, tissue, and analytical category.
- Remove filler and duplicate explanation while retaining the full argumentative step.
- Vary sentence rhythm only when syntax is mechanically repetitive. Do not force fragments, extreme sentence-length ranges, or arbitrary word-count targets.
- Preserve connectives that express causation, contrast, concession, sequence, or inference. Remove only decorative or repetitive transitions.
- Keep uncertainty proportional to the evidence. Never strengthen or weaken a claim merely to sound more direct.
- Prefer precise nouns and verbs, but do not replace established technical terms with colloquial synonyms.

### 4. Run a literal language audit

Re-read the completed revision rather than relying on memory. Check and report hits for:

- unsupported `crucial`, `pivotal`, `groundbreaking`, `remarkable`, `comprehensive`, or equivalent significance claims;
- `it is important to note`, `it is worth mentioning`, generic `this highlights`, and chatbot preambles or closers;
- negative-pivot formulas such as `not just X but Y` or `not X; rather Y`;
- repeated three-part lists or consecutive parallel sentence openings;
- vague `studies show`, `experts argue`, or `researchers believe` without traceable attribution;
- newly introduced facts, names, numbers, dates, citations, examples, or interpretations.

Run one residual-pattern audit after the first revision. Correct supported findings once, then stop. Repeated loops risk semantic drift and over-editing.

### 5. Validate scientific fidelity

Compare source and revision and confirm:

- exact numerical and citation preservation;
- unchanged claim direction and evidential strength;
- unchanged specimen, taxon, method, tissue, figure, table, and reference mappings;
- no lost limitation, causal condition, exception, or comparison boundary;
- no accidental shortening that removes evidence or reasoning;
- no new contradiction between Abstract, Results, Discussion, Conclusion, tables, captions, and references.

If any check fails, restore the source wording for that span and revise more narrowly.

## Project-specific controls (public-review copy)

The original local Skill contains manuscript-specific controls. In this public-review copy, identifying study details are removed while the behavioral constraints are retained:

- Preserve the manuscript's required scientific naming convention.
- Keep control-group terminology consistent with the source rules.
- Exclude any sample explicitly designated as out of scope by the source rules.
- Avoid em dashes in body text and keep `we`, `this study`, and equivalent self-reference sparse.
- Preserve the Introduction structure and taxonomic distinctions specified by the source manuscript.
- Do not modify image content without user confirmation.
- For Word changes, follow the project `docx-lifecycle` workflow and preserve formatting, figures, tables, relationships, and XML validity.

## Deliverable

For proposed revisions, provide the complete original passage, diagnosed issue, complete revised passage, and reason. For an authorized file edit, retain a traceable change record and report validation results. Do not output only a detector-oriented score.

## Method provenance

The audit ordering, literal re-scan, single residual-review loop, register calibration, and warning against repeated light paraphrase were adapted and narrowed from `harshaneel/humanize` at commit `4ec797314537ec9c2105f276d4561d240a0390ba`. Detector-evasion procedures, fabricated specificity, forced disfluency, and non-academic voice injection were intentionally excluded.
