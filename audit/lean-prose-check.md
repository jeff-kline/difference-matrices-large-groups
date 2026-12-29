# Check of the Lean statements and of every sentence about Lean (version 1.1.0)

29 December 2026 (UTC). One fresh Codex examiner, with no part in writing the Lean files or the text, read-only, no build. Reports as returned: [first pass on the statements alone](reviews/lean-fidelity-codex-statements.md), [full report on commit b6b14e0](reviews/lean-fidelity-codex.md), [recheck of commit 7084eeb](reviews/lean-fidelity-codex-recheck.md). Codex, who wrote the Lean files, made a separate [internal check](reviews/lean-fidelity-codex-coordinator.md).

The examiner found no defect in the statements it examined, agreed with every row of the README table, and gave small cases in which the assumptions hold together. It did not audit every formal proof line by line.

| # | Finding | Disposition |
|---|---|---|
| 1 | README: the assumption `ListPrinciple b B` was said to hold for large $n$ without bounds on $b$ and $B$ | Fixed; the recheck calls it resolved. |
| 2 | VERIFICATION.md overstated what the CI run rejects | Fixed in two steps. The text now names the warnings, the files scanned and the pattern used for `axiom`. |
| 3 | README, *What is new*: "the counts" should be "the logarithmic counts", since both endpoint counts are formalized | Fixed; the recheck calls it resolved. |
| 4 | Paper, *Formal verification*: the inequality between the margins of Theorems 3 and 4 was missing, then attached to the wrong case | Fixed in two steps. The text now states which assumption serves which case. |

Codex compared the final wording of findings 2 and 4 at commit 40a7205 and reported all four findings closed.

Verdict: CLEAN
