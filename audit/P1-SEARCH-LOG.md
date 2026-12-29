# Prior work on difference matrices of every index

**29 December 2026 UTC.** Codex conducted this bounded search and compared the results with the candidate. The main question was whether every sufficiently large Hall–Paige group has an index-one difference matrix with any prescribed fixed number of rows. We also looked separately for this conclusion just for odd cyclic groups. Equivalently the maximum number of pairwise orthogonal orthomorphisms would tend to infinity uniformly in the indicated class. It is important that the permutations work together. Many choices of a single permutation do not by themselves give a large family.

**Finding.** I did not locate either general result in this search. I found several earlier cases and a separate route to large uniform indices. This finding is qualified by the sources, cutoffs and access limits below.

> We search for and credit papers and preprints (journals, arXiv, Hexagon,
> aiXiv), and repositories or archives devoted to a result that the searches
> we log can find. When we find an earlier result anywhere else, such as a
> note inside a larger repository, we credit it, say where it appears and how
> we found it. We do not undertake to search for such results, and our
> novelty statements do not cover them.

## Mathematical comparison

- **Necessity.** [Drake, Theorem 1.10, page 619](https://doi.org/10.4153/CJM-1979-062-1) rules out the three-row array over an even-order group with cyclic Sylow 2-subgroup at every odd index. Restrict any putative array to three rows. This credits the obstruction in full, beyond the cyclic special case also recorded by [Montgomery](https://arxiv.org/abs/1607.08904). Montgomery holds the cyclic group fixed, takes the index to infinity and allows repetitions. Our count concerns unordered sets of normalized columns.
- **Three rows.** Hall–Paige at index one is settled. [Eberhard, Manners and Mrazović](https://doi.org/10.1016/j.aim.2022.108423) count complete mappings with finer precision. [Müyesser and Pokrovskiy](https://doi.org/10.1007/s00222-025-01328-x) supply the model for absorption with prescribed sums. [Kline, Theorem 1](https://doi.org/10.5281/zenodo.25734231) admits larger list deletions in the group table with local bans. The [Davis project](https://itsdavis.com/solved-conjectures/results/ryser-latin-square/resilience/) treats local cell deletions in odd abelian tables. In a three-row array the labels are two entries and their quotient. Four rows already require six simultaneous labels.
- **More rows.** [Evans](https://combinatorialpress.com/article/jcmcc/Volume%201/vol-001-paper%206.pdf) relates orthomorphism graphs to difference matrices. The four-row literature includes [noncyclic abelian](https://doi.org/10.1016/j.disc.2015.10.028), [cyclic](https://doi.org/10.1016/j.disc.2022.113122), [generalized dihedral](https://doi.org/10.1002/jcd.21825) and [nilpotent](https://doi.org/10.1007/s10623-024-01540-5) groups. For five rows see [Pan and coauthors](https://doi.org/10.1007/s10623-021-00981-6), the [twelve cyclic orders](https://hexagonmath.org/abs/2611.01413) and a [further cyclic family](https://doi.org/10.5281/zenodo.24613762). Treat individual small orders and complete fixed-row spectra separately. The growing bound in the paper gives a lower bound for [Chandran, Rajendraprasad and Singh, published Question 4.3](https://doi.org/10.46298/dmtcs.2074) ([preprint Question 5.3](https://arxiv.org/abs/1402.3970)). It leaves the maximum for odd composite orders undetermined.
- **Simultaneous conditions.** [Loukaki](https://arxiv.org/abs/2610.21600) asks for one bijection against prescribed automorphisms. The general bound depends on the smallest prime divisor. It gives no growing guarantee along odd orders divisible by three. [Quotient-realizable multisets](https://doi.org/10.61091/um129-06) concerns one permutation and a target multiset of quotients.
- **Resolutions.** [Vine, Theorems A–C](https://hexagonmath.org/abs/2612.08730) deals with decomposing a group table. Disjoint transversals of one table need not have bijective pairwise quotients. Section 2.1 of [Vine's companion criterion](https://zenodo.org/records/25669021) requires distinct edges to meet in at most one point. For four or more rows, fixing two independent star labels still leaves at least two columns. The criterion does not apply directly. The companion PDF matched the deposit's MD5, `0212f26370dcc81bb8752ae743e9a7f6`.
- **Higher codegrees.** [Hou and Zhang, Theorems 2.2–2.3](https://arxiv.org/pdf/2612.35504) impose (2.5) on every subset of at least two vertices. Here their profile has one point per tagged part, their parameter is $q=n$, and the degree is $d=n^{k-2}$. Three compatible labels on a triangle of rows fix two independent quotients. Their codegree is $n^{k-3}$, exceeding $O(\max(1,n^{k-4}))$ for fixed $k\ge4$. This excludes the direct application even for groups with trivial abelianization. This test says nothing about a different encoding.
- **Dense range.** I rechecked [Kuperberg, Lovett and Peled, Theorems 2.4–2.5](https://arxiv.org/pdf/1302.4295#page=12), including (12) and the relative error. See the [specialization](inputs/PRIORITY-klp-overlap.md) and Section 13 of the paper. For fixed $k\ge8$, both the index and the distance from capacity must be sufficiently large for this comparison. With an index-one matrix, left translations partition the column space as explained in Section 2. Thus simple existence for Hall–Paige groups follows at all indices from index one.
- **Plexes.** [Luria's question](https://mathoverflow.net/questions/194467/lower-bound-on-the-number-of-k-plexes-in-a-latin-square) asks for a square at each large order with a fixed positive density and the stated exponential lower bound. Section 12 quotes the question, handles integral multiplicities including the full square, and uses one explicit square for all multiplicities at each large order. The result gives neither the exact maximum nor a guarantee for every square. [Glebov and Luria](https://doi.org/10.1016/j.jcta.2016.02.007) already give the extremal asymptotic at multiplicity one. No priority claim is made from the date of the question.

## Search record

All rows below refer to 29 December 2026 UTC. Limits are retrieval caps, not counts of papers read. Records were screened by title, repository or path and, for the closest matches, abstract or theorem text. Overlapping result lists were not counted as independent evidence.

| Source | Query or selection | Result |
|---|---|---|
| OpenAlex journal and preprint index | Title searches for `orthomorphisms`, `difference matrices`, `Hall-Paige`, `k-plexes`, limit 100 each | 100/158, 100/540, 15/15, 24/24 returned. Selected the group, cyclic and Latin-square matches. The first request for orthomorphisms timed out. The successful retry omitted the date sort. |
| OpenAlex references forward | `filter=cites:ID`, limit 200. [MP](https://openalex.org/W4408219644), [EMM](https://openalex.org/W3009191299), [Yu–Feng–Zhang](https://openalex.org/W4405024879), [Nelson](https://openalex.org/W2903281624) | Returned 65, 31, 1 and 0 citations respectively. MP's arXiv DOI resolved to the same work ID. Its work record showed 67 citations, so coverage is incomplete. See the linked records below. |
| Web and arXiv | `pairwise orthogonal orthomorphisms arbitrarily many finite groups Hall Paige unbounded`, `difference matrices sufficiently large groups row number asymptotic k cyclic odd`, `orthomorphisms arbitrarily many cyclic groups pairwise differences permutation`, `common transversals orthogonal pair Hall Paige`, [recent math.CO listing](https://arxiv.org/list/math.CO/recent) | Montgomery, Evans and Loukaki were the closest matches. Checked the two resolution papers separately. The export.arxiv.org automated query was NOT PERFORMED because robots.txt disallowed it. |
| Web and MathOverflow | `Luria lower bound number k plexes Latin squares asymptotic entropy fixed density`, `number of k-plexes Latin squares asymptotic Luria lower bound general t-plexes` | Original question and work on transversals, Latin boxes and orthogonal Latin squares. The short question URL failed on one client. The full URL worked. |
| Hexagon | [RSS](https://hexagonmath.org/rss/all), December 2026 pages 1, 20, 35, 36, 37, web query `site:hexagonmath.org "difference matrices" cyclic orthomorphisms` | The five-column papers, Vine and [the author's three-row work](https://hexagonmath.org/2612.10771v1). Selected pages only. |
| aiXiv | Papers endpoint, queries `orthomorphisms`, `difference matrices`, `Hall-Paige`, `k-plexes`, limit 50 | 0, 50, 1, 1 results. Includes five-column and finite Latin-square constructions. The difference query succeeded on retry. |
| AIRR | [October](https://airr.science/archive/2026-10/), [November](https://airr.science/archive/2026-11/), [December](https://airr.science/archive/2026-12/) listings | Screened for orthomorphisms, difference matrices, Hall–Paige, Latin squares, group tables and plexes. No direct lead in the returned listings. |
| Zenodo | Record title phrases `orthomorphisms`, `difference matrices`, `Hall-Paige`, `k-plexes` sorted most recent, caps 25, 20, 25, 25 | 0, 3, 0, 0. A timeout on difference matrices was retried. Retrieved the known Vine and Rone records directly. |
| GitHub | Repository search and separate-word code search for `orthogonal orthomorphisms`, `difference matrices Hall Paige`, `orthogonal complete mappings`, `cyclic difference matrix`, `random Hall Paige`, `latin k plex`. Limits 35 repositories and 45 code hits per query | Repository counts 0, 0, 0, 0, 1, 0. All code queries reached the cap. Two timeout pairs were rerun. Leads included [Wang's three-row counting work](https://github.com/zianyan233/random-hall-paige-counting) and [quantum Latin designs](https://github.com/0thernes/quantum-latin-design-frontier). The latter's claims concern automorphisms and special constructions. |
| GitHub names and collections | Separate-word code queries `Chandran Rajendraprasad Singh permutations`, `Luria plexes Latin`, `Evans orthomorphisms`, `Pokrovskiy orthomorphism`, `orthomorphisms path:problems`. Also `orthomorphism` within google-deepmind/formal-conjectures and openai/open-problems | 12, 30, 30, 11, 3 code hits with cap 30. Both scoped commands returned empty arrays after correcting a local path error. Indexed hits included bibliographies and cyclotomic orthomorphism problems. No exhaustive repository inspection. |
| [Kolpakov](https://github.com/sashakolpakov) | Public repository inventory and owner-filtered `orthomorphism` and `difference matrix` repository and code searches | 95 repository descriptions. Corrected two malformed owner queries using the owner flag. Both repository searches returned zero. The latter code search reached 45 paths in hooiwagen, the former returned zero. |
| Davis project | Solved-conjectures sitemap filtered by Latin, transversal, orthomorphism, group-table, Hall–Paige and difference-matrix terminology. Read the resilience result linked above | The relevant resilience statement concerns one transversal. Other Latin-square leads included symbol coverage and typical squares. |
| Local source collections | Screened 14,165 text, TeX, bibliography, Markdown, HTML and selected source files in clone, source, vendor, external, repository, download and prior-art directories for orthogonal orthomorphisms, orthomorphism graphs, orthogonal complete mappings, cyclic and group difference matrices, row counts and plex counts | 24 file matches across the earlier Ryser survey, December problem sweep and difference-matrix investigation. These included Hadamard work, the permutation question, cyclic constructions and two online claims on five rows ([cyclic](https://proofxiv.org/papers/f964bf19-a372-405f-84b0-2f98c8cf2d0a), [abelian](https://proofxiv.org/papers/77b9a10e-0861-430d-a270-4fae8ea48f03)). The two online claims were not verified. |
| Bibliography | Crossref and primary pages by title or DOI for the citations in the paper. Compared the published permutation question and preprint, Drake's theorem, the original MathOverflow question and KLP's size condition | Broad Crossref matches for Hall–Paige, Bray, cyclic MNOLS, Pan–Chang and the permutation paper included unrelated records. Used title and author checks, published pages, cited references and DOI lookups instead. |

## Limits

This is a dated screen. In particular, some older journal and book results were available only through abstracts, references or previews. The full Evans monograph, MathSciNet and zbMATH were not searched in full. Neither the search nor comparison with a particular encoding rules out other deductions, unindexed preprints or work in progress.

<details>
<summary>OpenAlex citing records screened on 29 December 2026 (77 distinct IDs)</summary>

MP denotes Müyesser and Pokrovskiy, EMM denotes Eberhard, Manners and Mrazović, and YFZ denotes Yu, Feng and Zhang. The list retains index noise.

- MP · [W1571018443](https://openalex.org/W1571018443) · The existence of designs
- MP · [W4391767055](https://openalex.org/W4391767055) · Hamiltonicity of expanders: optimal bounds and applications
- MP · [W7128782036](https://openalex.org/W7128782036) · Nearly Hamilton cycles in sublinear expanders and applications
- MP · [W7133527338](https://openalex.org/W7133527338) · Towards Graham's rearrangement conjecture via rainbow paths
- MP · [W7130435652](https://openalex.org/W7130435652) · On Graham's rearrangement conjecture
- MP, EMM · [W4405626858](https://openalex.org/W4405626858) · Restricted subgraphs of edge-colored graphs and applications
- MP, EMM · [W7147616021](https://openalex.org/W7147616021) · Cycle type in Hall–Paige: a proof of the Friedlander–Gordon–Tannenbaum conjecture
- MP · [W7201895230](https://openalex.org/W7201895230) · A proof of Andersen's rainbow path conjecture for large n
- MP · [W7251834865](https://openalex.org/W7251834865) · A Proof of the Kézdy--Snevily Conjecture
- MP, EMM · [W4388110354](https://openalex.org/W4388110354) · A proof of the Ryser-Brualdi-Stein conjecture for large even n
- MP · [W4409510598](https://openalex.org/W4409510598) · Essentially tight bounds for rainbow cycles in proper edge‐colourings
- MP · [W4409121235](https://openalex.org/W4409121235) · Spanning trees in pseudorandom graphs via sorting networks
- MP · [W7202275859](https://openalex.org/W7202275859) · Kneserized Anticoncentration and Reverse Absorption for Graham's Rearrangement Conjecture
- MP · [W7252739271](https://openalex.org/W7252739271) · A proof of Snevily's rearrangement conjecture
- MP · [W7223820326](https://openalex.org/W7223820326) · Graham's rearrangement conjecture in finite abelian groups
- MP · [W7225117671](https://openalex.org/W7225117671) · Anti-concentration and Graham's rearrangement problem in finite abelian groups
- MP · [W7162537334](https://openalex.org/W7162537334) · Disjoint Zero-Sum Subsets in Abelian Groups and Their Application: A Survey
- MP, EMM · [W7204444461](https://openalex.org/W7204444461) · Complete Mappings of Semigroups
- MP, EMM · [W7222504279](https://openalex.org/W7222504279) · A simultaneous variant of the Hall-Paige theorem and applications
- MP · [W7234550396](https://openalex.org/W7234550396) · Compatible zero-sum partitions of finite Abelian groups and their applications
- MP · [W7242247169](https://openalex.org/W7242247169) · Graham's rearrangement conjecture in finite groups
- MP, EMM · [W7244276155](https://openalex.org/W7244276155) · Quotient-realizable multisets in finite groups: Enumeration and product-one obstructions
- MP · [W7253000435](https://openalex.org/W7253000435) · Bidirectional doubled-sum matchings for Sun's conjecture
- MP, EMM · [W7254793675](https://openalex.org/W7254793675) · Decompositions of group tables into transversals, and their chromatic number
- MP, EMM · [W4398241066](https://openalex.org/W4398241066) · Transversals in Latin Squares
- MP · [W4410901207](https://openalex.org/W4410901207) · Irregular graph labelings in Abelian groups
- MP · [W7164850719](https://openalex.org/W7164850719) · The least non-partitionable zero-sum subset for zero-sum triples in finite abelian groups
- MP · [W7204825102](https://openalex.org/W7204825102) · Prescribed-Difference Matchings with Four and Eight Holes: Fourier Filters for Compatible Boundaries
- MP · [W7206150522](https://openalex.org/W7206150522) · Hamilton Starters and Path Decompositions in Directed Circulants
- MP, EMM · [W7225387080](https://openalex.org/W7225387080) · The probabilistic bound for perfect hashing is sharp only for binary alphabets
- MP, EMM · [W7241651390](https://openalex.org/W7241651390) · Common Neighbours in Saxl Graphs of Diagonal Groups: A Holomorph Reduction, Proofs up to k = 0.45|T |for Every Simple Group, the Family L2(q), and the Near-Transversal Barrier
- MP, EMM · [W7253048571](https://openalex.org/W7253048571) · Effective near-full transversals in finite abelian groups
- MP · [W2117487010](https://openalex.org/W2117487010) · Sequenceable Groups and Related Topics
- MP · [W4414763087](https://openalex.org/W4414763087) · On the Graham--Sloane harmonious labelling conjecture
- MP · [W4400373823](https://openalex.org/W4400373823) · Rearranging Small Sets for Distinct Partial Sums
- MP, EMM · [W4320477443](https://openalex.org/W4320477443) · Compositions and parities of complete mappings and of orthomorphisms
- MP · [W4408465820](https://openalex.org/W4408465820) · Rainbow stackings of random edge‐colorings
- MP · [W4414262827](https://openalex.org/W4414262827) · Harmonious sequences in groups with a unique involution
- MP · [W4403757636](https://openalex.org/W4403757636) · Zero-sum partitions of Abelian groups and their applications to magic- and antimagic-type labelings
- MP, EMM, YFZ · [W4417057521](https://openalex.org/W4417057521) · Complete mappings stabilizing a subgroup and their parities
- MP · [W7106654547](https://openalex.org/W7106654547) · Partial sequencings and other combinatorial aspects of large groups
- MP · [W4416363390](https://openalex.org/W4416363390) · Symmetric harmoniousness of odd-order groups
- MP · [W7114805885](https://openalex.org/W7114805885) · R-harmonious groups
- MP, EMM · [W7129093353](https://openalex.org/W7129093353) · Combinatorics, Probability and Computing
- MP · [W7208769166](https://openalex.org/W7208769166) · Coset and Fiber Constructions for Rainbow Trees in Finite Abelian Groups
- MP · [W7221751828](https://openalex.org/W7221751828) · Algebra
- MP · [W7221771822](https://openalex.org/W7221771822) · Timeline of 21st Century Mathematics
- MP, EMM · [W7221772424](https://openalex.org/W7221772424) · Recent progress in the study of Latin squares
- MP · [W7237110039](https://openalex.org/W7237110039) · Optimal Breakfree Corrals: Existence, Counting, and Rainbow Path Factors
- MP, EMM · [W7241574346](https://openalex.org/W7241574346) · Common Neighbours in Saxl Graphs of Diagonal Groups: Combined Edition, Parts XII–XIV Audits, transfers, three steps for arbitrary pairs, and the counting frontier past half the order
- MP, EMM · [W7241577622](https://openalex.org/W7241577622) · Common Neighbours in Saxl Graphs of Diagonal Groups: Combined Edition, Parts I–XI Arbitrary pairs, repeated quotients and the three-hole boundary
- MP, EMM · [W7241600172](https://openalex.org/W7241600172) · Common Neighbours in Saxl Graphs of Diagonal Groups: From a Holomorph Reduction to the Range 3 ≤k ≤|T |−O(|T |2/3): Rainbow Matchings, Small k, and What Remains
- MP · [W7241607804](https://openalex.org/W7241607804) · Common Neighbours in Saxl Graphs of Diagonal Groups: Part IV. Asymmetric Rainbow Matchings and the Near-Transversal Boundary
- MP · [W7242085700](https://openalex.org/W7242085700) · Saxl Graphs of Diagonal Groups — Part XIX Repeated entries at the top of the range: fifty-four values at (A5, 57) and a near-injective band
- MP · [W7242603387](https://openalex.org/W7242603387) · Saxl Graphs of Diagonal Groups — Part XXV Escape from proper cosets: Asymmetric near-transversals without frequent generators
- MP · [W7242620939](https://openalex.org/W7242620939) · Saxl Graphs of Diagonal Groups — Part XXVI Arbitrary pairs in alternating and high-rank families: Prescribed near-transversals from bounds on subgroup diameters
- MP · [W7247742769](https://openalex.org/W7247742769) · Transversals in subsquares of small group tables: Snevily's problem for non-abelian groups of odd order
- MP · [W7250745585](https://openalex.org/W7250745585) · ab 11
- MP · [W7252982166](https://openalex.org/W7252982166) · Saxl Graphs of Diagonal Groups — Part LXIII: Three Holes and the Two Exceptional Lengths
- MP, EMM · [W7252988355](https://openalex.org/W7252988355) · Minimum non-star blockers of transversals in abelian group tables
- MP · [W7253028244](https://openalex.org/W7253028244) · Saxl Graphs of Diagonal Groups — Part LXII: The Two Locks, the Trace Fan and Stacked Cycles
- MP · [W7253041179](https://openalex.org/W7253041179) · Saxl Graphs of Diagonal Groups — Part LXIV: The Klein Lock
- MP · [W7253048585](https://openalex.org/W7253048585) · Deterministic rainbow matchings in multiplicative intervals
- MP · [W7254189190](https://openalex.org/W7254189190) · Saxl Graphs of Diagonal Groups Combined Edition, Parts LXXIV–LXXVIII Glyph lifting, looms and stable weaving: O1 for every group of order kp with k ≤5
- MP · [W7254249855](https://openalex.org/W7254249855) · The smallest counterexample to the Gould–Kelly conjecture on rainbow directed paths and cycles
- EMM · [W4408219644](https://openalex.org/W4408219644) · A random Hall-Paige conjecture
- EMM · [W7225732422](https://openalex.org/W7225732422) · The dimension of multi-index assignment polytopes and Latin-square transversal polytopes, via association schemes
- EMM · [W7253991916](https://openalex.org/W7253991916) · On the asymptotic number of Latin rectangles
- EMM · [W3022327648](https://openalex.org/W3022327648) · New bounds for Ryser’s conjecture and related problems
- EMM · [W3153372228](https://openalex.org/W3153372228) · From One to Many Rainbow Hamiltonian Cycles
- EMM · [W4378092965](https://openalex.org/W4378092965) · Transversals in quasirandom latin squares
- EMM · [W4400832483](https://openalex.org/W4400832483) · Asymptotic bounds on the numbers of certain bent functions
- EMM · [W4405024879](https://openalex.org/W4405024879) · A pair of orthogonal orthomorphisms of finite nilpotent groups
- EMM · [W3033962551](https://openalex.org/W3033962551) · Transversals, Near Transversals, and Diagonals in Iterated Groups and Quasigroups
- EMM · [W7212060555](https://openalex.org/W7212060555) · Latin Squares with Few Transversals
- EMM · [W7241603181](https://openalex.org/W7241603181) · Orthomorphisms of Finite Fields from the Polynomial Viewpoint: Classification by Degree, Extremal Theory, Applications and Computational Checks
- EMM · [W7254788141](https://openalex.org/W7254788141) · Saxl Graphs of Diagonal Groups — Combined Edition, Parts LXXIX–LXXXIII: Staircases, Tridents and Sentinels

</details>
