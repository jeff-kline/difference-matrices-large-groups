# Difference matrices of every index over large finite groups

Jeffery Kline

**Status: version 1.1.0 admitted 2026-12-29 (UTC).** Tag [`v1.1.0`](https://github.com/jeff-kline/difference-matrices-large-groups/releases/tag/v1.1.0), version DOI [10.5281/zenodo.25737881](https://doi.org/10.5281/zenodo.25737881), all versions [10.5281/zenodo.25736112](https://doi.org/10.5281/zenodo.25736112). The proofs were checked by process-separated AI reviews; no independent human expert has examined them. Admission is a release decision, not peer review. [Read the paper (PDF)](paper/main.pdf) · [Review record](audit/README.md) · [Release record](ADMISSION.md)

Write $k$ elements of a finite group $G$ in each column of an array, and for each pair of rows record the quotient of the two entries in every column. The array is a difference matrix of index $t$ if every pair of rows gives every group element exactly $t$ times. With three rows and $t=1$, existence is the Hall–Paige problem, posed in 1955 and since solved: such an array exists exactly when the Sylow $2$-subgroups of $G$ are trivial or noncyclic.

We show that for large groups the same condition suffices for any fixed number of rows. For every fixed number of squares, every sufficiently large group that satisfies the condition therefore supplies that many mutually orthogonal Latin squares, built from its own multiplication table.

For larger $t$, fix $k\ge3$ and let $G$ be sufficiently large. A $k$-row difference matrix of index $t$ exists exactly when $t$ is even or $G$ satisfies the Hall–Paige condition. Multiplying a column on the right by a group element does not change its quotients. If we allow only one column from each such class, the answer is the same for every $t$ up to the obvious limit $|G|^{k-2}$. We also find the logarithm of the number of such sets of column classes, for every index $0<t<|G|^{k-2}$ at which they exist, with an error of $o(1)$ per column used or, past the halfway point, per column left out.

The construction is flexible. If $G$ satisfies the Hall–Paige condition, every partial index-one array with at most $\varepsilon_k|G|$ columns and no repeated quotient extends to a full one, where $\varepsilon_k>0$ depends only on $k$. We also show that, for each large order, a single Latin square has the largest possible number of $t$-plexes on the logarithmic scale for every $t$ at once. A $t$-plex is a set of cells that meets every row, column and symbol $t$ times.

We give no explicit bound on how large the group must be. For a fixed number of rows $k\ge8$, a [theorem of Kuperberg, Lovett and Peled](https://arxiv.org/abs/1302.4295) already gives existence and sharper counts for indices passing the parity test in part of the range, for example when $t/|G|^{k-2}$ stays bounded away from 0 and 1. For large groups their size condition misses every fixed index and, for three to seven rows, every index. Our result covers the full range, including index one for every fixed number of rows.

## What is new

For three rows and index one, existence is the Hall–Paige theorem ([Wilcox](https://doi.org/10.1016/j.jalgebra.2008.11.033), Evans, and Bray and coauthors), and [Müyesser and Pokrovskiy](https://doi.org/10.1007/s00222-025-01328-x) gave a combinatorial proof for large groups. For four rows, the earlier results we found treat particular classes, such as cyclic, noncyclic abelian and nilpotent groups. Below, $k\ge3$ is fixed, $n=|G|$ is sufficiently large depending on $k$, and $h=k(k-1)/2$.

- **Index one (Theorem 4 and Corollary 5, principal result).** An index-one difference matrix with $k$ rows exists exactly when the Sylow $2$-subgroups of $G$ are trivial or noncyclic. More generally, lists of equal size at least $(1-\varepsilon_k)n$, one for each pair of rows, can be matched exactly when their sums in the abelianization are consistent, even if at most $\varepsilon_kn^{k-2}$ columns through each label are forbidden.
- **Every index (Theorem 1).** A difference matrix of index $t$ exists exactly when $t$ is even or $G$ satisfies the Hall–Paige condition. With columns distinct up to common right multiplication, this holds for every $0\le t\le n^{k-2}$. For $0<t<n^{k-2}$, whenever such sets of column classes exist, the logarithm of their number is determined with error $o(n\min(t,n^{k-2}-t))$.
- **Unequal frequencies (Theorems 2 and 3).** The quotient frequencies may differ from one label to another. For compatible demands (equal totals and consistent sums in the abelianization), there are two results. If in each part the frequencies are close on average to one positive integer, a multiset of columns realizes them, and the columns can be made distinct when no frequency is too large. If a single choice of fractional column weights, bounded away from 0 and 1, meets all of them, distinct columns realize them once $n^{k-2}$ is large, even for a fixed group with many rows. The second case uses four-column exchanges and no absorption.
- **Latin squares (Sections 12 and 13).** For each large order one explicit Latin square attains the maximum number of $t$-plexes on the logarithmic scale, for every $t$. For even cyclic groups, families of mutually nearly orthogonal cyclic Latin squares of any fixed size exist at every large even order.
- **Formal verification.** Lemma 6 is formalized in Lean 4. So are Corollary 5 and the existence part of Theorem 1, with Theorem 4 and the existence part of Theorem 3 as assumptions. Theorems 3 and 4 themselves and the logarithmic counts are not formalized. See [Formal verification](#formal-verification).

Not new: necessity of the parity condition, for all groups, is due to [Drake](https://doi.org/10.4153/CJM-1979-062-1) (Theorem 1.10). For groups satisfying the Hall–Paige condition, existence at every index follows directly from index one (Section 2). The absorption strategy follows Müyesser and Pokrovskiy. For fixed $k\ge8$ and indices that pass the parity test, when $t$ and $n^{k-2}-t$ are both at least $C_kn^5(\log n)^6$ for a suitable constant $C_k$, existence and sharper counts follow from Kuperberg, Lovett and Peled. Novelty is claimed only relative to the sources searched; see [the prior-work record](audit/P1-SEARCH-LOG.md).

## Earlier work

- **More rows.** [Evans](https://combinatorialpress.com/article/jcmcc/Volume%201/vol-001-paper%206.pdf) relates difference matrices to sets of orthogonal orthomorphisms. Results for four rows include [noncyclic abelian](https://doi.org/10.1016/j.disc.2015.10.028), [cyclic](https://doi.org/10.1016/j.disc.2022.113122), [generalized dihedral](https://doi.org/10.1002/jcd.21825) and [nilpotent](https://doi.org/10.1007/s10623-024-01540-5) groups, and they apply to individual groups rather than only to large ones.
- **Necessity.** [Drake](https://doi.org/10.4153/CJM-1979-062-1), Theorem 1.10, proved that the parity condition is necessary, already for three rows.
- **Three rows.** [Müyesser and Pokrovskiy](https://doi.org/10.1007/s00222-025-01328-x) treat random subsets of a group. [Kline](https://doi.org/10.5281/zenodo.25734231) allows larger deletions from the three lists, with a local bound on forbidden cells. [Eberhard, Manners and Mrazović](https://doi.org/10.1016/j.aim.2022.108423) give much finer counts for full tables.
- **Formal proofs.** AxiomMath's [CFSG-applications](https://github.com/AxiomMath/CFSG-applications) contains a Lean 4 proof of the Hall–Paige theorem for every finite group. That is the case of three rows and index one, with no condition on the order. The Lean files here do not use it.
- **General existence and counting.** [Kuperberg, Lovett and Peled](https://arxiv.org/abs/1302.4295), Theorems 2.4 and 2.5, cover large uniform indices. Section 13 of the paper gives the exact range; it does not include index one.
- **Counts for a fixed cyclic group.** [Montgomery](https://arxiv.org/abs/1607.08904) counts arrays as the index grows, allowing repeated columns.
- **Plexes.** [Glebov and Luria](https://arxiv.org/abs/1506.00983) determine the extremal count for $t=1$ on the logarithmic scale; [Luria](https://mathoverflow.net/questions/194467/) asked about dense plexes.

Sections 2 and 13 of the paper give the comparison in full.

## Formal verification

The Lean 4 proofs are in [`lean/`](lean/) and use the library Mathlib. The CI build compiles every Lean file there. The files contain no `sorry` (Lean's marker for a missing proof), and the [axiom report](evidence/lean-axioms.txt) for 124 listed declarations shows no axioms beyond Lean's three standard ones, `propext`, `Classical.choice` and `Quot.sound`.

| Result | Proof in the paper | Formalized in Lean 4 |
|---|---|---|
| Lemma 6 (balancing the column weights) | yes | yes |
| Corollary 5 (index one and extension) | yes | yes, assuming Theorem 4 |
| Theorem 1 (every index) | yes | partial: necessity; the count at both endpoints; existence at every index, assuming Theorem 4 and the existence part of Theorem 3 (see below) |
| Corollary 12 (dense indices) | yes | partial: necessity (see below) |
| Theorems 2, 3, 4, 10 and 14; Corollaries 13 and 15; Lemmas 7, 8, 9 and 11 | yes | no |

Lean does not prove Theorem 4, on which existence at index one rests, or Theorem 3, or the logarithmic counts. Their proofs use absorption, random choices and entropy estimates. Formalizing them was outside the budget for this release.

The [review record](audit/README.md) identifies which proofs the AI examiners checked. No independent human expert has examined them.

Below, $n=|G|$ and $k=m+2$ is the number of rows, so $n^{k-2}$ is `Fintype.card G ^ m`. All names are in the namespace `DiffMat`.

- **How Theorems 3 and 4 enter.** They are hypotheses of the theorems that need them, stated for one group at a time. `ListPrinciple b B`: every compatible family of lists of one common size, at least $n-b$, has a perfect matching that avoids the set $B$ of forbidden columns. `BannedSupply` is the case of full lists, for every $B$ that contains at most a fraction $\varepsilon$ of the columns through each label. `InteriorSupply` is the existence part of Theorem 3 with no columns discarded: every compatible demand that is met by one choice of column weights in $[\alpha,1-\alpha]$ is met by a set of distinct columns. These are not true for every $b$, $B$, $\varepsilon$ and $\alpha$. For large $n$, Theorem 4 gives the first when $b\le\varepsilon_kn$ and $B$ contains at most a fraction $\varepsilon_k$ of the columns through each label, and the second when $\varepsilon\le\varepsilon_k$. Theorem 3 gives the third when $\alpha=n^{-(k-2)/64}$.
- **Lemma 6.** `balance_lists` gives the weights, with degree $n$, codegree at most 2 and relative error at most $2h\theta/(1-2h\theta)$, where the paper writes $O(h\theta)$. It holds at every order. `paper_epsilon` checks that the paper's $\varepsilon_k$ satisfies its numerical condition. The proof inverts the correction by finite-dimensional linear algebra instead of the paper's convergent series. The proofs of Theorems 4, 10 and 14 and Corollary 13 also use Lemma 6, but those results are not formalized.
- **The Hall–Paige condition.** `hall_paige_iff`: for every finite group, the Sylow $2$-subgroups are trivial or noncyclic exactly when the product of the images of all group elements in the abelianization is the identity.
- **Corollary 5, assuming Theorem 4.** `index_one_sylow` is the criterion and `extend_partial` the extension of partial arrays. The necessity half of the criterion needs no assumption. The existence half applies Theorem 4 directly to full lists.
- **Theorem 1, with no assumption.** `parity_necessary` and `capacity` give both necessary conditions, at every order. `count_zero`, `count_full` and `count_symmetry` give one solution at each endpoint and $Z_t=Z_{n^{k-2}-t}$. `simple_spectrum` obtains every $0\le t\le n^{k-2}$ from one index-one array.
- **Theorem 1, existence with distinct column classes.** `all_simple_indices`: index $t$ exists exactly when $t\le n^{k-2}$ and either $t$ is even or $G$ satisfies the Hall–Paige condition. It assumes Theorem 4 for $G$ and for its product with a group of order two, `InteriorSupply` for $G$, and $\alpha\le\varepsilon$, which holds for large $n$. If $G$ satisfies the condition, Theorem 4 for $G$ is enough (`simple_sylow`). Otherwise Theorem 4 for the product gives the even indices near both ends, two layers at a time (`even_tail`), and Theorem 3 gives the middle. This argument does not use Theorem 2, which the paper's proof uses in part of the range.
- **Theorem 1, existence with repeated columns.** `repeated_sylow`: index $t$ exists exactly when $t$ is even or $G$ satisfies the condition, assuming Theorem 4 for $G$ and for its product with a group of order two.
- **Corollary 12.** Lean proves only that the parity and capacity conditions are necessary. Its range of indices is wider than the one in which `all_simple_indices` can apply Theorem 3, and its number of rows may grow without restriction.
- **Latin squares.** `latin`, `orthogonal` and `orthomorphisms` turn an index-one array into $k-1$ mutually orthogonal Latin squares and into $k-2$ orthomorphisms of the kind described in Section 13. Corollary 15 itself is not formalized.

## What the theorems do not say

- The results are asymptotic. No usable bound on the order of $G$ is given, and no particular small group is settled.
- The number of rows may grow slowly with $n$, but the maximum number of rows is not determined.
- The counts are logarithmic, not asymptotic counts.

## Reviews

Three fresh Codex examiners each attacked the statements and then read one part of the proof; none found a gap that changes a conclusion. A further fresh Codex examiner then read the whole proof from start to finish and found no unsupported step; it asked for three clarifications, which were made. [audit/README.md](audit/README.md) gives the coverage and what no review has covered.

## Paper

The paper is [`paper/main.pdf`](paper/main.pdf), built from [`paper/main.tex`](paper/main.tex) with `make paper`. [VERIFICATION.md](VERIFICATION.md) gives the build and the recorded hash. `make lean` builds the Lean files and compares the axiom report.

## Citation

Jeffery Kline, *Difference matrices of every index over large finite groups*, version 1.1.0, 2026, [doi:10.5281/zenodo.25737881](https://doi.org/10.5281/zenodo.25737881). All versions: [doi:10.5281/zenodo.25736112](https://doi.org/10.5281/zenodo.25736112). See the [citation metadata](CITATION.cff) and [correction policy](CORRECTIONS.md).

The paper is also deposited on Hexagon as [hexagon:2612.10902](https://hexagonmath.org/abs/2612.10902) under CC BY 4.0. Hexagon does not assign DOIs, so please cite the version DOI.

## License

GPL-3.0-only; see [LICENSE](LICENSE). The paper itself (the `.tex` files and `main.pdf` in `paper/`) is also available under CC BY 4.0.
