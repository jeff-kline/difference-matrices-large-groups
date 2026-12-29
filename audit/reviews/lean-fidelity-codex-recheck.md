## Proportional recheck — `7084eeb`

**Verdict: two findings resolved, two substantially addressed with residual wording issues.**

| Passage | Sentence verdicts |
|---|---|
| README:25 | **Right**, all four sentences, read together with the linked detailed coverage. |
| README:34 | **Right**, all three sentences. |
| README:43 | **Right**, all three sentences. |
| README:47–51 | **Right**, all five table rows, including the cross-references to the qualifying details. |
| README:53–57 | **Right**, all seven sentences. Budget and human-review history are author disclosures, not independently established here. |
| README:59–67 | **Right**, all sentences. The matching bounds, finite supply predicates, overlap, proof coverage and exclusions agree with the previous examination. |
| paper/main.tex:348 | Sentences 1–3 **right**. Sentences 4–5 **misleading together**. Sentences 6–8 **right**. |
| paper/main.tex:351 | **Right**, all four sentences, subject to the same limits on author disclosures. |
| paper/main.tex:354 | **Right**, all three sentences, interpreting the second as referring to the mathematical results and paper proofs. |
| VERIFICATION.md:19 | Sentences 1–3 **right**. Sentence 4 **misleading**. Sentence 5 **right**. |
| VERIFICATION.md:21 | **Right**, all four sentences. The laptop statement is an author disclosure. |

### Disposition of prior findings

1. **Matching restrictions — resolved.** README:59 now specifies both \(b\le\epsilon_k n\) and the local ban bound.
2. **CI enforcement — partially resolved.** The warning scope and source locations are corrected. The scan still matches only `^axiom `, which does not guarantee detection of every axiom declaration. Replace “an `axiom` declaration” with “a line beginning with `axiom `”. The separate audited-declaration guarantee remains accurate.
3. **Counts — resolved.** README:25 now says “logarithmic counts.”
4. **Overlap — partially resolved.** The inequality and its eventual validity are present. “In the second case” can refer to repeated arrays, which require no overlap. Replace sentences 4–5 with “Existence with repetitions assumes Theorem 4. For simple arrays Lean also uses the existence part of Theorem 3 in the intermediate range when \(\sigma_G\ne0\), and assumes \(d_0^{-1/64}\le\epsilon_k\), which holds for large \(n\).”

Rechecked only the specified passages against the earlier audit. No builds, searches or edits.
