# ESD-E28 · A nonperipheral exterior arc on the signed companion

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model and effort unavailable. Checkout `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`. Use the first WEX-E08 PD, compact JSON SHA-256 `f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`, and the preferred-longitude companion tube \(V=\nu K\) for \(K=16n68278\). Let \(E=\overline{S^3\setminus V}\) and \(T=\partial V\) in the oriented standard \(S^3\). [Frozen B13 request](../research-progress/handoffs/REQUEST_MIXED_BAND_ROUND_20261129.md) · [WEX-E08 signed input](../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md#literal-diagrams-and-primary-row-check) · [E27 lower-band test](E27_SATELLITE_LOWER_BAND.md)

A proper exterior arc with both endpoints in the arc-1 patch represents the based meridian of diagram arc 3. This meridian does not commute with the arc-1 meridian in an explicit \(A_5\) quotient. The chosen arc has no interior local knot and is not boundary-parallel. It supplies the exterior part of a twice-transverse band on the winding-one satellite. The strip inside the companion torus and the surgery outputs remain separate data.

## Signed group and finite certificate

Label each Wirtinger generator \(x_i\) by the first arc of its overpass interval, starting just after an undercrossing. Use positive oriented meridians based from above the page, then change basepoint to \(o\) on a small upper patch of \(T\) at a regular point of arc 1. The changed basing runs radially upward from \(o\) into the overhead region. The arc-1 meridian is \(m=x_{31}\), since the cyclic overpass interval is \(31,32,1,2\). The witness is \(w=x_3\), the generator starting on the outgoing under-edge numbered 3. In the WEX cyclic-slot convention write a relation as \((i,j,k,\epsilon)\) for \(x_k=x_j^\epsilon x_i x_j^{-\epsilon}\), where \(i,j,k\) label the incoming under, over and outgoing under generators. For a PD row \((a,b,c,d)\), use \(\epsilon=+1\) when the overpass runs \(b\to d\), and \(-1\) when it runs \(d\to b\). For the first case the overpass points from south to north when the underpass points east. The change from the incoming overhead whisker to the outgoing whisker by passing below that overpass is a negative over meridian. Thus the outgoing under meridian is obtained by positive conjugation of the incoming one. Reversing the over arrow gives the other sign. [Rolfsen, *Knots and Links*, §3D](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/rolfsen.pdf) · [WEX-compatible sign check](E01_TWO_HALVES.md)

In PD row order the complete signed relators are

```text
 3 31  5 -1      31  7  3 -1       7  3  9 -1      14  5 15 +1
 5 15  7 +1       9 15 10 -1      28 10 30 +1      10 28 12 +1
20 12 22 +1      12 20 14 +1      22 15 25 +1      15 31 19 -1
19 26 20 +1      26 22 28 +1      30 22 31 -1      25 31 26 -1
```

Write a permutation of \(0,1,2,3,4\) as its five images, and multiply as composition with the right factor applied first. The images below satisfy all sixteen conjugations.

| Generator | Image | Generator | Image |
| ---: | --- | ---: | --- |
| 3 | `20413` | 19 | `14302` |
| 5 | `43021` | 20 | `20413` |
| 7 | `32410` | 22 | `12340` |
| 9 | `24103` | 25 | `43021` |
| 10 | `24103` | 26 | `24103` |
| 12 | `32410` | 28 | `43021` |
| 14 | `40123` | 30 | `12340` |
| 15 | `32041` | 31 | `12340` |

In particular the two products are \(\rho(mw)=\texttt{31024}\) and \(\rho(wm)=\texttt{04132}\). Generating the subgroup with \(\rho(m),\rho(w)\) gives sixty elements, so \(\rho\) is onto \(A_5\). The [replay](../numerics/e28_quotient.py) reconstructs the signed relators from the frozen source, enumerates class colorings fixing \(\rho(m)\) to the class representative, and verifies the returned assignment directly. In each state it removes colors unsupported at a crossing and then branches on a remaining generator. The class of three-cycles has size 20 and exhausts its branches in 93 states without a noncommuting pair involving \(m\). The first five-cycle class has size 12 and gives the certificate in 12 states. The search stops there. Each class has a 90 CPU second ceiling.

Let \(P_T\) be the image of \(\pi_1(T,o)\) in \(\pi_1(E,o)\). Every element of \(P_T\) commutes with \(m\). For \(p,q\in P_T\), the commutator convention \([m,w]=mwm^{-1}w^{-1}\) gives

\[
[m,pwq]=p[m,w]p^{-1}\ne1.
\]

Thus \(w\notin P_T\) and changing either endpoint whisker around the boundary torus cannot move it into \(P_T\). A boundary-parallel proper arc would give a peripheral based class by pushing across its parallelism disk, so the geometric representative below fails that boundary-parallel test independently of the boundary whiskers.

## Embedded arc and local-knot check

Choose two distinct close points \(p_-,p_+\) on the arc-1 patch, with a short joining interval \(\delta\subset T\) containing \(o\). Orient the return interval from \(p_+\) to \(p_-\). In the projected diagram choose the same simple dual path as E11 from arc 1 to arc 3. The incident face sets in that numbering are \(\{0,3\}\) and \(\{4,5\}\), and the route goes from 0 to 5 across arc 9. Rise normally from the arc-1 patch, follow this path above the whole diagram, and descend near the regular part of arc 3. This is a representative of the overhead Wirtinger whisker. At its end take a small meridional disk \(D_3\) transverse to the oriented knot at arc 3. Its boundary lies outside \(V\) and its interior meets \(K\) once positively. The end of the whisker approaches a short interval of \(\partial D_3\) from above. [Dual path convention](E11_MIXED_BANDS.md#diagrams-markings-and-an-embedded-rectangle)

Thicken the access path to a narrow rectangle with one short side \(\delta\) and the other that interval of \(\partial D_3\). In the collar at \(T\), it runs normally into \(E\). Away from those end charts the whisker is disjoint from \(V\) and \(D_3\), so compactness permits a width disjoint from both. At \(D_3\) put the attaching edge on its outer boundary and round the joined disk. Its boundary consists of \(\delta\) and a single proper arc \(e\subset E\), with interior disjoint from \(T\) and with both ends transverse to \(T\). Along \(e\), follow one side of the access strip, go once around the meridional disk in the positive direction, and return along the other side. With the two whiskers in \(\delta\) from \(o\), this is precisely the meridian \(x_3\) transported along the overhead whisker. The loop \(e\cup\delta\) has meridional coefficient \(+1\) in \(H_1(E;\mathbb Z)\), using the return interval just fixed.

After forgetting \(K\), the closed curve \(e\cup\delta\) bounds the smooth joined disk in \(S^3\) and is an unknot. For any interior ball of \(E\) meeting \(e\) in a spanning arc, its sphere misses \(\delta\) and meets this closure twice. Cutting the unknot along that sphere shows that the arc in the ball has unknot closure. Thus the chosen exterior core has no local knot cut off by a ball in \(\operatorname{int}E\), as required in E27. The disk itself is punctured by \(K\) and supplies no boundary parallelism in \(E\). [Two-point sphere argument](E09_LOCAL_SUM_PIVOT.md#splitting-bands-disjoint-from-the-decomposing-sphere)

For the fixed \(J=P(K)\subset\operatorname{int}V\), two inside continuations can run from the two mouths through product collars to distinct regular feet of \(J\). In \(V\) choose the continuations as embedded disjoint arcs off \(J\) except at their feet, using relative general position of curves and prescribed transverse endpoint germs. Smooth these to \(e\). The core has exactly two transverse intersections with \(T\). A narrow normal framing with opposite coherent end directions gives an oriented splitting rectangle and can be made a product near both mouths. This establishes an available exterior segment for that geometry. The two inside routes, a reference strip framing for their full geometry and the output knot/link types still have to be fixed and tested. [E22 upper movie](E22_AXIS_PATTERN.md) · [E27 framing and output tests](E27_SATELLITE_LOWER_BAND.md#a-concrete-class-with-two-transverse-crossings)
