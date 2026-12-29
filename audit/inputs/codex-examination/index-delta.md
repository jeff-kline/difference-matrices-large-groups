STAGE: PROOF-AUDIT (proportional revision check)

VERDICT: VERIFIED

CLAIM: Changes in revision/main.tex from the balancing section through the conclusion of main, including the strengthened merger supply statement. The set-list conclusion and growing-k coverage stand.

EVIDENCE:

* The explicit ban hypothesis gives theta <= 2h eps_k. For a mask of retained columns, PIR still maps equal-total data to equal-total data, and PR is unchanged because it averages over all original columns. The missing fraction per retained vertex bounds the norm of E=P(1-I)R by 2h theta. Thus PIR(1-E)^(-1) is the identity there, and the correction bound follows by summing the geometric series. As in the defining paragraph I acts on entire columns inside the retained lists.
* Even if all three input tuples coincide, each prescribed occurrence has a separate post-column. The proof conditions a lift on at most one actual label. Repeated labels never impose a second constraint inside that column. All tests involving a new vertex versus any input base label still have the same marginal 1/n cost per comparison, since an input is fixed. Tests solely between inputs are unnecessary. New-new collision tests and independent lifts are unchanged, including in the small-D image version. Each produced column has at least h-1 fresh entries, hence two produced columns cannot coincide after normalization. The disjoint candidate extraction concerns only new vertices, and 2n^(3h) already counts ordered inputs with repetitions. Formal copies therefore preserve the supply assertion.
* For D <= 1/(12 tau), kappa=1 and self-partners have been dropped. A represented singleton class of size one can supply its only vertex to exactly one of the two roles, hole or supplement, and needs no switch. The no-spare path works for every larger represented class in this range as well. For larger D, 6 kappa/(qD) <= 78 q^2 = o(1) and 2N_g <= 4qD < 3D/4 eventually. This leaves space both for the pool inside the sample and for the equal number of singleton spares outside. The revised split makes explicit the interpretation used in index-proof.md.

COVERAGE: Changed passages and their dependencies in the previous audit only. No check of later uses in indices or plex.

DEPENDENCIES: Previous proof audit examination/index-proof.md SHA256 df46d40346cbff10afb24374f72c4a55143f9a1eab7b8e87d8d67ba687a7a3ad. No new external inputs.

ERRATA: None found in the changes.

EXPOSURE: Prior packet and proof exposure as recorded previously. Section-restricted diff of advance/main.tex SHA256 bac34bbcdd9b790c0d0b9b025afb482a00672fca77b8e4376fbd0e474f9cb688 and revision/main.tex SHA256 0f4d2eff0ea19cde93cff42bbfd13d2610388400e67d5e610af8fb282feb9dcf.

RESOURCES: Allocation 90 s wall, 5 s local CPU. Under 60 s wall, subsecond file operations. No enumeration.
