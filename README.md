# sc-tutorial

Reproducibility notes for the [Theis Lab single-cell tutorial](https://github.com/theislab/single-cell-tutorial)
(Luecken & Theis, 2019) run in a patched Docker environment compatible with JupyDo.

## Contents

- notebooks/Case-study_Mouse-intestinal-epithelium_fixed.ipynb - the tutorial
  notebook as executed, with deviation notes inline
- Dockerfile - image definition (FROM leanderd/single-cell-analysis:210114@sha256:71143c9c...,
  tutorial cloned at pinned commit 12a86e12...)
- .github/workflows/build.yml - GitHub Actions: builds and pushes the image to
  ghcr.io/<owner>/sc-tutorial
- notebooks/requirements.txt - pinned Python dependencies

## Build locally

    docker build -t sc-tutorial:latest .
    docker run --rm -p 8889:8888 sc-tutorial:latest

Then open http://localhost:8889

## Run on JupyDo

The image is built automatically on push to main and pushed to GHCR:

    ghcr.io/<owner>/sc-tutorial:latest

The package must be set to **public** in GitHub Settings -> Packages.

## Status

This is a working artifact. The notebook is fully executed end-to-end, with
R sections (Slingshot, Monocle2, MAST) completing. Deviation notes are inline
in the notebook (# FIX, # NOTE, # D4, etc.) and will be consolidated into
docs/DEVIATIONS.md in a follow-up commit. Some internal comments are in Italian
because this was a solo working log; the container, the workflow, and this
README are in English.

## Environment

| Component | Original (tutorial, 2019) | This run |
|---|---|---|
| scanpy | 1.4.6 | 1.8.2 |
| anndata | 0.7.1 | 0.7.8 |
| louvain | 0.6.1 | 0.7.0 |
| python-igraph | 0.8.0 | 0.9.8 |

## Attribution

Original tutorial: Luecken, M.D., Theis, F.J. Current best practices in
single-cell analysis: a tutorial. Mol Syst Biol 15, e8746 (2019).
Data: Haber et al., Nature 555, 251-255 (2018).
