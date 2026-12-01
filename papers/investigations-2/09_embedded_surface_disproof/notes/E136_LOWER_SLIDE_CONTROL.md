# E136 · Unit twists exclude the surviving lower slide

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
`726be8d23549`. Actual serving settings are unavailable. Work in the
oriented smooth regular three-sphere of signed positive #75, with
inherited printed arrows and the ordinary-precision qualification of
the signed exterior identification. The exact support is the
`51.1→140.2` cofacial slide of \(m(+3)\) over the positively oriented
zero-framed lower parallel. Denote the slid curve by \(s\) and the
tested dot by \(d=U_1\).
[Frozen comparison](../research-progress/REGISTER.md) ·
[Cofacial panel](../numerics/e133_all_face_pairs.json)

**The actual \((d,s)\) pair is different from the meridian extension
of its own \(s\).** Deleting \(d\) gives nine reflection colorings
over \(\mathbb F_3\). Filling \(d\) with either unit slope gives
only three. Thus the surviving panel entry cannot have a spanning
disk for \(U_1\) meeting \(s\) just once, even after deleting both
other dots and both unslid framed cores.
[Exact replay](../numerics/e136_twist_color.py) ·
[Signed cycles and relation rows](../numerics/e136_twist_color.json)

## Why this comparison is necessary

If a disk for \(d\) meets \(s\) once, remove a small disk about that
point. The remaining annulus in the complement of \(s\) takes
\(d\) to a small normal meridian of \(s\). Extending the circle
isotopy ambiently and fixing \(s\) gives the meridian extension.
This implication survives deletion of all other components.
On a small meridian circle the local Hopf pattern gives the
presentation of the pair group by adjoining \(e=\mu_d\)
to the group of \(s\) and imposing \([e,\mu_s]=1\).
The preferred longitude of the meridian circle in that pattern
is \(\mu_s\) up to common basing conjugation. Filling with
\(\mu_d\lambda_d^{\pm1}\) then eliminates \(e\) and the
commutation relation, leaving the original group with its
\(s\)-meridian intact. This gives the same reflection-coloring
count as deleting \(d\). Geometrically the fillings twist a single
strand in a ball. The group comparison requires only the local
meridian pattern. [Meridian-extension argument](E126_FRAMED_FACE_SLIDES.md)

## The raw pair and surgery words

The source face is
`51.1,70.3,137.0,140.2,141.0,135.0,112.0,116.1,87.1`
in the inherited face orientation. The two foot germs agree
relative to its oriented boundary. Cut the printed \(m\) and
\(\gamma_\ell\) cycles at those regular edge midpoints and join
the oriented intervals across the face. The lower parallel
can be brought to its core in this deletion comparison after
omitting the unslid lower curve. Keeping the three dots yields
102 crossings and dot incidence \((0,1,0)\) on \(s\).
Deleting \(U_0,R\) from that chart leaves 37 crossings on
\((d,s)\). The \(d\) projection is Jordan, so its framed
longitude needs no self-writhe correction. Deleting \(d\) as
well leaves the signed three-crossing knot on \(s\).

Name each Wirtinger generator \(g_k\) by the undercrossing
at the beginning of its arc in the printed arrow. Based just
after raw undercrossing 17 on \(d\), the longitude is the product
of the signed over-arc generators encountered on the trip around
\(d\). The 21-letter raw word freely reduces to
\[
\lambda_d=g_{56}g_{123}^{-1}g_{10}.
\]
Every letter on the raw longitude comes from \(s\), and its
total exponent is \(+1\), as required by the signed linking
number. The two surgery relators are exactly
\(g_{17}\lambda_d\) and \(g_{17}\lambda_d^{-1}\).
They are the two unit slopes on the unknot \(d\).

## Exact color counts

For an odd prime \(p\), use permutations
\(x\mapsto -x+t\) of \(\mathbb F_p\) for the meridians
of \(s\). In either filled group, the longitude has odd sign
under the homomorphism to the sign quotient, so the \(d\)
meridian must also be a reflection. This accounts for all
homomorphisms in the prescribed meridian class. At a crossing
the reflection relation is
\(t_{\mathrm{out}}=2t_{\mathrm{over}}-t_{\mathrm{in}}\).
Each surgery word gives the extra row
\(t_{17}-t_{56}+t_{123}-t_{10}=0\).

| Diagram or filling | Variables | Rank over \(\mathbb F_3\) | Reflection colorings over \(\mathbb F_3\) | Reflection colorings over \(\mathbb F_{11}\) | Reduced integral coloring index |
| --- | ---: | ---: | ---: | ---: | ---: |
| \(s\) after deleting \(d\) | 3 | 1 | 9 | 11 | 3 |
| \(\mu_d\lambda_d\) | 37 | 36 | 3 | 121 | 11 |
| \(\mu_d\lambda_d^{-1}\) | 37 | 36 | 3 | 121 | 11 |

The replay obtains the finite ranks by field elimination
on all Wirtinger rows and the slope row. The nonconstant
\(\mathbb F_3\) assignment \((0,1,2)\) on original generators
\(g_{10},g_{16},g_{21}\) gives a specific control. For the
integral check, set one translation to zero and triangularize
the resulting relation lattice with unimodular Euclidean
row operations. Its full-rank pivot product is the displayed
index. The three-versus-nine count alone distinguishes the
actual filling from a meridian extension.

This excludes the original-dot single-passage cancellation
following the specified crossing-free \(m+\gamma_\ell\) slide.
It adds an obstruction after fixing the cofacial support and
does not address differently wound bands, other preparatory
moves or the smooth type of the closed sphere.

From the investigation directory run
`python3 -B numerics/e136_twist_color.py | cmp - numerics/e136_twist_color.json`.
