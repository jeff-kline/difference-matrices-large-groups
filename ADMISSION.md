# Release record

**Current verdict: ADMITTED.** Version 1.1.0, 29 December 2026 (UTC). Version 1.0.0 was admitted on the same day. Jeffery Kline. Independent expert review is pending. Admission under the [public research standard](https://jeff-kline.github.io/posts/research-program/index.html) is a release decision. It does not certify correctness or priority, and it is not peer review.

## Version 1.1.0

29 December 2026 (UTC). This version adds Lean 4 proofs of parts of the paper, a short section on them in the paper and in the README, and a credit to an existing formal proof of the Hall–Paige theorem. No theorem or proof in the paper changed. The title and the abstract are unchanged. The Lean code is the branch `lean` at commit 7a9e76a, merged into this version.

**Prose.** The title and the abstract are those the author approved for version 1.0.0. On 29 December 2026 (UTC) the author approved the coverage table and the paragraph under it, the README's two new bullets in *What is new* and *Earlier work*, the paper's section on formal verification and the new paragraph of the release notes. The detailed bullets in the README section were not approved line by line.

| Gate | Status | Evidence and limits |
|---|---|---|
| P1 · Prior work and credit | PASS, bounded | [Rescan](audit/P1-RESCAN-v1.1.md), 29 December 2026. It found AxiomMath's Lean proof of the Hall–Paige theorem, now credited. The version makes no new claim of priority. |
| A1 · Claims and evidence | PASS, AI-reviewed | A fresh Codex examiner compared the Lean definitions and statements, and every passage about Lean, with the Lean source and the paper: [first pass](audit/reviews/lean-fidelity-codex-statements.md), [report](audit/reviews/lean-fidelity-codex.md), [dispositions](audit/lean-prose-check.md). It found no defect in the statements it examined and four faults of wording, all corrected. It did not audit every formal proof line by line; the Lean kernel checks those. Theorems 3 and 4 enter the formal results as assumptions. The README table gives `yes` only for Lemma 6 and, assuming Theorem 4, Corollary 5. |
| R1 · Reproduction and archive | PASS | CI run [52440332744](https://github.com/jeff-kline/difference-matrices-large-groups/actions/runs/52440332744) on 7a9e76a passed; its axiom report is [`evidence/lean-axioms.txt`](evidence/lean-axioms.txt). Run [52443546793](https://github.com/jeff-kline/difference-matrices-large-groups/actions/runs/52443546793) built the tagged commit 07e642e, which changes only the version number in `lean/`, before the tag, and gave the same axiom report. `make verify` (83 files) and `make paper` pass on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one. `make lean` was not run on the author's laptop; the CI runs are the same build. |

**Publication.**
- GitHub published v1.1.0 on 29 December 2026 at 03:49 UTC. The annotated tag `v1.1.0` (tag object 544cbef, tagger the author's GitHub noreply identity) points to commit 07e642e605a5973e39f80798eb32a1c2a73eca36. [Release](https://github.com/jeff-kline/difference-matrices-large-groups/releases/tag/v1.1.0)
- Zenodo record 25737881: version DOI [10.5281/zenodo.25737881](https://doi.org/10.5281/zenodo.25737881), registered 03:50 UTC, all versions [10.5281/zenodo.25736112](https://doi.org/10.5281/zenodo.25736112). Title, creator, version v1.1.0, date, license GPL-3.0 and concept record match, and the version DOI resolves.
- The Zenodo file `jeff-kline/difference-matrices-large-groups-v1.1.0.zip` (617440 bytes, MD5 0abe5f30c539d508b73808670c96a4f7, SHA-256 3d8261baff3ff4ce58c3fecf40f78818be072d0fa75bf8918d62d7ffa8de95ce) is byte-identical to the GitHub `zipball/v1.1.0`.
- `make verify` and `make paper` pass on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one (SHA-256 800c40189671f1e742a4ede278ff38db8e046cfdbdbd7de6b95ab5edf74cb905).
- Site entry: [jeff-kline.github.io](https://jeff-kline.github.io/#project-difference-matrices-large-groups), commit b8f99df, deployed and read back on 29 December 2026 (UTC): the DOI link points to version 1.1.0, a revision marker links to the version history, and the blurb ends with a sentence on the Lean proofs that the author approved.
- Hexagon deposit: [hexagon:2612.10902v1](https://hexagonmath.org/abs/2612.10902), submitted by the author on 29 December 2026 at 04:25 UTC and published at 04:43 UTC, CC BY 4.0, subject math.CO with cross-list math.GR, MSC 05B15, 05B10, 20D60. Hexagon compiled it from the seven `.tex` files in `paper/` at commit b6c0e11, unchanged. Hexagon's source download is byte-identical to the upload, and its text is identical to the living PDF apart from Hexagon's identifier stamp. Version 1.0.0 was not deposited.

## Version 1.0.0: Difference matrices of every index over large finite groups

| Gate | Status | Evidence and limits |
|---|---|---|
| P1 · Prior work and credit | PASS, bounded | [Search record](audit/P1-SEARCH-LOG.md), 29 December 2026. No earlier proof of the index-one result for all large groups was found in the sources searched. The search was made on the day of the tag. The closest works are Müyesser and Pokrovskiy (three rows, random lists, and the absorption strategy) and Kuperberg, Lovett and Peled (large uniform indices). |
| A1 · Claims and evidence | PASS, AI-reviewed | [Review record](audit/README.md). The section reviews and one end-to-end reading found no unsupported step. A cold claims check of the paper's front matter, README and records was made and its fixes applied. Not covered by a proof check: the passages changed after the end-to-end reading, which the review record lists, and the cited results of others. Process-separated AI reviews only; no independent human expert has examined the proofs. |
| R1 · Reproduction and archive | PASS | [Build and evidence](VERIFICATION.md), [citation](CITATION.cff), [correction policy](CORRECTIONS.md) and [license](LICENSE). [Manifest](MANIFEST.sha256). `make verify` and `make paper` were repeated on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one. Tag, archive and DOI: see Publication below. |

**Prose.** The author approved the title and the abstract, which is also the README introduction, on 28 December 2026 (local time), in a dated entry kept with the release workspace. The other sections have not been approved line by line.

The primary object is a proof. The release has no numerical experiment or computer certificate. The repository is a public GitHub repository, [jeff-kline/difference-matrices-large-groups](https://github.com/jeff-kline/difference-matrices-large-groups), controlled by the author; it was made public on 29 December 2026 (UTC), with the author's approval, before any tag. The archive route is the Zenodo GitHub integration.

**Publication.**
- GitHub published v1.0.0 on 29 December 2026 at 02:23 UTC. The annotated tag `v1.0.0` (tag object 26bba92, tagger the author's GitHub noreply identity) points to commit f03eeaba69c8d1e191433212db2f95dcdf7e84dd. [Release](https://github.com/jeff-kline/difference-matrices-large-groups/releases/tag/v1.0.0)
- Zenodo record 25736113: version DOI [10.5281/zenodo.25736113](https://doi.org/10.5281/zenodo.25736113), all versions [10.5281/zenodo.25736112](https://doi.org/10.5281/zenodo.25736112). Title, creator, version v1.0.0, date, license GPL-3.0 and status match, and both DOIs resolve. DataCite registered the version DOI at 02:24 UTC.
- The Zenodo file `jeff-kline/difference-matrices-large-groups-v1.0.0.zip` (534881 bytes, MD5 6be197a1e1d48c775862f371dc5b7cd5, SHA-256 390b3422f4272f81e8486ee4db0f5203ef2dd46f1ee84341d7d027c7bf5669ab) is byte-identical to the GitHub `zipball/v1.0.0`, downloaded after the release.
- `make verify` and `make paper` pass on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one (SHA-256 f638f5485fdcc247904f371dd96c51726d80624791c9a5bad0fd1b164f094453).
- Site entry: published on [jeff-kline.github.io](https://jeff-kline.github.io/) on 28 December 2026 (local time), with the version DOI.
