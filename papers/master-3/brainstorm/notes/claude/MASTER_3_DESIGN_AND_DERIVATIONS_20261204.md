# Third master · Design and derivations for the first draft

4 December 2026 (America/New_York). Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort max as configured, in a Cowork session. Repository at `03d016df` with this session's uncommitted files.

**Status: working notes of an interrupted setup.** The session reached its limit before the folder, the register and the manuscript were written. Nothing below has been replayed, typeset or checked by machine. *Here* marks a statement derived in this session, with the argument indicated; *Source* a statement from the literature at the reading level given in Section 9; *Repo* a statement of the repository. Statements marked *from memory* were not looked up. The [continuation note](../../../continuation-notes/CONTINUATION.md) says what remains.

## 1. The frame

The author's instruction of 4 December: create `papers/master-3` with an overview, a plan and one progress file; organize the research together there instead of running the sub-investigations of the [third series](../../../../investigations-3/README.md) in parallel; write an initial draft manuscript that derives analytical results systematically, with numerics as supporting evidence.

Proposed title: *Homotopy four-spheres by cases: hosts, slopes and circle actions*. One object carries the whole development. A **case** is a triple \((V,\mathfrak s,\gamma)\): a closed oriented four-manifold \(V\) with \(\chi(V)=0\) (the *host*), a spin structure \(\mathfrak s\) on it, and a conjugacy class \(\gamma\subset\pi_1(V)\) whose normal closure is the whole group (a *weight class*). Spin surgery on a circle in the class \(\gamma\) gives a homotopy four-sphere \(\Sigma(V,\mathfrak s,\gamma)\). Every homotopy four-sphere arises, the two spin structures give a sphere and its Gluck twist, and the conjecture says every case gives \(S^4\). The manuscript proves how hosts can be changed without changing the sphere, when a circle action recognizes the sphere, and classifies one whole class of cases (spherical hosts) into those that are standard by a theorem and five explicit residual families.

## 2. Cases, formats, levels (short opening section)

Definitions as in the series README: format (finite descriptions, realization map, size with finite levels), exhaustive format, class. Proposition (*Here*, immediate): for an exhaustive format, each of (a) a finite cover by classes with recognition theorems, (b) a bound \(N\) on the size of a least counterexample together with standardness up to \(N\), (c) a size-lowering move defined off a standard base set, implies the conjecture and is implied by it; so each is a reformulation unless proved independently. Remark: any proof of (a), (b) or (c) must use simple connectivity at a nameable step; test it on homology spheres with nontrivial group.

## 3. Spin hosts

All manifolds smooth, oriented, connected. A circle \(C\subset V^4\) has two framings (\(\pi_1SO(3)=\mathbb Z/2\)); \(V(C,\varphi)\) is the surgery.

**Lemma 3.1** (*Here*). For a spin structure \(\mathfrak s\) on \(V\) there is exactly one framing \(\varphi(\mathfrak s,C)\) for which \(\mathfrak s\) restricted to the exterior extends over \(V(C,\varphi)\), and \(\varphi(\mathfrak s+\alpha,C)=\varphi(\mathfrak s,C)+\alpha[C]\) for \(\alpha\in H^1(V;\mathbb Z/2)\). *Argument.* \(S^1\times B^3\) has two spin structures; exactly one restricts on \(S^1\times S^2\) to the structure that extends over \(D^2\times S^2\) (which has only one); the nontrivial change of trivialization \((\theta,x)\mapsto(\theta,R_\theta x)\) exchanges the two, because it changes the framing of the tangent bundle along the core by the generator of \(\pi_1SO(4)\).

Define \(\Sigma(V,\mathfrak s,\gamma)=V(C,\varphi(\mathfrak s,C))\) for \(C\in\gamma\). Homotopic circles in a four-manifold are ambient isotopic (general position: a generic one-parameter family of maps of a circle into a four-manifold consists of embeddings), so this depends only on \(\gamma\) up to inversion.

**Theorem 3.2** (*Here*; the framework is Hillman's, *Source* §14.1 and §14.7). (i) \(\Sigma(V,\mathfrak s,\gamma)\) is a homotopy four-sphere if and only if \(\chi(V)=0\) and \(\gamma\) is a weight class (\(\pi_1\Sigma=\pi_1V/\langle\langle\gamma\rangle\rangle\), \(\chi(\Sigma)=\chi(V)+2\), and a simply connected closed four-manifold with \(\chi=2\) is a homotopy sphere). Then \(H_*(V)=H_*(S^1\times S^3)\), \(V\) is spin and has exactly two spin structures, distinguished on \(\gamma\). (ii) If \(K\) is a two-sphere in a homotopy four-sphere \(\Sigma\), the surgered manifold \(M(K)\) is a host, the core circle is a weight class, \(\Sigma=\Sigma(M(K),\mathfrak s,\gamma)\) for one spin structure, and the other gives the Gluck twist along \(K\). (iii) Pairs \((\Sigma,K)\) up to diffeomorphism correspond to cases up to diffeomorphism of hosts preserving \(\mathfrak s\) and \(\gamma^{\pm1}\). Part (iii) uses that every diffeomorphism of \(S^1\times S^2\) extends over \(S^1\times B^3\) (Gluck; *from memory*, and Hillman §14.1 states that \(M(K)\) is well defined). The trivial knot gives the host \(\Sigma\#(S^1\times S^3)\): the format is exhaustive, and its content is the choice of host.

Mapping tori: for \(f\in\mathrm{Diff}^+(M^3)\), degree-one classes of \(\pi_1(M)\rtimes\mathbb Z\) are represented by sections; \(t_\beta\) is a weight class iff \(\theta=c_\beta f_*\) is meridional (\(\pi_1M/\langle\langle h^{-1}\theta(h)\rangle\rangle=1\)); the belt sphere is then a fibred two-knot with fibre the punctured \(M\).

## 4. Change of host

Let \(T\subset X^4\) be a torus with trivial normal bundle, \(\mu\in H_1(\partial\nu T)\) its meridian, \(c\in H_1(T)\) primitive, and \(L_c\subset H_1(\partial\nu T)\) the preimage of \(\mathbb Zc\): a rank-two direct summand containing \(\mu\). For primitive \(\kappa\in H_1(\partial\nu T)\) let \(X_T(\kappa)\) be the torus surgery in which \(\kappa\) bounds, with core torus \(T_\kappa\); \(X_T(\mu)=X\). For a basis \(\{\kappa,\lambda\}\) of \(L_c\) parametrize the new piece as \(D^2\times S^1\times S^1\) with the three circle factors going to \(\kappa,\lambda\) and any complementary class; let \(\delta_{\kappa,\lambda}=0\times S^1\times pt\) with its product framing (independent of the complementary class), and
\[Z(\kappa,\lambda)=X_T(\kappa)\ \text{surgered along}\ \delta_{\kappa,\lambda}.\]
For a circle \(C\subset T\) of class \(c\) and a push-off \(a\in L_c\) of it, surgery on \(C\subset X\) with the framing (slice push-off \(a\)) \(\oplus\) (tangent to \(T\)) is \(Z(\mu,a)\).

**Lemma 4.1** (trace, *Here*; standard). For a framed knot \(C\) in a three-manifold \(Y\), \(Y\times[-1,1]\) surgered along \(C\times0\) with framing \(s\oplus\partial_t\) is \(\mathrm{Tr}_s(C)\cup_{Y_s(C)}\overline{\mathrm{Tr}_s(C)}\), the trace of the Dehn surgery followed by its reverse; the reverse is the trace of surgery on the dual knot with framing the old meridian.

**Theorem 4.2** (rotation, *Here*). \(Z(\kappa,\lambda)\cong Z(\lambda,\kappa)\) relative to \(X\setminus\nu T\). *Argument.* Near \(T\) the manifold is \(Y\times S^1\) with \(Y\) a solid torus; by 4.1 the surgery replaces a product arc of cobordisms by trace and reverse trace, and a cyclic composition of cobordisms does not depend on where the circle is cut. *Source:* this is the statement that a five-dimensional round two-handle is an integral logarithmic transform (Baykur–Sunukjian, Lemma 2).

**Theorem 4.3** (three fillings, *Here*). \(Z(\kappa,\lambda+2\kappa)\cong Z(\kappa,\lambda)\) (the circle is the same and its framing changes by two turns). With 4.2 and the fact that the matrices \(\equiv I\) mod 2 in \(GL_2(\mathbb Z)\) are generated by \(\begin{psmallmatrix}1&2\\0&1\end{psmallmatrix}\), \(\begin{psmallmatrix}1&0\\2&1\end{psmallmatrix}\) and sign changes (Euclidean algorithm on an odd and an even entry), \(Z(\kappa,\lambda)\) depends only on \(w=\bar\kappa+\bar\lambda\in L_c/2L_c\setminus0\). So \((X,T,c)\) determines three manifolds \(Z^w\). The two surgeries on \(C\subset X\) are \(Z^{\bar a}\) and \(Z^{\bar a+\bar\mu}\); the third, \(Z^{\bar\mu}\), is not a circle surgery on \(X\). Each \(Z^w\) is a circle surgery on \(X_T(\kappa)\) for every primitive \(\kappa\in L_c\) with \(\bar\kappa\neq w\). *Source:* in \(S^4\) this is Montesinos's theorem on twins (the plug is the neighbourhood of two spheres meeting in two points; his Theorem 5.3 and the three spheres \(S^4,R^*,S^*\)).

**Theorem 4.4** (spin form, *Here*). Let \(\sigma\) be a spin structure on \(X_0=X\setminus\nu T\). On \(T^3\) write \(\sigma=s_{\rm Lie}+\alpha\), where \(s_{\rm Lie}\) comes from the invariant framing. Then \(\sigma\) extends over \(X_T(\kappa)\) iff \(\alpha(\kappa)=1\) (the invariant framing along a linear curve does not extend over a disk). If \(\alpha|_{L_c}\neq0\), let \(w_\sigma\) be the nonzero class of \(L_c/2\) in its kernel. Then \(\sigma\) extends over \(Z^w\) iff \(w=w_\sigma\), and for every primitive \(\kappa\in L_c\) with \(\alpha(\kappa)=1\)
\[Z^{w_\sigma}=\Sigma\bigl(X_T(\kappa),\sigma_\kappa,[\delta_\kappa]\bigr).\]
So the sphere is the spin filling of the exterior of the torus, and every spin Dehn filling along \(L_c\) is a host for it.

**Corollary 4.5** (Gluck twist as torus surgery, *Here*; *Source:* Iwase, as quoted by Naylor–Schwartz, Theorem 1.9). With \(\Sigma=Z(a,\mu)\), the Gluck twist is \(Z(a+\varepsilon\mu,\mu)\), and it equals \(\Sigma\) surgered along a parallel copy \(T'\) of the core torus of \(X_T(a)\), disjoint from \(\delta\), with slope \(m'+\varepsilon\mu'\). In \(\Sigma\), \(T'\) is a parallel copy of the knot with one tube, and \(\mu'\) is the belt circle of the tube. *Check used:* in the slice \(D^2\times S^1\) minus \(\delta\) and \(c'\) (a product of a pair of pants with a circle) one has \(a=m_\delta+m'\); the surgery relation \(m'+\varepsilon\mu=0\) gives \(m_\delta=a+\varepsilon\mu\), and the push-off of \(\delta\) keeps class \(\mu\). This is Lemma A.1 of the [program review](../../../../master-2/reviews/claude/PROGRAM_REVIEW_20261203.md) derived from 4.2 and 4.3.

## 5. Circle actions

**Lemma 5.1** (*Here*; in E76 and Pao). If \(C\) is an orbit with isotropy \(\mathbb Z_m\) rotating the slice by \(2\pi k/m\), the action extends over \(V(C,\varphi)\) for both framings. *Model:* \(t\cdot(w,(\zeta,h))=(t^mw,(t^q\zeta,h))\) on \(D^2\times S^2\), \(q\equiv k\) mod \(m\); the identifications for \(q\) and \(q+m\) differ by the Gluck twist.

**Theorem 5.2** (recognition; import plus 5.1). If \(\gamma\) is the class of an orbit of a smooth effective circle action on \(V\), then \(\Sigma(V,\mathfrak s,\gamma)\cong S^4\) for both spin structures. *Import:* a closed simply connected smooth four-manifold with a smooth effective circle action is a connected sum of \(S^4\), \(\pm\mathbb{CP}^2\), \(S^2\times S^2\) (Galaz-García–Searle, Theorem 3.2, attributing Fintushel and Pao with Perelman; *Repo* reading). *Control:* on \(P\times S^1\) (\(P\) the Poincaré sphere) the circle factor is an orbit but not a weight class; surgery gives the spun Poincaré sphere, a homology sphere with a circle action. Simple connectivity enters only through the import.

For a fixed-point-free action with orbit orbifold \(O\) (singular set a link with cyclic isotropy):

**Lemma 5.3** (*Here*, general position). A generic circle in \(V\) is a section over an embedded knot \(\ell\) in the regular part of \(O\). So every class has transverse representatives, in infinitely many knot types.

**Theorem 5.4** (*Here*). Let \(C\) be a section over \(\ell\), \(T=\pi^{-1}(\ell)\). Then \(L_c\cong H_1(\partial\nu\ell)\), each \(V_T(\kappa)\) carries a fixed-point-free action, free on the new piece, over the Dehn filling \(O(\ell;\kappa)\), and \(\delta_\kappa\) is a section over the core. Hence \(\Sigma(V,\mathfrak s,\gamma)\) is the spin surgery on a section of the circle manifold over \(O(\ell;\kappa)\) for every slope \(\kappa\) with \(\alpha(\kappa)=1\): the meridian and one of the two parity classes of longitudes. This is the two-stage surgery of E76 and of Jabłonowski's preprint.

**Lemma 5.5** (dihedral terminal, *Here*; E76 for \(p=3\), stated by Jabłonowski for odd \(p\)). If \(\Pi\) has a central \(h\) with \(\Pi/\langle h\rangle\cong D_{2p}\), \(p\) odd, and \(H_1(\Pi)=\mathbb Z\), then \(\Pi'\cong C_p\), \(\Pi\cong C_p\rtimes\mathbb Z\) with inversion, and all elements of degree one are conjugate (\(y(tx)y^{-1}=txy^{-2}\) and squaring is onto). An exceptional orbit of order two over a reflection has degree one. So a filling whose orbifold group is odd dihedral with such an orbit makes the sphere standard by 5.2.

**Proposition 5.6** (second action, *Here*). If a disk \(D'\subset|O|\) meets \(\ell\) once and the singular set at most once (isotropy \(b\)), surgery on \(\pi^{-1}(\partial D')\) with slope \(m\pm c'\) returns \(V\) (Corollary 4.5), and transports to \(V\) a second circle action with orbit orbifold \(O(\partial D';\,m\pm b\lambda_{D'})\), for which \(C\) is again a section. The classes \(m\pm c'\) and the orbit class span a primitive lattice because \(\gcd(b,\beta)=1\). For \(b=2\) the admissible parity of slopes on \(\ell\) is exchanged; this is how the review's candidate reaches the other spin structure.

## 6. Spherical cases

\(S^3\) unit quaternions, \((l,r)\colon x\mapsto lxr^{-1}\), \(SO(4)=S^3\times S^3/\pm\). *Here:* \((l,r)\neq\pm(1,1)\) has a fixed point iff \(\mathrm{Re}\,l=\mathrm{Re}\,r\).

**Definition.** A spherical case is a pair \((G,g)\): \(G\subset SO(4)\) finite, \(K=[G,G]\) acting freely, \(g\) a normal generator; then \(G/K\cong\mu_n\) by \(g\mapsto e^{2\pi i/n}\) and \(W(G,g)=S^3\times_GS^1\) is the mapping torus of \(g\) on \(S^3/K\), with a circle action over \(S^3/G\). *Here:* \((g,1)\) is a weight element of \(\pi_1W=K\rtimes\mathbb Z\) iff \(\langle\langle g\rangle\rangle=G\) and \(\ker\chi=[G,G]\). *Source* (Bamler–Kleiner, *from memory*): every diffeomorphism of a spherical manifold is isotopic to an isometry, so these are all cases with a spherical fibre.

**Theorem 6.1** (*Here*, from 5.2). If \(gz\) has a fixed point for some \(z\) on a closed one-parameter subgroup of the centralizer of \(G\) (*fixed type*), both spheres are standard: the flow combining translation of the circle with the one-parameter group is a circle action with \((g,1)\) as an orbit class.

**Theorem 6.2** (classification, *Here* for the listed groups; exhaustiveness is *Source*: Hillman, Theorem 15.13, and the classical list of free linear groups, *from memory*). With \(\omega=\tfrac12(1+i+j+k)\), \(C_m\subset S^1_i\) acting on the right, \(D^*_{4n}=\langle C_{2n},j\rangle\):

| \(K\) | \(g=(l,r)\) | Type | Knots or status |
| --- | --- | --- | --- |
| trivial, \(G\) cyclic | generator | fixed (torus) | trivial knot |
| \(C_n\), \(n\) odd | inverts \(K\); \(l,r\in jS^1\) or torus | fixed | two-twist spins of two-bridge knots |
| \(Q_8\) | \((\omega,r)\) | fixed (right circle) | three-twist-spun trefoil; one weight orbit |
| \(T^*\) | \(l\in O^*\setminus T^*\) | fixed (right circle) | two weight orbits, branched twist spins of torus knots |
| \(I^*\) | \(l\) noncentral | fixed (right \(S^3\)) | four weight orbits, branched twist spins of torus knots |
| \(Q_8\times C_n\), \(n\ge3\) odd | \((\omega,j)\) | **free**: \(\mathrm{Re}\,l=\pm\tfrac12\), \(\mathrm{Re}\,r=0\) | family P; one weight orbit; \(G=T^*\times_\pm D^*_{4n}\), order \(48n\) |
| \(T^*_k\times C_n\), \((k,n)\ne(1,1)\), \((n,6)=1\) | \((l,j)\), \(l\in O^*\setminus T^*\) | fixed if \(l\) has order 4; **free** if order 8 | two-twist spins of pretzel or Montesinos knots; family T |
| \(I^*\times C_n\), \(n>1\), \((n,30)=1\) | \((l,j)\), \(l\) noncentral | fixed if order 4; **free** for \(\mathrm{Re}\,l=\pm\tfrac12,\pm\cos36^\circ,\pm\cos72^\circ\) | families I3, I5, I5′ |

Points checked by hand: normalizers (\(N(Q_8)=O^*\), right factor in \(S^1\cup jS^1\)); meridional condition (order three on \(Q_8/\pm\); inversion on \(C_n\); \(l\notin T^*\) for \(T^*_k\); \(l\) noncentral for \(I^*\)); \(K\)-conjugacy in the coset \(gK\) is by real part of \(l\), and \((l,jc)\sim(l,j)\) because squaring is onto \(C_n\); conjugation by \((1,i)\) normalizes \(G\) and exchanges \(\mathrm{Re}\,l\leftrightarrow-\mathrm{Re}\,l\); centralizers are finite when \(n>1\) or \(k\ge2\). For \(k=1\) the group \(T^*\) must act on the left only (the twisted embedding has fixed points); for \(k\ge2\), \(T^*_k=\langle Q_8\times1,(\omega,e^{2\pi i/3^k})\rangle\) acts freely. The counts of weight orbits (1, 1, 2, 4) agree with Hillman, p. 305. So the residual list of the spherical class is five families. *Source:* Hillman (2010 preprint) says it is not known whether all these knots lie in the standard sphere.

**The prism family** (*Here* unless marked). All elements of \(gK\) act freely, and no isometry of order six in the class has a fixed point (agrees with Hillman 2023, search excerpt). \(O_n=S^3/G_n\) is Seifert fibred over the disk orbifold \(3{*}2\); for \(n\) prime to 3 its singular set is one circle of order two (one conjugacy class of involutions with fixed points) and \(\pi_1|O_n|=G/\langle\langle\text{involutions}\rangle\rangle\cong\mathbb Z_3\); the singular knot is a clasp (Whitehead) pattern in one Heegaard solid torus. *Repo:* \(|O|=L(3,1)\), \(\ell\) a geodesic core, fillings \(a+s\mu\) have underlying lens space of order \(|3s-1|\).

Status of P (*Source* and *Repo*): \(n=7\), both spin structures standard, through fillings with groups \(S_3\) and \(\mathbb Z/8\) (Jabłonowski, abstract and partial reading); \(n=17\) even closing standard through \(S_3\) (E76, working proof with replays); \(n=17\) and \(n=11\) odd closings through \(D_{22}\), \(D_{18}\) after Proposition 5.6 (review, candidate, not replayed); for \(n=3,5,11,13,19,21,27\) a fibred knot in \(S^4\) for at least one closing (Hillman p. 305, citing Kanenobu and Teragaito). *Here:* a filling with group \(D_{2p}\), \(p\) odd, is the orbifold of a two-bridge knot with angle \(\pi\), its circle manifold is the host of the two-twist spin of that knot, and the core class is its orbit class. So in each recognized case the prism knot and a two-twist-spun two-bridge knot (the trefoil for \(S_3\)) form a Montesinos twin in \(S^4\); for \(\mathbb Z/8\) the partner is the trivial knot.

**Reduction and descent** (*Here*, formal). Call \((G,g,\mathfrak s)\to(G',g',\mathfrak s')\) an edge if some knot \(\ell\) and admissible slope give a spherical filling \(S^3/G'\) with core class \(g'\). Fixed-type cases are terminal and standard. If every free-type case has an edge to a case of smaller order, all spherical cases are standard, by induction on \(\lvert G\rvert\). Every recognized instance lowers the order (816 to 6, 336 to 6 and 8). Conjecture to state: every free-type case reduces. First untested cases: \(T^*_2\) (order of \(G\) 144), \(T^*\times C_5\) (240), \(I^*\times C_7\) (1680).

## 7. How the manuscript should end

A section on the endings of Section 2 in the spherical format (size \(\lvert G\rvert\), finite levels, status table), the reduction conjecture, the next classes by geometry of the host (flat, Nil, Sol with the Cappell–Shaneson hosts, which carry no circle action), and what the census format would add. State plainly that the spherical class is a small part of the problem.

## 8. Supporting numerics planned (not run)

A standard-library Python script in `numerics/claude/spherical_cases/`: build \(Q_8,T^*,O^*,I^*,C_m,D^*_{4n}\) as quaternions, generate \(G\) as pairs modulo \(\pm\), and for small parameters in each row of the table print \(\lvert G\rvert\), \(\lvert K\rvert\), freeness of \(K\), cyclic abelianization, normal closure of \(g\), and the \(K\)-classes of the generator coset with their real parts. The review's [numerics](../../../../master-2/numerics/claude/program_review_20261203/README.md) already hold the group computations for the candidate.

## 9. Sources consulted in this session, and their levels

No bibliography record or receipt was written for these; that is a remaining task under the reference workflow. Search the catalog first: most keys exist.

| Source | Level in this session | Used for |
| --- | --- | --- |
| `Hillman2002FourManifolds`, Part III PDF at msp.org | Through a reader: §14.1, §14.7 with Theorem 14.1, §15.4 (Lemmas 15.10–15.12, Theorem 15.13, pp. 304–306), Theorem 17.13, Chapter 18 summary | Framework, list of groups, weight-orbit counts, realizations, the list 3, 5, 11, 13, 19, 21, 27 |
| Hillman, *2-knots with solvable group*, arXiv:1003.5408 (new) | Reader, first part only | "Not known whether all are smooth knots in the standard \(S^4\)"; reflexivity settled for 10 of 17 families |
| Hillman, *The groups of branched twist-spun knots*, arXiv:2305.00443 (new) | Search excerpt | No order-six self-map of \(S^3/(Q_8\times C_d)\) has a fixed point |
| `Montesinos1983TwinsI`, full text at docta.ucm.es | Reader over an OCR; matrix conditions to be checked against the original | Twins, Rokhlin form, even matrices of index 3, Theorem 5.3, the three spheres |
| Baykur–Sunukjian, *Round handles, logarithmic transforms and smooth 4-manifolds*, arXiv:1009.0514, J. Topol. 6 (2013) 49–63 (new) | Reader, first part: Lemma 2 | Round two-handle equals integral logarithmic transform |
| `Jablonowski2026Prism`, arXiv:2609.29839v2 | Abstract on the arXiv listing, re-read 4 December | Both closings standard at order seven; inequivalent knots |
| Gluck 1962; Plotnick 1984 (Contemp. Math. 35, 437–459); Fintushel 1978; Litherland 1979, 1985; Montesinos II; Yoshikawa 1980 (all new to this session) | Bibliographic data from Hillman's reference list through a reader; statements from memory or as Hillman reports them | Gluck twist; Gluck reconstruction of a branched twist spin is a branched twist spin |
| `GalazGarciaSearle2014`, `Fintushel1976Circle`, `Pao1978Nonlinear`, `PlotnickSuciu1987`, `Teragaito1989Twisting`, `Fukuda2018Gluck`, `Iwase1988DehnSurgery`, `NaylorSchwartz2022GluckRollSpun` | Not reopened; levels as in the existing receipts | Imports as already recorded |

## 10. Points a replay should attack first

1. Theorem 4.4: the claim that the invariant framing of \(T^3\) never extends over a linear filling, and the identification of the spin framing of \(\delta\) with the push-off \(\lambda\).
2. Theorem 4.3: the generation of the level-two subgroup and the claim that the circle \(\delta_{\kappa,\lambda}\) does not change with \(\lambda\).
3. Theorem 6.1: periodicity of the combined flow, and Theorem 6.2: completeness of the normalizer analysis for \(T^*_k\), \(k\ge2\), and the three free \(I^*\) families up to the action of the normalizer.
4. The identification of an odd dihedral filling with a two-bridge orbifold, and of its core class with the orbit class (uses that all reflections are conjugate and each fixes a circle).
5. Novelty: 4.2–4.5 restate known results (Baykur–Sunukjian, Montesinos, Iwase); 5.4–5.5 follow E76 and Jabłonowski; the table of 6.2 refines Hillman's Theorem 15.13 and Plotnick–Suciu, which was not read. Claim only the organization and the fixed and free division until the sources are read in full.
