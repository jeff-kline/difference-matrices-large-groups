# Release record

**Current verdict: ADMITTED.** Version 1.0.0, 29 December 2026 (UTC). Jeffery Kline. Independent expert review is pending. Admission under the [public research standard](https://jeff-kline.github.io/posts/research-program/index.html) is a release decision. It does not certify correctness or priority, and it is not peer review.

## Difference matrices of every index over large finite groups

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
