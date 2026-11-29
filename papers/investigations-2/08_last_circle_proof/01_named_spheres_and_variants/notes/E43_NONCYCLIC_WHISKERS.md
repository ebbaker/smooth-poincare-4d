# NSV-E43 · Noncyclic whiskers in the three finite targets

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen execution recommendation is gpt-6.2-sol/ultra. Actual serving model and effort are unavailable. The source is \(\mathtt{7d7a0b949290}\) with E22 and E37. The conclusions concern the fixed-basis rank-two comparison on the original coordinate-framed minus sphere. [Frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Exact checker](../numerics/e43_noncyclic_whiskers.py)

The three witnesses cover a finite-index subgroup of conjugators, including \(\langle x^{60},y\rangle\). The length-one word \(g=x\) escapes all three even projectively. In the two-parameter family \(g=x^k y^j\), the three witnesses cover 87 of the 180 classes modulo \((60,3)\).

## Two different substitutions

Use the ordered basis \(x,y\), the prescribed partners \(r,h\), and the words \(v,z,A(v),T(z)\) of E37. In the B06 formula the second substitution sends \(y\) to \(z\), so the actual candidate is
\[
 w_g d=A(v)\,g(x,z)\,T(z)\,g(x,z)^{-1}d(x,y),
 \qquad d\in N_r\cap N_h.
\]
For one of the E37 assignments \(\rho_i\), write \(X_i=\rho_i(x)\), \(Z_i=\rho_i(z)\), \(D_i=\rho_i(A(v))\), \(U_i=\rho_i(T(z))\). Define \(\sigma_i\) by \(x\mapsto X_i,\ y\mapsto Z_i\). The image of the actual candidate is
\[
 D_i\,\sigma_i(g) U_i\sigma_i(g)^{-1}\rho_i(d).
\]
In particular the \(d=1\) test is the equality \(\sigma_i(g)U_i\sigma_i(g)^{-1}=D_i^{-1}\). The matrix substitutions in the checker are compared to direct evaluation of freely reduced signed words. [B06 common lifts](B06_THREE_BLOCK_REDUCTION.md) · [E37 assignments and field convention](E37_SURVIVING_PROGRESSION.md)

## Exact residue table and shortest escape

Entries for \(\mathbf F_{49}\) use the base-seven encoding of E37. A projective matrix order is the first positive power giving either \(I\) or \(-I\). For \(g=x^k y^j\), \(\sigma_i(g)=X_i^k Z_i^j\). Conjugation by \(Z_i\) gives a three-element orbit on \(U_i\), and conjugation by powers of \(X_i\) repeats with its projective order. The checker evaluates the small product of these two periods separately in each target.

| Field | Projective order of \(X_i\) | Projective order of \(Z_i\) | Pairs \((k\bmod\operatorname{ord}X_i,j\bmod3)\) giving \(I\) | Trace squares of \(r,h\) |
| --- | ---: | ---: | --- | --- |
| \(\mathbf F_{17}\) | 4 | 3 | \((0,0),(3,1)\) | \(2,15\) |
| \(\mathbf F_5\) | 3 | 3 | \((0,1),(1,1),(2,1)\) | \(4,1\) |
| \(\mathbf F_{49}\) | 5 | 3 | \((0,2)\) | \(24,32\) |

The trace of \(U_i\) equals the nonzero trace of \(D_i^{-1}\) in each target. A conjugate of \(U_i\) therefore cannot equal \(-D_i^{-1}\). The table is also the projective hit table for \(d=1\). Only the zero residue modulo the projective order of \(X_i\) moves the three points of the \(U_i\)-orbit into that same set. For all three simultaneously this gives \(k\equiv0\pmod{60}\).

The combined table covers every \(j\equiv1\pmod3\), \(j\equiv0\pmod3\) when \(4\mid k\), and \(j\equiv2\pmod3\) when \(5\mid k\). These conditions account for \(60+15+12=87\) classes. In particular \(g=xy\) is a mixed-word hit and \(g=x\) escapes. The three row-major images of \(w_x\), in table order, are
\[
 (6,14,16,12),\qquad (1,1,3,4),\qquad (29,16,24,35).
\]
The empty whisker is covered by the \(\mathbf F_{17}\) assignment. Thus length one is minimal. The inverse \(g=X\) also escapes, with images \((5,7,14,13)\), \((2,2,0,3)\), \((40,9,44,37)\).

## Subgroup coverage and intersection perturbations

For all monomials \(x^k y^j\) at fixed \(k\), the table covers all \(j\) precisely when \(20\mid k\). The reordered words \(y x^{20}\) and \(y x^{40}\) each escape. Their \(\mathbf F_{17}\) and \(\mathbf F_{49}\) images of the corresponding middle word are \((6,14,16,12)\) and \((25,3,27,3)\) in both cases. Their \(\mathbf F_5\) images are respectively \((2,2,0,3)\) and \((3,0,4,2)\). None is central. These escapes repeat on \(k\equiv20,40\pmod{60}\) because each \(X_i^{60}\) is central. Consequently a subgroup \(\langle x^k,y\rangle\) can be entirely covered by the three witnesses only if \(60\mid k\).

Let \(\overline\sigma\) be the product of the three \(\sigma_i\) followed by the projective quotient in each target and \(K=\ker\overline\sigma\). It is a finite-index normal subgroup of \(F(x,y)\), and \(y^3,x^{60}\in K\). Every \(g\in K y^j\) has \(\sigma_i(g)=\pm Z_i^j\). The sign cancels in conjugation, so \(g\) has the same exact images of \(w_g\) as \(g=y^j\). Thus the finite-index subgroup \(K\langle y\rangle=K\cup Ky\cup Ky^2\) is covered and contains \(\langle x^{60},y\rangle\). This establishes \(60\) as the least positive subgroup exponent with blanket coverage by these three assignments.

For any \(g\in K\langle y\rangle\), all \(d\in N_r\cap N_h\cap\bigcap_i\ker\rho_i\) preserve this obstruction in the special linear targets. More generally let \(\overline\rho_i\) be the projective quotient of the **original** evaluation \(x\mapsto\rho_i(x),y\mapsto\rho_i(y)\). For \(d\in N_r\cap N_h\cap\bigcap_i\ker\overline\rho_i\), the corresponding assignment kills \(w_gd\) projectively. Squared trace is invariant under the choice of lift from the projective group, as well as under conjugation and inversion. The last column of the table proves signed separation in all three projective groups. The power \(d=[r,h]^{36}\) is a nontrivial example in the common projective kernel. Its original images are \(I,I,-I\), so the \(\mathbf F_{49}\) certificate for \(g=y^2\) with this \(d\) uses the projective quotient.

The middle-word exclusions in this note use the stated fixed basis. E25/E26 determine the full signed stabilizer for the \(g=y^j,d=1\) family. A middle word with a new signed cyclic class requires its own stabilizer argument to address relative changes of basis. The length-one escape leaves the middle conjugacy question for that word open. [E26 stabilizer replay](../reviews/E26_FAMILY_STABILIZER_REPLAY.md)

~~~sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e43_noncyclic_whiskers.py
~~~
