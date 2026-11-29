# ESD-E17 · Two signed crossing changes and the remaining Floer order

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E17 on checkout `fe5ddadc2805`. Actual serving model and effort unavailable. The frozen [WEX-E08](../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md#literal-diagrams-and-primary-row-check) knot has compact PD SHA-256 `f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`. The input is its first signed PD, using increasing arc labels for the orientation in standard outward-oriented \(S^3\). This combines an exact diagram certificate with primary theorem checks.

Switch crossings **1 and 7** of the original 16-row PD. The resulting signed diagram reduces to the unknot by 18 Reidemeister moves. The two crossing changes have opposite signs. For this \(K\),

\[
u(K)\leq 2,\qquad g_4(K)\leq 1,\qquad \operatorname{Ord}_v(K)\in\{1,2\}.
\]

The order is for the \(v\)-torsion of \(HFK^-(K)\) over \(\mathbb F_2[v]\), with \(u=0\). The two remaining cases have different consequences. Order two rules out every ordinary-ball disk with two radial minima. Order one allows that count under the one-variable bound. Smooth sliceness and the two-variable chain order remain open at this scope. [E06 direction and conventions](../reviews/E06_MOVIE_CHALLENGE.md) · [Juhász–Miller–Zemke, Corollary 1.5](https://arxiv.org/pdf/1904.02735#page=2)

## Signed Reidemeister certificate

Originally row 1 has over-traversal \(1\to2\), so its crossing sign is positive. Row 7 has over-traversal \(10\to11\), so its sign is negative. Switching either interchanges the two visits' crossing heights and reverses its sign. All later moves occur in the signed switched diagram. Rows and edges in this table are current labels. Surviving rows retain their relative order after a deletion, with consecutive numbering restored. After deleting visits, arc 1 is the outgoing arc of the first retained visit in the traversal list. The remaining arcs follow in cyclic order.

| Move | Current rows bounding the face | Directed face walk's edge labels |
|---|---|---|
| III | 12, 13, 16 | 19, 26, 32 |
| III | 14, 16, 15 | 27, 31, 23 |
| II | 7, 8 | 29, 11 |
| I | 14 | 26 |
| II | 12, 13 | 25, 21 |
| II | 10, 11 | 17, 22 |
| III | 7, 8, 9 | 10, 15, 17 |
| I | 9 | 16 |
| II | 6, 8 | 9, 14 |
| III | 1, 2, 3 | 1, 7, 3 |
| III | 3, 4, 5 | 4, 10, 6 |
| I | 3 | 5 |
| III | 3, 4, 5 | 4, 7, 9 |
| I | 5 | 8 |
| III | 2, 4, 3 | 6, 4, 8 |
| I | 4 | 5 |
| II | 2, 3 | 4, 6 |
| I | 1 | 2 |

The [checker](../numerics/e17_unknotting_witness.py) verifies the input digest through the existing loader and reconstructs the signed PD from the orbit of crossing visits. It crosses each edge to its twin dart, then advances one counterclockwise slot to obtain the face walk. A one-edge face supplies the type I curl. For type II the distinct vertices share a bigon with one over–over side and one under–under side, and their signs are opposite. The two visits to each removed crossing are deleted. For type III the three sides are respectively over–over, under–under and mixed. This supplies the compatible heights of the three local strands. Each side's two consecutive visits are interchanged, keeping all crossing signs. The reconstructed rotation system has \(c+2\) faces at every nonempty stage, as required for the connected planar diagram. The embedded moves preserve the component, so the crossingless output is the unknot. Running `python3 papers/investigations-2/09_embedded_surface_disproof/numerics/e17_unknotting_witness.py` gives crossing counts `16 16 16 14 13 11 9 9 8 6 6 6 5 5 4 4 3 1 0`.

Alishahi–Eftekhary, Corollary 1.2 and §4, bound the maximal one-variable torsion exponent by the unknotting number. Juhász–Miller–Zemke state this as \(\operatorname{Ord}_v(K)\leq u(K)\) in their Remark 1, with the same one-variable convention used here. The known nontriviality of this signed knot gives the lower bound one by [E06](../reviews/E06_MOVIE_CHALLENGE.md#direction-of-the-floer-constraints). For the genus bound, the signed certificate gives \(U_s(K)\leq 1\) in Livingston's notation, since one change of each sign reaches the unknot. His Theorem 5.3 then gives \(g_4(K)\leq 1\) in the standard ball. [Alishahi–Eftekhary](https://msp.org/gt/2020/24-5/gt-v24-n5-p04-s.pdf) · [Juhász–Miller–Zemke, Remark 1 and §7](https://arxiv.org/pdf/1904.02735) · [Livingston, Definition 5.2 and Theorem 5.3](https://msp.org/agt/2002/2-2/agt-v2-n2-p14-p.pdf#page=8)

## Exact order still requires Floer data

The direct retrieval investigation checked the installed Python paths and local package locations for the calculator, SageMath and SnapPy. The public package is identifiable on PyPI and its maintained GitHub repository is indexed. The shell could not resolve either the public raw source host or the Python file host. The web reader refused the calculator's Princeton source ZIP as an unsupported response type, and the raw source files did not come through the reader. Hanselman's own calculator repository was readable at the indexed documentation level. It explains why the raw complex for the full 16-crossing nonalternating census was too large to post. His published condensed table, still the appropriate alternate input, exceeds the web reader's content limit at 10,458,279 bytes. No exact row bytes, executable package or signed target complex were recovered. [E05 extractor and input convention](E05_FLOER_INPUT.md) · [Calculator project](https://github.com/3-manifolds/knot_floer_homology) · [Szabó distribution](https://web.math.princeton.edu/~szabo/HFKcalc.html) · [Hanselman code](https://github.com/hanselman/CFK-immersed-curves) · [Hanselman table index](https://web.math.princeton.edu/~jh66/software.html)

The two-choice bound makes a smaller independent algebraic test possible. For \(C=CFK/(u)\), let \(d_j=\dim_{\mathbb F_2}H(C/v^j)\) for \(j=1,2\), where \(d_1\) is the hat rank. If \(n_i\) is the multiplicity of \(\mathbb F_2[v]/(v^i)\) in \(H(C)\), the multiplication-by-\(v^j\) exact sequence and the single free tower give

\[
d_1=1+2n_1+2n_2,\qquad d_2=2+2n_1+4n_2,\qquad d_2-d_1=1+2n_2.
\]

Thus \(d_2-d_1=1\) gives order one, and \(d_2-d_1\geq 3\) gives order two. It suffices to retain the specialization's constant and linear \(v\)-terms to compute these two finite ranks on a supplied chain model. The hat rank alone does not give their difference. [Cyclic torsion decomposition and multiplication exact sequence, Zhu §§1–2](https://borowiecki.dev/pdf/2611.24539)
