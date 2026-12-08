FROM leanderd/single-cell-analysis:210114@sha256:71143c9c065bc12049ce50ae9c63ef07f32af07fa39d00940e4eb8c7e4811e5a

WORKDIR /work

COPY notebooks/Case-study_Mouse-intestinal-epithelium_fixed.ipynb /work/notebooks/

RUN git clone https://github.com/theislab/single-cell-tutorial.git /work/single-cell-tutorial \
    && git -C /work/single-cell-tutorial checkout 12a86e1277bd1a97f1ecc22533fcdbe843a56dc1 \
    && SRC="$(find /work/single-cell-tutorial -name Macosko_cell_cycle_genes.txt | head -n1)" \
    && test -n "$SRC" \
    && ln -sf "$SRC" /work/Macosko_cell_cycle_genes.txt

WORKDIR /work
