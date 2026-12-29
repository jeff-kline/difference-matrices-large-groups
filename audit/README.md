# Review record

This folder holds the reviews that bear on the paper. All of them are process-separated AI reviews or informed checks by AI collaborators. No independent human expert has examined the proofs.

| Review | Who | What it covered | Result | What was done |
|---|---|---|---|---|
| [`inputs/codex-examination/`](inputs/codex-examination/README.md), index files | fresh Codex examiner | Theorem 4 and its lemmas: isolated attack, proof, revised passages | no gap that changes a conclusion | local changes in `index-delta.md` |
| same folder, round files | fresh Codex examiner | rounding, layers and completion, granted index one | checked, conditional on Theorem 4 | direct count in `count-delta.md` |
| same folder, count files | fresh Codex examiner | counts and the Latin square application, granted the listed inputs | deductions checked | changes in `count-delta.md` |
| [`reviews/codex-end-to-end.md`](reviews/codex-end-to-end.md) | one further fresh Codex examiner (model and effort inherited, not recorded) | the whole proof in dependency order, joins included, and the supplementary applications granted the cited sources | no unsupported step found; three clarifications requested | all three made |
| [`reviews/codex-claims-final.md`](reviews/codex-claims-final.md) | fresh Codex examiner | claims and credits in the paper, README and records, at commit 0fc5f7d; not proofs | PARTIAL: three required fixes and some optional ones | all applied afterwards |
| [`inputs/exchange/claude-replies-excerpt.md`](inputs/exchange/claude-replies-excerpt.md) | Claude, informed collaborator | short checks of single steps; in reply 001 the merger, for four rows and full lists | no break found; several repairs suggested | see the replies. These are a collaborator's checks, not examinations |
| [`reviews/lean-fidelity-codex-statements.md`](reviews/lean-fidelity-codex-statements.md) and [`reviews/lean-fidelity-codex.md`](reviews/lean-fidelity-codex.md), with a [recheck](reviews/lean-fidelity-codex-recheck.md) | fresh Codex examiner | version 1.1.0: the Lean definitions and statements against the paper, and the draft's passages about Lean at commit b6b14e0 | no defect in the statements examined; four faults of wording | all four corrected; see [`lean-prose-check.md`](lean-prose-check.md) |
| [`reviews/lean-fidelity-codex-coordinator.md`](reviews/lean-fidelity-codex-coordinator.md) | Codex, who wrote the Lean files | the same draft, as an internal check | agrees with the four findings | see above |

The three section examiners read their assigned parts of the earlier text in [`inputs/reviewed-source-first/`](inputs/reviewed-source-first/). Two of them rechecked selected revised passages, as recorded in `index-delta.md` and `count-delta.md`. The end-to-end examiner read the revised text in [`inputs/reviewed-source/`](inputs/reviewed-source/). The theorem numbers of the revised text agree with the paper. Section numbers in the paper are higher by one, because an introduction was added.

[`inputs/PRIORITY-klp-overlap.md`](inputs/PRIORITY-klp-overlap.md) records the comparison with Kuperberg, Lovett and Peled.

## Limits of the proof examinations

- The passages written or changed after the end-to-end reading, listed next. They had a claims check only, not a proof check; Codex, as a collaborator, also checked the translation argument.
- The bibliography and priority.

## Lean files (version 1.1.0)

Codex wrote the Lean files. Claude compared the statements of each round with the paper and ran the builds on GitHub; those are a collaborator's checks. The fresh examiner read the main statements and selected proofs, and did not rebuild anything.

## Changes after the end-to-end reading

- Added: the abstract, Section 1, the paragraph "What index one already gives" in Section 2, and the Role of AI section.
- Rewritten: "Related work" and "Method and credit" in Section 2, the opening paragraph of Section 12, and the bibliography.
- Clarified at the examiner's request: the freshness budget in Lemma 8, the comparison of $|B|/n$ with $\varepsilon_k$ in Section 7, and the compatibility assumption after Lemma 11.

No theorem, lemma or corollary changed its conclusion.

## Disposition of the collaborator's concerns

- Order of conditioning in the merger (reply 001, repairs 1 to 4): the proof in Section 5 states what is conditioned on in each comparison, and the fixed constant is explicit.
- Indices between the sparse and dense ranges (reply 011): Section 11 treats them separately, by sampling most of the columns and completing the remainder with Theorem 2.

## Attribution of results

Codex developed the proofs and the text of the technical sections. The idea of repairing a random subset by signed changes (Section 10) grew out of a suggestion by Claude, and Codex found the four-column exchange that carries it out. Claude also proposed a bounded version of the statement for unequal frequencies, which Codex strengthened and proved, and the translation argument in Section 2. The translation argument comes from a later message of the working exchange that is not in the excerpt filed here.

One link to a private working note was removed from the copy of `inputs/codex-examination/README.md`; the original's hash is in `inputs/original-hashes-before-redaction.sha256`. Relative links inside `inputs/` point into the working folder the files came from.
