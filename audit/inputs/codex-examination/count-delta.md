STAGE: PROOF-AUDIT (proportional recheck)

VERDICT: VERIFIED for the changed deductions, with the same designated inputs as count-proof.md.

CLAIM: Revised lifted greedy tracking, the unmixed entropy lower bound for compatible demands, and its dense even plex application.

EVIDENCE: The graph before each choice includes all past deletions. Its weighted codegrees can only decrease. The first increment uses this graph and freezes a removed vertex's old error, so the prior drift and bounded increment estimates apply with actual pre-step Delta. Centering just this increment against the full history gives a martingale difference even though the second increment depends on the same choice. Stopping at completed steps includes the crossing step. At a surviving clone at most t^{h−1} lifts of the chosen projection remain incident, each of weight at most 2m/D_*. Each nonzero extra loss uses up a different sibling. There are at most t−1 siblings, including when some have already been reserved or deleted. Thus total extra loss is bounded pathwise by 2m(t−1)/d_0 ≤ 2t(t−1), zero when t=1. Summing each vertex's increments and then taking the maximum charges this bound once. Azuma at n^0.7 has exponent n^{0.4−o(1)} since mh²=n^{1+o(1)}. The additive lifetime term is polylogarithmic, and the drift iteration factor is exp(O(h(1+log(M/T))))=n^{o(1)}. The resulting bound excludes crossing n^0.9. The clarification of the omission estimate leaves the original local inverse argument unchanged.

With compatible y and allowed discards as in the theorem, any feasible p already in the rounding interval gives exact means directly. The same concentration and repair bounds then apply without mixing. The information error √(nd)(log d)^{3/2} is bounded by hn√d(log d)^{3/2}. The logarithm of the Hamming ball fits the same bound, using radius O(hn√(d log d)) and N=nd ≤ d². Entropy subadditivity uses the feasible mean of a uniform solution after existence is proved. On the old table each label loses one of m cells, within m/16 eventually. Corrected probabilities retain fixed slack, hence satisfy m^{-1/32} slack eventually. Compatibility was established before the dense case. Substitution with old order m, d=m and h=3 gives exactly the asserted error.

COVERAGE: Changes only. No new calculation or proof of the auxiliary inputs.

DEPENDENCIES: Same as count-proof.md. In particular the direct inequality retains the theorem's compatibility hypothesis.

ERRATA: No defect found in the changes.

EXPOSURE: Compared advance to revision via unified diffs. Baseline SHA-256 values match count-proof.md. Revision SHA-256 values follow.
indices.tex 1de1cf773fced46bcab5d815539b8f08e139cec8c85b28e2307e13904ccd8ee8
trade.tex 7cbc7e1de5f1cd7d7892200b45c50588a39a232c6bd7fafafeac2241bb6673c6
plex.tex 1ff3932fbcddad8a1bedef9a792026a27ca6b2ac400d3561e8865bbcbe0bc797

RESOURCES: Within 90 wall seconds and 5 local CPU seconds allocated. Subsecond shell tool time, CPU unmetered. Only file comparison, hashing, report writing and reasoning.
