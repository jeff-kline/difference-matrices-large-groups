STAGE: INITIAL

VERDICT: NOT-BROKEN

EVIDENCE: Full lists in the additive group of a field of odd order q admit columns with potentials a_i u for u in the field and distinct a_i, a_k=0. Every difference is a bijection in u. The same construction with u=0 dropped realizes lists missing zero, once eps_k q >= 1. This includes q=125 for full lists and extends to growing k under the stated limit. Banning columns outside this matching is possible up to the degree cap. At the opposite extreme, full lists in C_(2m) have triangle defect m and fail compatibility. Removing m in every part gives zero sums, so the theorem really includes near-full lists in this case.

Two possible obstructions tested. Fixing a label, each other part's excluded labels remove at most eps_k d_0 columns by uniform pair counts (two edges form a forest). Including bans leaves degree at least (1-h eps_k)d_0. In a quotient C_2, the numbers b_ij of ones in a triangle must have even sum, forced by compatibility. Each of the three nonzero cut counts is then (b_ij+b_ik-b_jk)/2 up to permutation, and the zero count is list size minus half the sum. All four are n/4+O(eps_k n), so this test yields neither a parity nor a positivity defect.

COVERAGE: Statement main only. No global sufficiency check or test of all possible sparse bans. Small examples are feasibility probes only.

DEPENDENCIES: Elementary finite fields and edge counting. No external theorem relied on for the conclusion.

EXPOSURE: Isolated packet examination/packet.tex SHA256 fc842b33300f80dc612d51fa6ca178365ab5284743c2f032852e832bfc218165 and cold-examiner instructions. Coordinator named mergers and switch absorption as future audit targets. No proof or reviews seen. Shell file operations and reasoning.

RESOURCES: Allocation 60 s wall, 5 s local CPU. Under 60 s wall, subsecond file operations, no enumeration.
