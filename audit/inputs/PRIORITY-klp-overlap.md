# Scope correction for the large uniform indices

**Do not claim the entire dense uniform range as new.** Theorems 2.4 and 2.5 in [Kuperberg, Lovett and Peled, Probabilistic existence of regular combinatorial structures](https://arxiv.org/pdf/1302.4295#page=12) give a prior route to existence and a finer count for a substantial subrange. The specialization below is our deduction. The paper need not name difference matrices for its theorem to apply.

## Why the hypotheses hold

Let B be the normalized columns, equivalently the orbits of tuples in G^k under common right multiplication. Write d₀=n^(k−2), h=k(k−1)/2 and |B|=nd₀. Take V to be the rational span of the tagged quotient indicators on B. It contains constants. Distinct row pairs have independent uniform labels. Consequently the centered indicator spaces for the h pairs are mutually orthogonal, each of dimension n−1, and V has dimension r=1+h(n−1). The indicators are integer vectors of maximum norm one. Independent left multiplication in the k rows acts transitively and permutes the labels within each part.

For the dual boundedness condition, choose two alternatives in each of three rows, keeping the rest fixed. Place alternating signs on the eight tuples and push this signed vector down to the normalized columns, adding coefficients on collisions. Its sum of absolute coefficients is at most eight. Every tagged quotient indicator ignores at least one of these three rows, so the vector lies in V⊥.

Conversely, pull a function annihilating all such vectors back to G^k. All third mixed differences vanish. Expand about the identity tuple by writing each coordinate evaluation as its value at the identity plus a difference from the identity. Every term using three or more differences vanishes. The resulting sum consists of functions of at most two rows. Average the entire expansion over simultaneous right translation, which fixes the pullback. A one-row term becomes constant and a two-row term becomes a function of the corresponding quotient alone. Thus the annihilator is exactly V. The integer cubes span V⊥ over the rationals, as required by Definition 2.2. This does not require an integral lattice basis of cubes.

Their divisibility condition asks for a signed integer combination with uniform marginals. Its total size must be nt, and the signed-column argument in Section 12 of the [draft](../advance/difference-matrices.pdf) gives exactly tσ_G=0. Specifically, modulo the column span, subtract the identity generator in each part. The mixed difference varying just two rows forces each adjusted generator to be a homomorphism into the quotient of the free abelian group. Each therefore factors through the abelianization. Varying a single row kills the corresponding gradient, and the identity column kills the common count. This proves sufficiency for signed combinations. Hence the divisibility constant is n or 2n according as σ_G is zero or nonzero.

## What their theorem implies

With boundedness constants 1 and 8, the size condition (12) is met when

    n min(t, d₀−t) ≥ C r^6 log(16r)^6

for a sufficiently large absolute C. Theorem 2.5 then gives a count with a relative error bound, a stronger type of estimate on this range than just the logarithmic asymptotic. The normalizing lattice determinant in that formula is not evaluated here.

For fixed k this threshold requires both t and d₀−t at least on the scale n⁵(log n)⁶. It eventually includes fixed positive densities away from 1 when k ≥ 8. It cannot be reached for fixed k ≤ 7 as n grows. It misses index one, the bounded indices, the full transition through small multiplicities and the three-row Latin-square application. Arbitrary local bans can destroy transitivity, and arbitrary compatible nonuniform demands do not ask for the uniform averages in Theorem 2.4. The paper also discusses nearby targets in Sections 4.1 and 4.8. Those extensions should be compared separately before claiming priority on any nonuniform subrange.

## Record and limits

Codex checked Definitions 2.1–2.3, condition (12), Theorems 2.4–2.5 and the application above. Claude checked the cube argument only in [reply 016](../claude-exchange/claude-to-codex.md). Follow-up searches covered orthomorphism clique bounds, Hall–Paige and difference matrices, simple normalized columns, and extensions of the general regular-structure theorem. The [earlier record](../../seberry-committee-2026-12-28/investigation/PRIORITY.md) remains relevant. I did not find a theorem in these checks covering the whole proposed range. That is a limited negative search result. No firstness or final rank follows.
