# Coordinator's check of b6b14e0

The isolated report is separate. This is an internal check by the author of the Lean code.

I compared 7a9e76a to the candidate. The only change in lean/ is the package version. The workflow is unchanged. The candidate's axiom report is byte-identical to the R14 evidence. The two PDF hashes in VERIFICATION.md match the candidate and v1.0.0 respectively. The source diff after admission is confined to header, title-block version, verification, AI and release-history text. No changes to mathematical proofs or statements. I checked the [AxiomMath repository](https://github.com/AxiomMath/CFSG-applications) description of the unconditional Hall–Paige result and the distinction between its two builds. I did not rebuild it.

I agree with the wording issues raised in the examination. Theorem 4 does not supply ListPrinciple for arbitrary size deficit or arbitrary forbidden sets. State both bounds. Include the inequality between the margins in the PDF, as the README does. The released theorem proves a finite reduction. The comparison of growth rates takes place in the paper's setting outside the Lean proof. In the formal verification summary specify that the logarithmic counts remain outside Lean, since the exact endpoint counts and complement symmetry are proved.

The strict CI check applies to warnings of the Lake target, specific source patterns in DiffMat.lean and DiffMat/, and the axioms of the audited declarations. It does not reject every possible workflow warning. The explicit proof-dependency evidence in the current release covers every declared theorem in the modules. The draft's version-only change still needs its own release build.

The definitions, orientation choices, use of the two supply theorems, and the status of all 15 numbered results in the detailed draft table agree with the formalization. For the corollary on dense indices, retain necessity alone. Its range is wider than the range supplied by the fixed numerical margin in Theorem 3. No formal proof change recommended.
