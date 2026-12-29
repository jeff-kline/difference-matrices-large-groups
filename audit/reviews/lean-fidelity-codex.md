STAGE: PROOF-AUDIT  
VERDICT: GAP  
CLAIM: Fidelity of the formalization and its description in release candidate `b6b14e0` against Lean `7a9e76a`. The gaps concern the release wording. No mathematical counterexample or defect in the examined Lean statements was found.

## Must fix

1. **README.md:59 omits restrictions on the matching premise.** The closing sentence says the predicates hold for large \(n\), without bounding \(b\) or \(B\) in `ListPrinciple b B`. With \(B\) equal to every column, even compatible full lists on arbitrarily large odd cyclic groups cannot be matched. Specify \(b\le\lfloor\epsilon_k n\rfloor\) and `LocalBan B εₖ`. `BannedSupply` already imposes the correct restriction.
2. **VERIFICATION.md:19 overstates CI enforcement.** The build script counts Lake warnings for the `DiffMat` build. The placeholder scan covers `DiffMat.lean` and `DiffMat/`, with a line-start pattern for `axiom `. The axiom check covers listed declarations. The separate audit invocation does not reject every warning. R14 succeeded with GitHub action deprecation warnings. Describe those checks precisely instead of promising failure on any warning or any new axiom.
3. **README.md:25 says the counts are unformalized.** Say “logarithmic counts” because exact endpoint counts and complement symmetry are formalized.
4. **paper/main.tex:348 omits the overlap premise.** `all_simple_indices` explicitly requires \(\alpha\le\epsilon\) in addition to the finite matching and interior hypotheses. Say that the finite instances are assumed and the eventual overlap is supplied outside Lean. The detailed README already acknowledges it.

## Evidence and coverage

| Numbered result | Finding |
|---|---|
| Lemma 6 | `balance_lists`, `paper_epsilon`, `loss_small`, `loss_from_bans` give the stated specialization. Choose \(\beta\) as the actual maximum local ban fraction. The explicit relative error is at most \(8h\theta/3\). Distinct labels in the same part have codegree zero. |
| Corollary 5 | `index_one_sylow`, `hall_paige_iff`, `extend_partial`, `residual_compatible`, `restore_columns` implement the criterion and completion under finite #4. The old representatives survive unchanged. Only new columns avoid \(B\). |
| Theorem 1 | `parity_necessary`, `capacity`, `count_zero`, `count_full`, `count_symmetry` require no supply. `simple_spectrum` uses an index-one array. `all_simple_indices` uses finite #4 on \(G\) and \(G\times C_2\), finite #3 on \(G\), and overlap. `repeated_sylow` needs only the two unbanned #4 instances. The alternative simple construction avoids #2. |
| Corollary 12 | Necessity follows at every order. The unrestricted row-growth existence range and estimates are not formalized. |
| Theorems 2, 3, 4, 10, 14, Corollaries 13, 15, Lemmas 7–9, 11 | No formal proofs of these statements found. `latin`, `orthogonal`, `orthomorphisms` prove the indicated array consequences only. |

`Row`, `Col`, `normCol`, `label`, `HasIndex`, `ExistsSimple`, and `ExistsIndex` preserve the paper’s orientation, common right normalization, multiplicity and cardinality conventions. `HallPaige` quantifies over every Sylow 2-subgroup. `Coherent` supplies inverse lists on reversed pairs. `CompatibleLists`, `Matches` and `CompatibleCounts` enforce equal totals, abelianized gradients and exact incidences as appropriate. `InteriorSupply` requires a single simultaneous fractional realization. `LocalBan` divides by the full star size. The lifted ban fraction is \(s/d\), with both numerator and denominator scaled by \(2^m\). Projection is simple by \(2<k\).

The growth hypothesis survives doubling \(n\). Since \(H+h^3=O(k^6)\), \(\log(1/\epsilon_k)=O(1+\log k)=o(\log n)\), while \(\log(1/\alpha)\ge\log n/64\). Overlap therefore holds eventually. The initial report’s \(C_2\), \(C_2^2\), \(C_3\) and constant middle-demand probes remain valid. The incompatible full lists in the obstructed branch do not imply a vacuous overall argument.

The [CI record](https://github.com/jeff-kline/difference-matrices-large-groups/actions/runs/52440332744) confirms success on `7a9e76a`. R14 reports zero Lake warnings and 124 standard-axiom checks. Its declaration lines match `evidence/lean-axioms.txt` byte-for-byte and match the theorem names in the source. The only change under `lean/` is the Lake package version. The paper diff against `v1.0.0` preserves all mathematical statements and proofs. Public release and DataCite timestamps agree with the history.

[AxiomMath’s unconditional declaration](https://github.com/AxiomMath/CFSG-applications/blob/main/unconditional/CFSGOutsideClean/HallPaige.lean), [PaperLib’s constructions](https://github.com/google-deepmind/formal-papers/tree/main/PaperLib/Combinatorics/BlockDesign), and [Wang’s counting project](https://github.com/zianyan233/random-hall-paige-counting) support the bounded credits. No external formalization was rebuilt.

## Dependencies and limits

Read the assigned README, paper, verification, admission, corrections and rescan passages. Examined the central existence, matching, projection, repetition and Latin proof bodies, selected auxiliary proofs, all extracted statements, workflow and R14 evidence. The complete balancing and group-theoretic proof bodies were not independently audited line by line. No local rebuild, independent proof of #3 or #4, investigation of human-review history, or exhaustive priority search was performed. The pending admission placeholders were excluded as directed.

EXPOSURE: Initial report SHA-256 `270e1943772e69beef2aa7b122199f0db1176c6b2be0faa1d6293f7f3b76c779`. Stage 2 used the specified draft, Git comparisons, local CI log, and public primary sources. No other reviews consulted.

RESOURCES: Allocated 360 wall seconds and 25 local CPU seconds, one core, plus a 90-second report-only allowance. CPU use was not separately metered. No Python, builds, installations or file edits.
