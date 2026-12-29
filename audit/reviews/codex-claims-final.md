**PARTIAL — claims audit of 0fc5f7d**

**Must fix**

- `paper/front.tex:6,10` and `README.md:11,15,22,26` need the admissibility restriction. Theorem 1 estimates the logarithm only for admissible \(0<t<n^{k-2}\). Inadmissible indices have zero solutions, and each endpoint has one. The Kuperberg–Lovett–Peled comparison likewise requires \(t\sigma_G=0\), even when both size bounds hold. See `paper/results.tex:12–25`, `paper/main.tex:334–342` and `audit/inputs/PRIORITY-klp-overlap.md:13–23`.
- `README.md:35` should credit Glebov and Luria with the **extremal asymptotic** at \(t=1\). The record does not support an exact extremal count. See `paper/plex.tex:2` and `audit/P1-SEARCH-LOG.md:23`.
- `audit/README.md:13,17–20` conflates the original section reviews with the revised source used for the end-to-end review. The original hashes in `audit/inputs/codex-examination/index-proof.md:39`, `round-proof.md:33` and `count-proof.md:37,41` differ from the revised hashes in `index-delta.md:19` and `count-delta.md:17–20`. Identify the missing original texts, distinguish the limited rechecks, and list the subsequent changes to Related work, Method and credit, the plex opening and the three clarifications. The section-number shift and theorem numbers are correct for the revised source.

**Other omissions and optional clarifications**

- `README.md:23` should distinguish Theorem 2’s multiset guarantee from its extra condition for distinct columns. The average deviation is measured in each part against a positive integer frequency. Theorem 3 requires one simultaneous fractional witness and permits fixed groups with growing row count (`paper/results.tex:44–59`).
- `audit/README.md:24` credits Claude for the translation argument. The excerpt supports the bounded proposal and signed repair suggestion (`audit/inputs/exchange/claude-replies-excerpt.md:139–156,174–180`) but omits the translation proposal. Preserve the credit and identify its source. The archive also contains no author approval record supporting `ADMISSION.md:13`.
- The collaborator’s merger check was for \(k=4,p=1\). Document the disposition of the conditioning and intermediate-range concerns (`audit/inputs/exchange/claude-replies-excerpt.md:72–83,93–95,168`, `paper/main.tex:144,158–172`, `paper/indices.tex:48–56`).

**Checks passed**

The abstract and README introduction agree. Section 1, the index-one result, partial extension, orthomorphism and Latin-square parameters agree with the statements. The PDF confirms Sections 1–13 and numbered results 1–15. Related work and Method and credit agree with `audit/P1-SEARCH-LOG.md:16–23`. The plex paragraph correctly restricts fixed density to integral multiplicities and gives one square per sufficiently large order (`paper/plex.tex:2–13`). All three clarifications requested in `audit/reviews/codex-end-to-end.md:13` appear in `paper/main.tex:116,209–216` and `paper/trade.tex:53–57`. The PDF hash matches `VERIFICATION.md:13`.

This was a claims and coverage comparison against the supplied archive and public standard. It did not rederive proofs, independently verify external sources or priority, or rebuild the PDF.
