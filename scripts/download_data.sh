#!/usr/bin/env bash
# download_data.sh - fetch raw data and auxiliary files for the notebook.
# Idempotent: skips steps whose output already exists.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

DATA_DIR="$REPO_ROOT/data/Haber-et-al_mouse-intestinal-epithelium/GSE92332_RAW"
TUTORIAL_COMMIT="12a86e1277bd1a97f1ecc22533fcdbe843a56dc1"
MACOSKO_URL="https://raw.githubusercontent.com/theislab/single-cell-tutorial/${TUTORIAL_COMMIT}/Macosko_cell_cycle_genes.txt"

mkdir -p "$DATA_DIR"

# 1. Raw data
if ls "$DATA_DIR"/GSM2836573_* >/dev/null 2>&1; then
    echo "[data] already present in $DATA_DIR, skipping download"
else
    echo "[data] downloading GSE92332_RAW.tar from GEO (~400 MB)..."
    TMP_TAR="$(mktemp -d)/GSE92332_RAW.tar"
    wget -O "$TMP_TAR" "https://www.ncbi.nlm.nih.gov/geo/download/?acc=GSE92332&format=file&file=GSE92332_RAW.tar"
    echo "[data] extracting Regional samples (GSM2836573-578)..."
    tar -xf "$TMP_TAR" -C "$DATA_DIR"
    rm -f "$TMP_TAR"
    find "$DATA_DIR" -name "GSM*" ! -name "GSM283657[3-8]_*" -delete
    find "$DATA_DIR" -name "*.gz" -exec gunzip {} \;
    echo "[data] done: $(ls "$DATA_DIR" | wc -l) files in $DATA_DIR"
fi

# 2. Auxiliary: Macosko cell-cycle gene list
MACOSKO="$REPO_ROOT/Macosko_cell_cycle_genes.txt"
if [ -f "$MACOSKO" ]; then
    echo "[aux] $MACOSKO already present, skipping"
else
    echo "[aux] downloading Macosko_cell_cycle_genes.txt..."
    wget -O "$MACOSKO" "$MACOSKO_URL"
fi

echo
echo "All set. Open notebooks/Case-study_Mouse-intestinal-epithelium_fixed.ipynb in JupyterLab."
