# CET-E08c r1 · Relative twistor coefficients and the trefoil control

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded E reader configured `gpt-6.2-sol` / `ultra`. Independent serving telemetry is unavailable. Project baseline `909f3d2226d1af1aeb615a6ca3e47133a654603e`. The working-tree issue has Git blob `32a982c5a5e5c885ad89c83caf73471fcf8eda5b`. The project passages and the published Frobenius and trefoil passages linked below were checked on this date. [Frozen issue](31_RELATIVE_OPERATOR_TESTS_FREEZE.md) · [Sole register](../REGISTER.md)

**Result.** The trace space has complex dimension four. The Gram operator has rank zero for a spherical conformal class and rank four otherwise. The coefficient specialization is a link invariant at each filling metric. The trefoil gives total dimension \(32\) or \(24\), according to the two ranks. Maximizing recovers the existing exact-twistor recognition condition. The unknot has dimension \(16\) in both cases.

## The round cap and the filling operator

Fix a parametrized coordinate ball \(B\) in a closed connected oriented smooth homotopy four-sphere \(M\), and a spin identification with a ball and collar in the round \(S^4\). Let \(X=M\setminus\operatorname{int}B\). Work with smooth Riemannian filling metrics \(g\) on \(X\) agreeing with that round germ, and use the same ambient orientation and untwisted complex positive spinors on both sides. Write \(P\) for the positive twistor operator, \(E\) for its Clifford-traceless target bundle, and \(\widehat g\) for the smooth glued metric. The round cap replaces the flat cap of CET note 04. The Dirichlet identity and parametrized-ball argument from that note apply here. [CET note 04](../../notes/04_FIXED_COORDINATE_PUNCTURE.md)

A positive twistor \(\psi\) is determined on a connected domain by the point value of \((\psi,D^+\psi)\) via the twistor prolongation connection on \(S^+\oplus S^-\). Thus the space of cap solutions has dimension at most four. The unit round sphere has four independent full Killing spinors with Killing constant \(+1/2\). Their positive parts are twistors, and that projection is injective on the Killing space. If the positive part vanishes, its covariant derivative equation gives \(c(Y)\psi^-=0\) for each tangent \(Y\), forcing the negative part to vanish. The four global positive twistors restrict independently to the cap by prolongation. They therefore exhaust the smooth cap solution space. The boundary trace of a smooth cap twistor is also injective. A vanishing trace gives \(\nabla_Y\psi=0\) for every tangential \(Y\) at the boundary. Then \(\nabla_Y\psi=-c(Y)D^+\psi/4\) gives \(D^+\psi=0\) there by Clifford invertibility for any nonzero \(Y\). Parallel uniqueness applies to the pair from that boundary point. Hence the frozen trace space \(V\) has dimension four over \(\mathbb C\). [RTD prolongation](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L65) · [Bär, §2, Lemma 1, J. Math. Soc. Japan 48 (1996), 69–83](https://www.math.uni-potsdam.de/fileadmin/user_upload/Prof-Geometrie/Dokumente/Publikationen/sphere.pdf#page=2)

On zero-trace spinors the Dirichlet identity
\[
 \|Pz\|_2^2=\tfrac34\|\nabla z\|_2^2-\tfrac1{16}\int_X R_g|z|^2\,dV_g
\]
holds by density from compactly supported smooth spinors. The symbol of \(P^*P\) is \(\tfrac34|\xi|^2 I\). The identity gives an \(H^1_0\) estimate with the extra term \(\|z\|_2\). If \(Pz=0\) and \(z\in H^1_0(X,S^+)\), extend by zero over the cap. Zero trace gives an \(H^1\) extension with weak twistor equation on the closed manifold. Elliptic regularity for \(P_{\widehat g}^*P_{\widehat g}\) makes it smooth, and prolongation from the open cap gives \(z=0\). Rellich compactness now removes the extra \(L^2\) term. Otherwise a unit \(H^1_0\) sequence with defects tending to zero has a subsequence converging strongly in \(L^2\) to a weak kernel element \(0\), contradicting the Dirichlet estimate. The resulting bound \(\|z\|_{H^1}\le C_g\|Pz\|_2\) gives closed range in \(L^2(X,E)\). [CET note 04, Dirichlet identity and round calibration](../../notes/04_FIXED_COORDINATE_PUNCTURE.md)

Equip \(V\) with the round boundary \(L^2\) Hermitian inner product and use the Hilbert quotient by \(P(H^1_0)\). For \(s\in V\), any \(H^1\) lift \(\widetilde s\) on \(X\) defines \(J(s)=[P\widetilde s]\). The difference of two lifts is in \(H^1_0\), and a lift exists by smooth collar extension and cutoff. If \(J(s)=0\), subtract a zero-trace spinor with defect \(P\widetilde s\) to obtain a twistor on \(X\) with trace \(s\). Gluing it to the unique round cap twistor with that trace gives a weak \(H^1\) twistor, since matching traces give a global \(H^1\) section and the first-order operator has no interface jump. Closed elliptic regularity makes it smooth. Conversely, a global twistor restricts to a cap solution and gives a trace in \(\ker J\). The global-to-trace map is injective by cap trace uniqueness and global prolongation.

One nonzero trace in \(\ker J\) thus yields a nonzero smooth global positive twistor. RTD's recognition argument gives \(W^+=0\), then \(W^-=0\) by the homotopy sphere's zero signature, and conformal development identifies \([\widehat g]\) with the round conformal sphere. Twistor conformal covariance then supplies four independent global positive twistors for this very metric. Their traces are independent in \(V\), so \(\ker J=V\). If there is no nonzero global twistor, \(\ker J=0\). For \(G=J^*J\) this proves the rank dichotomy \(\operatorname{rank}G\in\{0,4\}\) with \(G=0\) exactly at the compatible spherical conformal classes. In particular the round filling control has \(G=0\). [RTD §2 and Theorem 2.1](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L91) · [RTD conformal covariance](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L45)

## Frobenius specialization and dimension

Over \(R=\mathbb C[t]\), use Khovanov's free Frobenius complex for \(R[X]/(X^2-t)\). Formula (3) gives \(\Delta(X)=X\otimes X+t\,1\otimes1\) and the usual \(\Delta(1)=1\otimes X+X\otimes1\). The multiplication differs from the ordinary one only through \(X^2=t\). Each saddle acts on one set of factors, and the signed edge sum in the ordinary tensor bases is \(d_t=d_0+t\Phi\). In particular \(d_0\Phi+\Phi d_0=0\). Let \(R\) act on \(V\oplus V\) by \(t=N\), where \(N(v,w)=(0,Gv)\). Tensor the free complex over \(R\) with this module. The \(R\)-linear diagram-change chain homotopy equivalences and their homotopies tensor to the specialized complex. This uses the homotopy equations and allows the module to be nonflat. [Khovanov, Fund. Math. 190 (2006), 179–190, formula (3) and p. 188](https://www.impan.pl/shop/en/publication/transaction/download/product/89291)

Using the second coefficient copy as subcomplex and the first as quotient gives
\[
 0\longrightarrow C_0\otimes_{\mathbb C}V
 \longrightarrow C_N
 \longrightarrow C_0\otimes_{\mathbb C}V
 \longrightarrow0.
\]
The connecting arrow is \([\Phi]\otimes G\) since the differential on the two coefficient copies has off-diagonal block \(\Phi\otimes G\). Summing the long exact sequence ranks in all degrees gives
\[
 \dim_{\mathbb C}H(C_N)
 =2\dim_{\mathbb C}V\,\dim_{\mathbb C}Kh
 -2\operatorname{rank}_{\mathbb C}(G)\operatorname{rank}_{\mathbb C}[\Phi].
\]
The last rank is summed over the ordinary cohomological degrees. The module is determined up to isomorphism by the rank of its square-zero \(t\) action. In the two cases it is respectively eight copies of \(R/(t)\) or four copies of \(R/(t^2)\).

## Calibration and scope

For the ordinary unreduced right-handed trefoil, the checked rational calculation gives one-dimensional groups in \((i,q)=(0,1),(0,3),(2,5),(3,9)\) and no others. Extension to \(\mathbb C\) preserves these ranks. The \(t=1\) specialization is Lee's theory and has dimension two. In the quantum filtration of the Lee complex, \(\Phi\) raises \(q\) by four in this grading convention, and the first possible differential on ordinary cohomology is \([\Phi]\). Later differentials raise \(q\) by \(4r\) for \(r\ge2\) and all raise \(i\) by one. There is no such higher-page pair in the listed support. The sole possible first-page pair is \((2,5)\to(3,9)\), so the rank drop to dimension two forces \(\operatorname{rank}[\Phi]=1\). For the crossingless unknot the ordinary cohomology is two-dimensional and \(\Phi=0\). [Bar-Natan, Algebr. Geom. Topol. 2 (2002), §4.1, right-handed trefoil computation](https://www.math.toronto.edu/~drorbn/papers/Categorification/Categorification.pdf#page=16) · [Khovanov, formula (3) and separable case, p. 185](https://www.impan.pl/shop/en/publication/transaction/download/product/89291#page=7)

| Link | \(\dim Kh\) | \(\operatorname{rank}[\Phi]\) | \(\dim H(C_N)\), \(G=0\) | \(\dim H(C_N)\), \(\operatorname{rank}G=4\) |
| --- | ---: | ---: | ---: | ---: |
| Right-handed trefoil | 4 | 1 | 32 | 24 |
| Unknot | 2 | 0 | 16 | 16 |

For a standard smooth carrier, the prescribed parametrized ball and a slightly larger collar can be carried to their round model by an ambient isotopy after a diffeomorphism to \(S^4\). The shrink-and-linearize argument of CET note 04 applies to coordinate balls. Pulling the round metric back gives a compatible round filling and realizes the maximum \(32\) for the trefoil. For any nonstandard smooth homotopy sphere, every compatible filling has rank four by RTD, so its maximum would be \(24\). The space of compatible fillings is nonempty by smooth positive extension from the collar. The maximum depends only on the smooth type for this fixed link, and the distinction is equivalent to the existing exact positive twistor criterion. This finite test supplies a well-defined specialization and a calibrated reformulation. Its shared algebraic input is the ordinary rank-two Frobenius algebra. The packet generated no numerical run, external message, child activation or candidate classification. [CET note 04, parametrized-ball argument](../../notes/04_FIXED_COORDINATE_PUNCTURE.md)
