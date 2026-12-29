# Difference matrices of every index over large finite groups

Jeffery Kline

**Status: v1.0.0 release candidate, December 29, 2026.** It has no DOI yet. Process-separated AI reviews have checked the proofs; no independent human expert has examined them, and this is not peer review. The [review record](audit/README.md) lists what each review covered and found. [Read the paper (PDF)](paper/main.pdf).

Write $k$ elements of a finite group $G$ in each column of an array, and for each pair of rows record the quotient of the two entries in every column. The array is a difference matrix of index $t$ if every pair of rows gives every group element exactly $t$ times. With three rows and $t=1$, existence is the Hall–Paige problem, posed in 1955 and since solved: such an array exists exactly when the Sylow $2$-subgroups of $G$ are trivial or noncyclic.

We show that for large groups the same condition suffices for any fixed number of rows. Every large group that satisfies it therefore yields as many mutually orthogonal Latin squares, built from its own multiplication table, as we like.

For larger $t$, fix $k\ge3$ and let $G$ be sufficiently large. A $k$-row difference matrix of index $t$ exists exactly when $t$ is even or $G$ satisfies the Hall–Paige condition. Multiplying a column on the right by a group element does not change its quotients. If we allow only one column from each such class, the answer is the same for every $t$ up to the obvious limit $|G|^{k-2}$. We also find the logarithm of the number of these arrays, for every $t$, with an error of $o(1)$ per column used or, past the halfway point, per column left out.

The construction is flexible. At index one, every partial array with at most $\varepsilon_k|G|$ columns and no repeated quotient extends to a full one, where $\varepsilon_k>0$ depends only on $k$. We also show that, for each large order, a single Latin square has the largest possible number of $t$-plexes on the logarithmic scale for every $t$ at once. A $t$-plex is a set of cells that meets every row, column and symbol $t$ times.

For $k\ge8$ and large $t$, existence and sharper counts already follow from a [theorem of Kuperberg, Lovett and Peled](https://arxiv.org/abs/1302.4295). The results are asymptotic: we give no explicit bound on the order of the group.

## What is new

For three rows and index one, existence is the Hall–Paige theorem ([Wilcox](https://doi.org/10.1016/j.jalgebra.2008.11.033), Evans, and Bray and coauthors), and [Müyesser and Pokrovskiy](https://doi.org/10.1007/s00222-025-01328-x) gave a combinatorial proof for large groups. For four rows, earlier results that we know of treat particular classes, such as cyclic, abelian and nilpotent groups. Below, $k\ge3$ is fixed, $n=|G|$ is sufficiently large depending on $k$, and $h=k(k-1)/2$.

- **Index one (Theorem 4 and Corollary 5, principal result).** An index-one difference matrix with $k$ rows exists exactly when the Sylow $2$-subgroups of $G$ are trivial or noncyclic. More generally, lists of equal size at least $(1-\varepsilon_k)n$, one for each pair of rows, can be matched exactly when their sums in the abelianization are consistent, even if at most $\varepsilon_kn^{k-2}$ columns through each label are forbidden.
- **Every index (Theorem 1).** A difference matrix of index $t$ exists exactly when $t$ is even or $G$ satisfies the Hall–Paige condition. With columns distinct up to common right multiplication, this holds for every $0\le t\le n^{k-2}$, and the logarithm of the number of such matrices is determined with error $o(n\min(t,n^{k-2}-t))$.
- **Unequal frequencies (Theorems 2 and 3).** The quotient frequencies may differ from one label to another, under an average bound near a constant frequency, or for demands met by fractional weights bounded away from 0 and 1. The second case uses four-column exchanges and no absorption.
- **Latin squares (Sections 12 and 13).** For each large order one explicit Latin square attains the maximum number of $t$-plexes on the logarithmic scale, for every $t$. For even cyclic groups, families of mutually nearly orthogonal cyclic Latin squares of any fixed size exist at every large even order.

Not new: necessity of the parity condition for cyclic groups is due to Drake. For groups satisfying the Hall–Paige condition, existence at every index follows directly from index one (Section 2). The absorption strategy follows Müyesser and Pokrovskiy. For fixed $k\ge8$ and large $t$, existence and sharper counts follow from Kuperberg, Lovett and Peled. Novelty is claimed only relative to the sources searched; see [the prior-work record](audit/P1-SEARCH-LOG.md).

## Earlier work

- **Three rows.** [Müyesser and Pokrovskiy](https://doi.org/10.1007/s00222-025-01328-x) treat random subsets of a group. [Eberhard, Manners and Mrazović](https://arxiv.org/abs/2003.01798) give much finer counts for full tables.
- **General existence and counting.** [Kuperberg, Lovett and Peled](https://arxiv.org/abs/1302.4295), Theorems 2.4 and 2.5, cover large uniform indices. Section 13 of the paper gives the exact range; it does not include index one.
- **Counts for a fixed cyclic group.** [Montgomery](https://arxiv.org/abs/1607.08904) counts arrays as the index grows, allowing repeated columns.
- **Plexes.** [Glebov and Luria](https://arxiv.org/abs/1506.00983) determine the extremal count for $t=1$; [Luria](https://mathoverflow.net/questions/194467/) asked about dense plexes.

Sections 2 and 13 of the paper give the comparison in full.

## What the theorems do not say

- The results are asymptotic. No usable bound on the order of $G$ is given, and no particular small group is settled.
- The number of rows may grow slowly with $n$, but the maximum number of rows is not determined.
- The counts are logarithmic, not asymptotic counts.

## Reviews

Three fresh Codex examiners each attacked the statements and then read one part of the proof; none found a gap that changes a conclusion. A single end-to-end reading by a further fresh examiner is in progress. [audit/README.md](audit/README.md) gives the coverage and what no review has covered.

## Paper

The paper is [`paper/main.pdf`](paper/main.pdf), built from [`paper/main.tex`](paper/main.tex) with `make paper`. [VERIFICATION.md](VERIFICATION.md) gives the build and the recorded hash.

## License

GPL-3.0-only; see [LICENSE](LICENSE).
