# Review record

This folder holds the reviews that bear on the paper. All of them are process-separated AI reviews or informed checks by AI collaborators. No independent human expert has examined the proofs.

| Review | Who | What it covered | Result | What was done |
|---|---|---|---|---|
| [`inputs/codex-examination/`](inputs/codex-examination/README.md), index files | fresh Codex examiner | Theorem 4 and its lemmas: isolated attack, proof, revised passages | no gap that changes a conclusion | local changes in `index-delta.md` |
| same folder, round files | fresh Codex examiner | rounding, layers and completion, granted index one | checked, conditional on Theorem 4 | direct count in `count-delta.md` |
| same folder, count files | fresh Codex examiner | counts and the Latin square application, granted the listed inputs | deductions checked | changes in `count-delta.md` |
| [`reviews/codex-end-to-end.md`](reviews/codex-end-to-end.md) | one further fresh Codex examiner (model and effort inherited, not recorded) | the whole proof in dependency order, joins included, and the supplementary applications granted the cited sources | no unsupported step found; three clarifications requested | all three made |
| [`inputs/exchange/claude-replies-excerpt.md`](inputs/exchange/claude-replies-excerpt.md) | Claude, informed collaborator | short checks of single steps; the merger in reply 001 | no break found; several repairs suggested | see the replies. These are a collaborator's checks, not examinations |

The examiners read the text in [`inputs/reviewed-source/`](inputs/reviewed-source/). Its theorem numbers agree with the paper. Section numbers in the paper are higher by one, because an introduction was added.

[`inputs/PRIORITY-klp-overlap.md`](inputs/PRIORITY-klp-overlap.md) records the comparison with Kuperberg, Lovett and Peled.

## Not covered by any examiner

- The paper's abstract, Section 1 and the paragraph "What index one already gives" in Section 2, which were added after the reviews.
- The bibliography and priority.

## Attribution of results

Codex developed the proofs and the text of the technical sections. The idea of repairing a random subset by signed changes (Section 10) grew out of a suggestion by Claude, and Codex found the four-column exchange that carries it out. Claude also proposed a bounded version of the statement for unequal frequencies, which Codex strengthened and proved, and the translation argument in Section 2.

One link to a private working note was removed from the copy of `inputs/codex-examination/README.md`; the original's hash is in `inputs/original-hashes-before-redaction.sha256`. Relative links inside `inputs/` point into the working folder the files came from.
