# CET-E05b · Signed sewing for RibbonLinks row 34, local #84

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex at checkout `fcf83d50164b`. The frozen issue specifies gpt-6.2-sol/ultra for the bounded reader. Actual serving settings are unavailable for independent verification. The only candidate input is the row-34 result with byte SHA-256 `7d7ddd741170f8b909762c1ce1e46cd80848db3b13e6b7c13240cbc484ec509d`, local word `aaGCHgAhegEHEHEHgA`. The sewing starts from the archived marked exterior. The archived geodesic record gives its provenance. [Freeze](14_ROW34_84_FREEZE.md) · [Original row](../../numerics/03_ribbonlinks/row_34_result.json) · [Full receipt](../../numerics/06_row34_84/receipt.json)

The signed check identifies the positive zero surgeries of the ribbon seed \(K\) and recipient \(J\). The framed image of the literal recipient's zero-framed meridian is the **positive** core \(m\) with coefficient \(+2\). Both dual cores are unknotted. Sewing the ribbon disk exterior to the reversed recipient trace gives a smooth homotopy four-sphere with a disk for \(J\) in its outward coordinate puncture. Ordinary-ball sliceness and smooth recognition of the closed sphere remain open.

## Controls read first

- The completed row-5 replay and its archive give identical decorated inputs and results. There were 94 geodesics and one noncore hit at index 6, word `hfiH`, slope \((0,1)\) and seed-side unknot longitude \((-1,1)\), giving \(+1\). This checks the framing subtraction in the archived basis. [Completed row-5 comparison](../../numerics/03_ribbonlinks/row_05_control.json)
- Signed #75 uses order \((K,m)\) and the same three required pairs of filling slopes below. Its literal recipient map gives \(-I\) to the rebased cusp and thus the negative core with coefficient \(+3\). The orientation of the core and the integer framing are separate checks. #75 also supplies the outward puncture convention and a stricter retriangulation audit. [Signed #75 control](../../../../investigations-2/09_embedded_surface_disproof/03_marked_disk_witnesses/reviews/E01_INDEPENDENT.md)

## Two exteriors and the signed map

Use \(e=(1,0)\), \(l=(0,1)\) and column-vector slope actions. In original \(Y\) coordinates, the cusp order is \((K,m)\). The exact decorated inputs are

```text
Y  xLLvvvPLwPMMQAQQccejjknnprtrpoovvuustwuwwiijfsxaldwbffgppssjrtnun_BabBabBb
X  yvLvLvwwPvAQQAQQQejnmqkouvtunrswwrsxtvtxwxrtcvdfuldhhbqitkfcarkkpcm_BabB
```

Filling cusp 1 of \(Y\) along \(e\) restores the seed exterior. The literal 12-crossing certificate PD and the archived seed triangulation each map to this exterior with cusp image \([0]\), action \(+I\), determinant \(+1\), and inverse \(+I\). Thus \(\mu_K=e\) and \(\lambda_K=l\) at cusp 0 with their original signs. Filling cusp 0 along \(l\) produces \(Y(l,-)\), with a unique comparison to \(X\) acting by \(+I\) in both directions in the stored peripheral bases. The terminal oriented signatures on both sides agree in each row.

| Arrow | Decorated terminal signature |
| --- | --- |
| Seed PD to restored seed and archived seed to restored seed | `tvLLLvMzAPPQQkcdghmkpoqlponsrrspsrgfagagtpabtatooorjvv_BbDc` |
| \(Y(l,-)\) to archived recipient \(X\) | `zLLLvLvAMAPwzwQQQkbddgjnlmqllpsustswxyvwxyxydwfolhgjabbjpamfgckpbsoeoa_abBb` |
| Literal recipient PD to rebased \(X\) | `zLLLvLvAMAPwzwQQQkbddgjnlmqllpsustswxyvwxyxydwfolhgjabbjpamfgckpbsoeoa_BbaB` |

The one recipient extraction yielded an 82-crossing PD with compact SHA-256 `af211d8984f59e5e75338c84deb6b7fc2fac35526bd27e40082ed5f5a4665159`. The rebuilt exterior maps to \(X\) rebased with meridian \(l\) and longitude \(-e\). These columns have determinant \(+1\), and the PD comparison to that rebased exterior is unique \(+I\) with inverse \(+I\). Thus the maps on cusp 1 of original \(Y\) are \(\mu_J\mapsto l\), \(\lambda_J\mapsto-e\) and, inversely, \(l\mapsto\mu_J\), \(e\mapsto-\lambda_J\). The orientation-preserving \(\phi:S^3_0(J)\to S^3_0(K)\) uses the positive common filling and the inverse of the restored-seed comparison on the seed side. The PD and marked \(X\) specify \(J\) without a table alias. [Raw and canonized maps](../../numerics/06_row34_84/receipt.json) · [Literal PD and positive comparison](../../numerics/06_row34_84/recipient_pd.json)

## Fillings, signs and both lifts

The closed filling witnesses are simplified presentations computed on the marked triangulations. The two trivial groups yield the two \(S^3\) identifications by smooth three-dimensional Poincaré.

| Filling on original \(Y\) | Meaning | Witness |
| --- | --- | --- |
| \((e,e)\) | Seed \(S^3\) | Zero generators and zero relators |
| \((l,l)\) | Recipient \(S^3\) | Zero generators and zero relators |
| \((l,e)\) | Common positive zero surgery \(Z\) | \(H_1=\mathbb Z\), three-generator presentation in receipt |
| \((e,l)\) | Crossed basic slopes | \(\langle a\mid a^2\rangle\), \(H_1=\mathbb Z/2\) |
| \((e,-)\) | Seed-side lift exterior | \(\langle a\mid\rangle\), original peripheral words \((a^{-1},a^{-2})\) |
| \((-,l)\) | Recipient-side lift exterior | \(\langle a\mid\rangle\), original peripheral words \((a^{-2},a)\) |
| \((e,(-2,1))\) | Seed-side lift longitude filling | \(\langle a\mid\rangle\), \(H_1=\mathbb Z\) |

In the unfilled group the meridians \(x=[\mu_K]\), \(y=[\mu_m]\) give an integral basis of \(H_1\), and the peripheral images in cusp order are \(((x,y),(y,x+2y))\). Thus the Seifert longitude of \(m\) is \((-2,1)\) and represents \(x\), with linking number \(+1\). On \(Y(l,-)\) the remaining ordered basis represents \((0,x)\), so the vector \(-e\) is the positive recipient longitude in the basis with meridian \(l\). In \(Z\), the class of \(\phi(\mu_J)\) is \(x\), and this curve normally generates by the actual \(S^3\) refill. The push-off of the positive core on the seed side is \(l=2\mu_m+\lambda_m\). [Integral peripheral abelianization](../../numerics/06_row34_84/joint_homology.json)

On the recipient side, choose the other lift \(n\) with meridian \(l\) at cusp 0. After filling cusp 1 along \(l\), the relation is \(x+2y=0\). Its positive Seifert basis on cusp 0 is \((\mu_n,\lambda_n)=(l,(-1,-2))\), with determinant \(+1\). The inverse image of the positive seed meridian has push-off \(e=-(2\mu_n+\lambda_n)\), so its coefficient is also \(+2\), with core orientation \(-n\). In the chosen positive basis \((\mu_J,\mu_n)\) the recipient pair has linking number \(-1\). Both cyclic complements are exteriors of actual knots in the two \(S^3\) fillings, so these knots are unknots by the cyclic knot group criterion. [Papakyriakopoulos, `3, consequence (i)](https://www.maths.ed.ac.uk/~v1ranick/papers/papa.pdf#page=3) · [Group data and slopes](../../numerics/06_row34_84/receipt.json)

## Four-dimensional consequences

The ribbon certificate on \(K\) uses band `0114_0_0`. On the literal input it gives a two-component diagram, and simplifying deletes both components as unlinked unknots. Push the saddle and two caps into the standard ball to obtain the connected ribbon disk \(D\). Its exterior \(E_D\) has boundary \(+S^3_0(K)\), homology of a circle, and normally generating meridian. Gluing \(-X_0(J)\) along \(\phi\) gives \(\Sigma=E_D\cup_\phi(-X_0(J))\). The trace is simply connected and the boundary image contains the normally generating disk meridian, so van Kampen gives \(\pi_1(\Sigma)=1\). Boundary \(H_1\) maps isomorphically to \(H_1(E_D)\) by the meridian. Boundary \(H_2\) maps isomorphically to \(H_2(X_0(J))\) by the pair sequence and the trace's zero intersection form. Mayer–Vietoris gives integral homology \(S^4\). Hurewicz and Whitehead give its homotopy type. [Manolescu–Piccirillo, Lemma 3.3](https://arxiv.org/html/2102.04391#S3.SS2)

Remove a concentric coordinate ball in the actual trace 0-handle. Its positive chart in the reversed trace uses a reflection, which is undone in the outward boundary chart of the complement. The product annulus and oriented two-handle core give a smooth disk with the literal signed \(J\) as its boundary. Ordinary smooth nonsliceness of this \(J\) would exclude standardness using ambient isotopy of the parametrized coordinate ball in a standard sphere. [Signed #75 chart and the analogous proof](../../../../investigations-2/09_embedded_surface_disproof/03_marked_disk_witnesses/reviews/E01_INDEPENDENT.md#disk-exterior-puncture-and-spheres)

The trace double \(X_0(K)\cup_\phi(-X_0(J))\) has form \(\left(\begin{smallmatrix}0&1\\1&2\end{smallmatrix}\right)\) using \(K\) and the positive transported \(m\). It is even, so the specific boundary map extends to a topological trace homeomorphism by Manolescu–Piccirillo Theorem 3.7. The \(+2\) lift does not meet the zero-framed unknot hypothesis of Definition 3.12 and Theorem 3.13. A different diagrammatic lift of the same framed boundary curve would need its own unknot and framing check. Row 34 local #55 is a separate archived zero-framed lead with a separate sewing. Oliveira-Smith's known-standard example uses an odd lift at \(+1\) and a specific Kirby cancellation carrying its ribbon disk and lift. The \(+2\) result supplies no such diagram for #84. [Trace criteria](https://arxiv.org/html/2102.04391#S3.SS3) · [Property U](https://arxiv.org/html/2102.04391#S3.SS4) · [Oliveira-Smith, §§2.1–2.3](https://arxiv.org/html/2603.23717v1#S2)

## Execution and certificate scope

The pinned Python 3.10.0 environment used SnapPy 3.1.1, snappy_manifolds 1.4, Spherogram 2.4.1 and SymPy 1.14.0. The first candidate invocation reached the homology report but used the wrong list shape for the SnapPy peripheral method, so its in-memory comparisons were lost. The raw bare signatures differ on all three comparisons. The corrected run repeated only the successful canonization path and saved its forward and inverse terminal maps. The completed main replay took 0.058 measured seconds and peaked at 144,752,640 bytes. The single separately bounded PD extraction took 2.208 seconds and peaked at 206,651,392 bytes. The integral two-cusp calculation uses the recorded words and exact arithmetic. The comparison is checked at the software level for the raw-to-terminal triangulation legs and group simplifications. A separately verified elementary move sequence and a smooth handle cancellation remain outside this receipt. [Replay](../../numerics/06_row34_84/replay.py) · [Integral calculation](../../numerics/06_row34_84/joint_homology.py) · [PD extraction](../../numerics/06_row34_84/extract_pd.py)
