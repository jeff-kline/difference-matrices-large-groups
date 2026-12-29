# Verification

No result depends on a computer calculation. The evidence for the theorems is the proofs in the paper. AI systems reviewed the proofs in contexts separate from the ones that wrote them, and [audit/README.md](audit/README.md) lists what each review covered, what it found and what was changed. No independent human expert has examined them.

## Files

`make verify` compares every file with `MANIFEST.sha256`, using `sha256sum` or `shasum -a 256`. The manifest covers every file of the release except itself.

## Rebuilding the paper

`make paper` replaces `paper/main.pdf` with a rebuilt copy. It needs `pdflatex`, `glyphtounicode.tex` and the packages `amsmath`, `amssymb`, `amsthm`, `booktabs`, `microtype`, `fancyhdr`, `geometry`, `xcolor` and `hyperref`. It runs three passes and fails if the last log reports an undefined reference, an overfull box or a request to run LaTeX again. The recorded compiler is pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2021/MacPorts).

SHA-256 of `paper/main.pdf`: `bc0a9c5ffcae0f59abb71db40dc03fa8aedb1df993c83932a375b59ad3899e12`

This living PDF differs from the tagged one only in its title block, which now shows the version, the DOI and the date of first release, in its running header ("Version 1.0.0" for "Release candidate 1.0.0"), and in its section "Release history". The tagged PDF has SHA-256 `f638f5485fdcc247904f371dd96c51726d80624791c9a5bad0fd1b164f094453`, and `make paper` on the Zenodo archive reproduces it.
