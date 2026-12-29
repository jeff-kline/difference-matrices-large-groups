# Verification

No result depends on a computer calculation. The evidence for the theorems is the proofs in the paper; parts of them are also checked in Lean, as described below. AI systems reviewed the proofs in contexts separate from the ones that wrote them, and [audit/README.md](audit/README.md) lists what each review covered, what it found and what was changed. No independent human expert has examined them.

## Files

`make verify` compares every file with `MANIFEST.sha256`, using `sha256sum` or `shasum -a 256`. The manifest covers every file of the release except itself.

## Rebuilding the paper

`make paper` replaces `paper/main.pdf` with a rebuilt copy. It needs `pdflatex`, `glyphtounicode.tex` and the packages `amsmath`, `amssymb`, `amsthm`, `booktabs`, `microtype`, `fancyhdr`, `geometry`, `xcolor` and `hyperref`. It runs three passes and fails if the last log reports an undefined reference, an overfull box or a request to run LaTeX again. The recorded compiler is pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2021/MacPorts).

SHA-256 of `paper/main.pdf`, version 1.1.0, living copy with the DOI and the release times: `a23d376481541c47b9c23c3a176d4c0e00bdc978322b2d137a9b39284a0f51ae`

Version 1.1.0, tagged copy: `800c40189671f1e742a4ede278ff38db8e046cfdbdbd7de6b95ab5edf74cb905`. `make paper` on its Zenodo archive reproduces it.

Version 1.0.0: the tagged PDF has SHA-256 `f638f5485fdcc247904f371dd96c51726d80624791c9a5bad0fd1b164f094453`, and `make paper` on the Zenodo archive reproduces it.

## Formal proofs in Lean

The Lean 4 files are in [`lean/`](lean/), with Lean and Mathlib v4.36.0. The [README](README.md#formal-verification) says which results they cover and what they assume. GitHub Actions builds them on every push to `main`, `lean` or a `lean-*` branch that touches `lean/` ([workflow](.github/workflows/lean.yml)). The run fails if Lean gives any warning while building the target `DiffMat`, if `lean/DiffMat.lean` or a file in `lean/DiffMat/` contains `sorry`, `admit`, `native_decide` or a line beginning with `axiom `, or if a declaration listed in `lean/DiffMatAudit.lean` uses an axiom other than `propext`, `Classical.choice` and `Quot.sound`. Warnings of the GitHub runner itself do not count.

[`evidence/lean-axioms.txt`](evidence/lean-axioms.txt) is the axiom report of CI run [52440332744](https://github.com/jeff-kline/difference-matrices-large-groups/actions/runs/52440332744) on commit 7a9e76a, the tip of the branch `lean` that this version merges. The only later change in `lean/` is the version number in `lakefile.toml`. [Run 52443546793](https://github.com/jeff-kline/difference-matrices-large-groups/actions/runs/52443546793) built the tagged commit 07e642e and gave the same report. `make lean` repeats the build and compares the report. It was not run on the author's laptop.
