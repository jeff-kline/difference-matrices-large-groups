STAGE: INITIAL  
VERDICT: NOT-BROKEN

**EVIDENCE**

- **#1.** `all_simple_indices` quantifies over all natural indices, with \(m=k-2>0\) and degree \(d=n^m\). The capacity bound and `Even t ∨ HallPaige G` agree with the paper via `product_power` and `hall_paige_iff`. Distinct normalized columns are a set. Reversing a row pair inverts its labels, so checking both orientations imposes no further uniformity condition. `InteriorSupply` uses a single simultaneous fractional choice for all tagged counts and takes the no-discard specialization of #3. `BannedSupply` uses full lists and permits every ban satisfying the local bound over \(G\times K\), \(|K|=2\). Its denominator is \((2n)^m\). A ban lifting an old index \(s\) excludes \(2^m s\) columns at a lifted label, giving the required fraction \(s/d\).
- The growth restriction survives \(n\mapsto2n\), since both logarithmic ratios tend to one. The degree tends to infinity and \(n\ge2\) eventually. Since \(H+h^3=O(k^6)\), \(\log(1/\epsilon_k)=O(1+\log k)=o(\log n)\) along the stipulated growth regime, whereas \(\log(1/\alpha)=m\log n/64\ge\log n/64\). Thus \(\alpha=d^{-1/64}\le\epsilon_k\) eventually. The middle range includes equality. For an admissible even index on the obstructed side, \(n\) and \(d\) are even, so \(d-t\) is even as well.
- **Nonvacuity.** At \(m=1,G=C_2,K=C_2,\alpha=\epsilon=0\), all four finite premises can hold together. The full lists on \(C_2\) are incompatible, as expected in the obstructed case. On \(C_2^2\) no bans are permitted and the columns \((x,Ax,0)\) work for an order-three automorphism \(A\) cycling the three nonzero vectors. For the middle premise on \(C_2\), let \(u,v,w\) count ones on the two anchor edges and the remaining edge, with common total \(T\). Compatibility gives \(u+v+w\) even. The four fractional coordinates must be \((u+v-w)/2,(u-v+w)/2,(-u+v+w)/2,T-(u+v+w)/2\), all integers and hence binary. For actual large-order margins there are live middle inputs, for example \(4\mid n,\ t=d/2,\ f\equiv1/2\). This checks feasibility of the inputs without proving the universal supplies.
- **#5.** Set \(b=\lfloor\epsilon_k n\rfloor\). Then \(n-b=\lceil(1-\epsilon_k)n\rceil\). Coherence duplicates reversed lists by inversion and leaves diagonals irrelevant. `extend_partial` preserves original representatives and restricts avoidance only to newly added normalized columns. Its trivial-product hypothesis matches the Sylow condition via `hall_paige_iff`. A live full-list example is \(k=3,G=C_3\), using \((x,-x,0)\). Even the abstract \(b=1\) unbanned premise holds there. The missing labels of compatible size-two lists form a single column by the triangle identity, and translating the first two rows of this array fits that column.
- **#6.** Set \(\beta\) equal to the maximum actual local ban fraction. `balance_lists` then uses exactly \(\theta\) and yields relative error at most \((8/3)h\theta\) from \(2h\theta<1/4\). The required \(16h^2\epsilon_k<1\) follows from \(H\ge0,\ h\ge1\). The weights are positive on every available column and zero elsewhere. Same-part distinct vertices have codegree zero automatically. Full lists and no bans give the constant weights \(n/d\), with degree \(n\) and distinct-part codegree one.

**COVERAGE**  
Compared the assigned finite claims, definitions, degeneracies, and large-order substitutions. No claim of formal asymptotic supply, uniform counts, or proof verification. The finite implications rely on external premises as assigned.

**DEPENDENCIES**  
The actual validity of #3 and #4, the Lean proofs and compilation, and the release’s description of the formal scope remain unchecked.

**EXPOSURE**  
Packet `b6b14e0`, `numbered.txt`, `statements.txt` including embedded comments, `results.tex` lines 1–11 and 30–42, coordinator brief, and cold-examiner skill. Local read-only shell and clock only. No proofs, prior reviews, external sources, or Python.

**RESOURCES**  
Allocated 120 seconds wall and 10 CPU seconds on one core. Three shell calls reported about 0.3 seconds combined wall time. CPU time was not separately measured. No enumeration or file edits.
