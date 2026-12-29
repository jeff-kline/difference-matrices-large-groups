# Prior-work rescan for version 1.1.0

29 December 2026 (UTC), by the coordinating agent (Claude). This is a short, bounded rescan. Version 1.1.0 makes no new claim of priority. It adds Lean proofs of parts of the paper.

| Where | Query | Result |
|---|---|---|
| GitHub code, Lean files | `HallPaige` | [AxiomMath/CFSG-applications](https://github.com/AxiomMath/CFSG-applications): theorem `hall_paige`, a finite group has a complete mapping if and only if its Sylow 2-subgroups are trivial or noncyclic. This is the case of three rows and index one, for every finite group. We read the statement, the definitions and the repository's description; we did not rebuild it. Now credited in the README and in the paper's section on formal verification. |
| GitHub code, Lean files | `IsDifferenceMatrix` | [google-deepmind/formal-papers](https://github.com/google-deepmind/formal-papers): definitions of difference matrices over finite additive groups, prime-power and zero-sum constructions, and compositions. In the module descriptions and the statements we looked at, there is no existence criterion for all large groups. Mentioned in `lean/DiffMat/Definitions.lean`. |
| GitHub repositories | `hall-paige`, `difference matrix lean`, `orthomorphism lean`, `difference matrices` | `zianyan233/random-hall-paige-counting` (counts for the random Hall–Paige theorem, three rows). Nothing on more than three rows. |
| Web | Lean 4 formalization, difference matrix, Hall–Paige, orthomorphisms, orthogonal Latin squares | No further formalization found. |

Not searched: MathSciNet and zbMATH (no access), the Lean Zulip, and non-English sources. We do not claim that the Lean proofs are the first formalization of anything.
