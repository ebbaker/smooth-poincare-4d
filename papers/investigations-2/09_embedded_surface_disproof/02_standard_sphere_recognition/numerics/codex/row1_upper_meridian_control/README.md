# Integral coloring test for a clean upper-saddle passage

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex on 8b71c689c1c9, SSR-E03cf. The selected lead and effort were retained. A bounded gpt-6.2-sol/ultra reader made the checkerboard comparison. Exact serving telemetry unavailable. This concerns the displayed smooth oriented signed #75 link before slides. [Frozen comparison](../../../../research-progress/handoffs/REQUEST_SSR_E03_UPPER_MERIDIAN_CONTROL_20261130.md) · [Six-component source](../row1_lower_strip/receipt.json)

Suppose a spanning disk for \(U_2\) misses \(U_0,U_1\) and meets \(\gamma_u\) once. Omit \(m,\gamma_\ell\). Puncturing the disk gives an embedded annulus to a local meridian of \(\gamma_u\) in the complement of \(U_0,U_1,\gamma_u\). Pushing \(U_2\) along the annulus gives a local Hopf meridian on that marked component. For the integral Fox color presentation each undercrossing imposes \(a+c=2b\), where \(b\) colors the overpass. In the local Hopf diagram the added meridian has just one undercrossing and one color \(y\). Denote by \(x,x'\) the colors of the old strand across its new undercrossing. The relations are \(2y=2x\) and \(x+x'=2y\). Thus \(x'=x\), and \(y-x\) contributes an independent \(\mathbb Z/2\). Setting one old color to zero removes the constant summand on either diagram. This argument works for either sign of the meridian.

| Retained link | Crossings | Reduced integral group |
| --- | ---: | --- |
| \(U_0,U_1,\gamma_u\) | 23 | \(\mathbb Z\oplus\mathbb Z/2\) |
| \(U_0,U_1,U_2,\gamma_u\) | 37 | \(\mathbb Z\oplus(\mathbb Z/2)^2\) |

The observed groups satisfy this necessary condition. The disk with a single upper-circle passage that also clears both other dots remains open. The matrix replay identifies colors across erased crossings, merges overpassing arcs and computes the Smith form after fixing one color. Both signs of Hopf give \(\mathbb Z/2\), and the two-component unlink gives \(\mathbb Z\). A separate computation used the independent signed reader's raw chart and reduced checkerboard forms. For the four-component link the two reduced forms have sizes 17 and 20, and for the deletion they have sizes 14 and 9. Each has free rank one and the listed nonunit factors. Both projections are connected. In this setting the reduced checkerboard presentation gives the Fox invariant factors with the constant-color summand removed. [Smith–Traldi–Watkins, §3, Fox form of Theorem 1 and Definition 7](https://arxiv.org/pdf/1804.02700v2#page=6) [Signed reader](../row1_lower_strip_check/) · [Exact coloring results](receipt.json)

Run from this directory with Python 3.10 and SymPy 1.14.0.

~~~sh
python -B replay.py | cmp - receipt.json
~~~
