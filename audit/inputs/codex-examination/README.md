# Examination of the all-index argument

[Revised draft](../revision/difference-matrices.pdf) · [Source before review](../advance/main.tex) · [Statement packet](packet.tex)

Three separate fresh Codex contexts first attempted to break the stated results without the proofs. They saved their initial findings before examining the proofs. I checked the reported digests against the [initial hash record](INITIAL.sha256). Each then read an assigned proof and recorded its dependencies. The contexts share a model family, so shared blind spots remain. Reviewers could exchange precise premises in the proof stage. Claude contributed to the project and provided short advisory checks. No claim of independent human peer review, formal certification or priority is made.

| Part | Isolated attack | Proof check | Revised passages |
|---|---|---|---|
| Index-one theorem | [No counterexample found](index-initial.md) | [Argument checked](index-proof.md) | [Local changes](index-delta.md) |
| Rounding and layers | [No counterexample found](round-initial.md) | [Rounding checked, layers and completion conditional on index one](round-proof.md) | [Direct count](count-delta.md) |
| Counts and Latin squares | [No counterexample found](count-initial.md) | [Deductions checked given the listed inputs](count-proof.md) | [Lifetime cost and fixed-density application](count-delta.md) |

Initial searches were allocated 60 seconds wall time each. Proof checks were allocated 330 seconds each for the set and counting arguments and 290 seconds for rounding. Changed passages had 90 seconds each. Each stage allowed 5 local CPU seconds for file operations, with no computational searches. Exact per-process CPU use was not measured. The earlier [local experiments](../advance/check.log) and [separate finite checks](../checks/INDEX-ONE.md) illustrate steps. They are not inputs to the proofs.

## How the arguments fit together

I checked the following interfaces in the revised manuscript. This coordination pass is internal and does not add a fourth independent verdict.

1. The index-one proof establishes Theorem 4 under the stated ban and omission budgets. The auxiliary set in Sections 4–5 is built **before** using compatibility of the lists. Feasibility by dummy tuples proves that the reserve itself is compatible. Consequently Section 10 can use this construction even for groups where the full index-one lists fail compatibility. Compatibility is needed on the entire lifted demand when the greedy remainder is taken.
2. Theorem 4 supplies each layer of Theorem 2. A layer needs the omission bound (h+1)(δₖ n+3) ≤ εₖ n. The union of external and previously used columns costs at most εₖ d₀/2 per label in the simple case. The approach does not require a single reserve to work across layers. In the intermediate range the relative sampling error is at most (log n)⁻² = o(δₖ), and the maximum remaining demand and the per-label sample count each fit εₖ d₀/4. This justifies applying the same result to every successful sample.
3. In the small range each repeated input is a separate clone, and one input position at most is fixed in any merger column. Every other position is a reserved hole. Equal projections among two merger columns would force a shared hole in at least h−2 positions. Greedy columns have at most one reserve label. The total cost of excluding earlier projections is bounded on each trajectory by charging each nonzero extra loss at a surviving clone to a different sibling. This remains true after the preliminary deletions in the even Latin square. No independence between the two deletions at a step is assumed.
4. In the large range the uniform probability p ≥ εₖ/4 and p ≤ 1/2 has the slack needed for Theorem 3. Concavity gives the stated entropy maximum. The error divided by nt is at most O(d₀^(−1/64)/εₖ), which tends to zero under the row bound. Complementation exchanges endpoints, preserves compatibility and covers the other half. Corollary 12 uses the stronger direct estimate in the range where probability mixing is unnecessary.
5. The quantitative dense plex bound specifically uses equation (4), not the coarser headline error in Theorem 3. In the odd table of order m the old diagonal hits each row, column and symbol once. The residual multiset sums are compatible. The inverse adjusts constant probabilities by O(1/m), retaining fixed slack. Hence (4) gives the required error even after this ban. The universal upper bound uses only the Latin degree and codegree identities. Neither the square nor its extension depends on t.

## Scope

The large-uniform-index comparison appears in Section 12 and in the [prior-work note](../checks/PRIORITY.md). It is a separate literature deduction. The three proof reviews cover the principal theorem and its listed inputs and plex application. They do not jointly certify every supplementary application in Section 12, the bibliography, priority or any practical threshold. No theorem list expansion was made in the revision. The earlier 21-page copy and its checksums are unchanged.
