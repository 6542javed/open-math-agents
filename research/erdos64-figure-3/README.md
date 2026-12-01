# An 8-cycle in Figures 3 and 4 of *On 2-power unicyclic cubic graphs*

On page 339, Pirzada, Shah, and Baskoro state that the graph in Figure 3 has no 8-cycle. The displayed graph has the cycle `0–1–2–5–6–3–7–4–0`. Figure 4 uses intact copies of Figure 3, so those copies carry the same cycle into the larger graph. Erdős Problem 64 remains open. [Paper and figures](https://www.ejgta.org/index.php/ejgta/article/download/1312/pdf_224#page=3) · [Erdős Problem 64](https://www.erdosproblems.com/64)

In order from 0 through 7, the vertices are the left shoulder, midpoint of the horizontal line, right shoulder, apex, inner left, inner right, bottom left, and bottom right. [Lean certificate](Erdos64PublishedGadget.lean)

## Reproduce the checks

Use Lean 4.33.1 and the Mathlib revision in the pinned Formal Conjectures checkout. The repository’s `tools/oma.sh setup` prepares that checkout at `.oma/formal-conjectures`. The enumeration uses Python 3.9 or newer and the standard library. Run the commands from the repository root with Lean and Lake on `PATH`. [Pinned Formal Conjectures revision](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53)

```bash
repo=$PWD
(
  cd "${OMA_FC:-$repo/.oma/formal-conjectures}"
  lake env lean -DautoImplicit=false -DrelaxedAutoImplicit=false \
    "$repo/research/erdos64-figure-3/Erdos64PublishedGadget.lean"
)
python3 research/erdos64-figure-3/check_seed_graphs.py
```

Lean checks the eight edges, the distinct vertices, and preservation under any injective adjacency-preserving map. The axiom reports contain `propext`, `Classical.choice`, and `Quot.sound`.

The Python checker covers every edge deletion from an eight-vertex cubic graph. Any marked edge can be relabeled `0–1`, with the other two neighbors of `0` labeled `2` and `3`. After deleting `0–1`, the script enumerates every possible edge set on vertices `1` through `7` with the required remaining degrees. Of the 553 normalized labeled graphs, 25 have only a 4-cycle among the two tested lengths, 24 have only an 8-cycle, and 504 have both. [Enumeration code](check_seed_graphs.py)
