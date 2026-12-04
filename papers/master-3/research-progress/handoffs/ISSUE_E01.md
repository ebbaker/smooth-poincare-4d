# SP4-M3-E01 r1 · blind replay

4 December 2026, for Edward B. Baker III. Issued by Codex, gpt-6.2-astra/ultra; requested gpt-6.2-sol/ultra helper. Baseline 2eb438a31d7d. The lead extracted only the statements below from TeX 9903021e26674114. Do not consult the manuscript, parent register or whole design note. Closed, oriented smooth manifolds and orientation-preserving equivalences, curves unoriented up to inversion. L is spanned by meridian μ and marked longitude a in the boundary of D²×S¹×S¹. A basis κ,λ gives the linear gluing with first two columns κ,λ and third coordinate unchanged. Z is product-framed surgery on the new core at last coordinate 1. α is measured from the invariant frame with outward normal. In §5 the circle is effective. Interpret the setup definitions literally. Section 10's challenges follow the extract.

Reconstruct a proof or identify the first failed step for every numbered assertion below. Accept primary-dependent claims only conditionally unless directly read. First calibrate rotation and spin on product fillings and b=1 on the regular disk using the E76 framing rule. Then use the annulus exchange, compressed-cut and PHI obstruction of papers/master-2/reviews/M2CUT_LOCAL_TRANSFER_20261203.md on the marked prism torus. Explain the different boundaries. Check the two recognition controls. No prism replay. Stop at this list. Escalate an inconsistent marking to the lead. Write only RETURN_E01.md beside this file, including actual configuration, input versions, controls and limitations. Lead routes to M2CUT, PHI and E76 owners. Issued under B01.

\begin{lemma}\label{lem:spin-framing}
Let \(\fs\) be a spin structure on \(V\) and \(C\subset V\) a circle.
There is exactly one framing \(\varphi(\fs,C)\) for which the
restriction of \(\fs\) to \(V\setminus\operatorname{int}N\) extends
over \(V(C,\varphi)\). For \(\alpha\in H^1(V;\Z/2)\),
\(\varphi(\fs+\alpha,C)\) equals \(\varphi(\fs,C)\) if
\(\alpha[C]=0\) and is the other framing if \(\alpha[C]=1\).
\end{lemma}

\begin{lemma}\label{lem:isotopy}
Homotopic embedded circles in a four-manifold are ambient isotopic.
\end{lemma}

\begin{definition}
A \emph{host} is a closed four-manifold \(V\) with \(\chi(V)=0\) whose
fundamental group is the normal closure of a single element. A
\emph{weight class} is the conjugacy class \(\gamma\) of such an
element; we do not distinguish \(\gamma\) from \(\gamma^{-1}\). A
\emph{case} is a triple \((V,\fs,\gamma)\) with \(\fs\) a spin
structure on \(V\). Its \emph{sphere} is
\[
 \Sigma(V,\fs,\gamma)=V\bigl(C,\varphi(\fs,C)\bigr),\qquad C\in\gamma .
\]
\end{definition}

\begin{theorem}\label{thm:correspondence}
\begin{enumerate}
\item[\textup{(i)}] Let \(V\) be a closed four-manifold with a spin
structure \(\fs\) and \(\gamma\) a conjugacy class in \(\pi_1(V)\).
The spin surgery on a circle in \(\gamma\) is a homotopy four-sphere
if and only if \(\chi(V)=0\) and \(\gamma\) is a weight class. In that
case \(H_*(V;\Z)\cong H_*(S^1\times S^3;\Z)\), \(V\) has exactly two
spin structures, and they differ on \(\gamma\).
\item[\textup{(ii)}] Let \(K\) be an embedded two-sphere in a homotopy
four-sphere \(\Sigma\), with exterior \(X\). Then
\(M(K)=X\cup(B^3\times S^1)\) is a host, the core circle represents a
weight class \(\gamma_K\), and \(\Sigma=\Sigma(M(K),\fs_K,\gamma_K)\)
for one spin structure \(\fs_K\), with belt sphere \(K\). The other
spin structure gives the Gluck twist of \(\Sigma\) along \(K\).
\item[\textup{(iii)}] These constructions are inverse to each other
and induce a bijection between pairs \((\Sigma,K)\) up to
diffeomorphism and cases up to diffeomorphisms of hosts that carry
spin structure to spin structure and weight class to weight class.
\end{enumerate}
In particular every smooth homotopy four-sphere is the sphere of a
case, and the smooth Poincar\'e conjecture is the statement that the
sphere of every case is \(S^4\).
\end{theorem}

\begin{proposition}\label{prop:mapping-tori}
Let \(M\) be a closed three-manifold, \(f\) a diffeomorphism of \(M\)
and \(V_f\) its mapping torus, with \(\pi_1(V_f)=\pi_1(M)\rtimes\Z\).
\begin{enumerate}
\item[\textup{(i)}] Every class of \(\pi_1(V_f)\) of degree one over
the base circle is represented by a section.
\item[\textup{(ii)}] The class \(t\) of a section is a weight class if
and only if the automorphism \(\theta\) of \(\pi_1(M)\) induced by
conjugation by \(t\) is \emph{meridional}: the normal closure of the
elements \(h^{-1}\theta(h)\) is \(\pi_1(M)\).
\item[\textup{(iii)}] In that case the belt sphere of either surgery is
a fibred two-knot with fibre \(M\) minus an open ball, and every
fibred two-knot in a homotopy four-sphere arises in this way.
\end{enumerate}
\end{proposition}

\begin{lemma}\label{lem:trace}
The manifold obtained from \(Y\times[-1,1]\) by surgery on
\(c\times0\) with framing \(s\oplus\partial_t\) is
\[
 \mathrm{Tr}_s(c)\ \cup_{Y_s(c)}\ \overline{\mathrm{Tr}_s(c)},
\]
the trace followed by its reverse. The reverse trace is the trace of
the surgery on the dual knot \(c^*\subset Y_s(c)\), the core of the new
solid torus, with the framing whose push-off is a meridian of \(c\).
\end{lemma}

\begin{theorem}[Rotation]\label{thm:rotation}
For every basis \((\kappa,\lambda)\) of \(L\) there is a diffeomorphism
\[
 Z(\kappa,\lambda)\ \cong\ Z(\lambda,\kappa)
\]
that is the identity on \(X_0\).
\end{theorem}

\begin{theorem}[Three fillings]\label{thm:three}
\begin{enumerate}
\item[\textup{(i)}] \(Z(\kappa,\lambda+m\kappa)\) is the surgery on
\(\delta\subset X_{\kappa,\lambda}\) with the product framing turned
\(m\) times. In particular
\(Z(\kappa,\lambda+2\kappa)\cong Z(\kappa,\lambda)\) relative to
\(X_0\).
\item[\textup{(ii)}] \(Z(\kappa,\lambda)\) depends, up to
diffeomorphism relative to \(X_0\), only on the class
\(w=\bar\kappa+\bar\lambda\in L/2L\setminus\{0\}\). We write \(Z^w\).
\item[\textup{(iii)}] The two surgeries on the marked curve
\(C\subset X\) are \(Z^{\bar a+\bar\mu}\) and \(Z^{\bar a}\). For
every primitive \(\kappa\in L\) with \(\bar\kappa\ne w\), \(Z^w\) is a
surgery on the core circle \(\delta\) of the torus surgery
\(X_T(\kappa)\).
\end{enumerate}
\end{theorem}

\begin{theorem}[Spin filling]\label{thm:spin-filling}
Let \(\sigma\) be a spin structure on \(X_0\), equal to
\(s_{\rm Lie}+\alpha\) near the boundary.
\begin{enumerate}
\item[\textup{(i)}] For primitive \(\kappa\in L\), \(\sigma\) extends
over the torus surgery \(X_T(\kappa)\) if and only if
\(\alpha(\kappa)=1\). The extension \(\sigma_\kappa\) is unique.
\item[\textup{(ii)}] Suppose \(\alpha(\kappa)=1\) and
\((\kappa,\lambda)\) is a basis. The surgery \(Z(\kappa,\lambda)\) is
the spin surgery on \(\delta\) with respect to \(\sigma_\kappa\) if
and only if \(\alpha(\lambda)=1\).
\item[\textup{(iii)}] Suppose \(\alpha\) is not zero on \(L\), and let
\(w_\sigma\) be the nonzero class of \(L/2L\) on which \(\alpha\)
vanishes. Then \(\sigma\) extends over \(Z^w\) if and only if
\(w=w_\sigma\), and for every primitive \(\kappa\in L\) with
\(\alpha(\kappa)=1\) the filling \(Z^{w_\sigma}\) is the spin surgery,
with respect to \(\sigma_\kappa\), on the core circle \(\delta\) of
\(X_T(\kappa)\). If \(\alpha\) vanishes on \(L\),
then \(\sigma\) extends over none of the three fillings.
\end{enumerate}
\end{theorem}

\begin{corollary}[The Gluck twist as a torus surgery]\label{cor:gluck}
Let \(C\subset X\) be a circle and \(H\subset X\) an embedded solid
torus meeting \(C\) transversally in one interior point. Let
\(T'=\partial H\), let \(m'\) be the meridian of \(T'\) in \(X\), and
let \(c'\) be the boundary of a meridian disk of \(H\), pushed into
\(\partial\nu T'\) along \(H\). Then for either sign there is a
diffeomorphism
\[
 \Phi\colon X_{T'}(m'\pm c')\to X,
\]
the identity outside a neighbourhood of \(H\), with \(\Phi(C)=C\),
that carries each framing of \(C\) to the other. Consequently
\[
 X(C,\varphi+1)\ \cong\ X(C,\varphi)_{T'}(m'\pm c').
\]
In a homotopy sphere \(\Sigma\) with a two-sphere \(K\): the Gluck
twist along \(K\) is the torus surgery with slope \(m'\pm c'\) on a
torus \(T'\subset\Sigma\setminus K\) obtained from a parallel copy of
\(K\) by adding a tube, \(c'\) being the belt circle of the tube.
\end{corollary}

\begin{lemma}\label{lem:equivariant}
Let \(C\) be an orbit with finite isotropy. For both framings
\(\varphi\) of \(C\), the action on \(V\setminus\operatorname{int}N\)
extends to a smooth effective circle action on \(V(C,\varphi)\).
\end{lemma}

\begin{theorem}[Recognition; uses an import]\label{thm:recognition}
Let \((V,\fs,\gamma)\) be a case. If \(\gamma\) is the class of an
orbit, as an embedded circle, of a smooth effective circle action on
\(V\), then
\(\Sigma(V,\fs,\gamma)\) is diffeomorphic to \(S^4\), for both spin
structures \(\fs\).
\end{theorem}

\begin{lemma}\label{lem:generic}
A generic embedded circle in \(V\) is a section over an embedded knot
\(\ell\subset O^\circ\): it meets each orbit at most once and
transversally to the orbits.
\end{lemma}

\begin{theorem}[Hosts over the Dehn fillings]\label{thm:fillings}
Let \((V,\fs,\gamma)\) be a case, let \(V\) carry a smooth effective
circle action without fixed points, and let \(C\in\gamma\) be a
section over a knot \(\ell\subset O^\circ\).
\begin{enumerate}
\item[\textup{(i)}] For every slope \(\kappa\) on \(\ell\), the torus
surgery \(V_T(\kappa)\) carries a smooth effective circle action
without fixed points that extends the action on the exterior and is
free near the core torus. Its orbit orbifold is the Dehn filling
\(O(\ell;\kappa)\), and the core circle \(\delta\) is a section over
the core of the filling.
\item[\textup{(ii)}] The spin structure \(\fs\) is one on \(\mu\) and
on exactly one of \(a\), \(a+\mu\) in the sense of
Theorem~\ref{thm:spin-filling}. For every slope \(\kappa\) with
\(\alpha(\kappa)=1\),
\[
 \Sigma(V,\fs,\gamma)\ \cong\ \Sigma\bigl(V_T(\kappa),\fs_\kappa,[\delta]\bigr).
\]
\item[\textup{(iii)}] If for one such \(\kappa\) the class of
\(\delta\) is the class of an orbit of a smooth effective circle
action on \(V_T(\kappa)\), then \(\Sigma(V,\fs,\gamma)\cong S^4\).
\end{enumerate}
\end{theorem}

\begin{lemma}[Dihedral and cyclic terminals]\label{lem:dihedral}
Let \(\Pi\) be a group with \(H_1(\Pi)\cong\Z\) and a central element
\(h\).
\begin{enumerate}
\item[\textup{(i)}] If \(\Pi/\langle h\rangle\) is dihedral of order
\(2p\) with \(p\) odd, then the commutator subgroup of \(\Pi\) is
cyclic of order \(p\), \(\Pi\cong C_p\rtimes\Z\) with a generator
acting by inversion, and all elements of degree one are conjugate.
\item[\textup{(ii)}] If \(\Pi/\langle h\rangle\) is cyclic, then
\(\Pi\cong\Z\).
\end{enumerate}
Consequently, if \(W\) is a host with a fixed-point-free circle action
whose orbit orbifold has group \(D_{2p}\), \(p\) odd, and which has an
exceptional orbit of order two, or whose orbit orbifold has group
\(\Z_m\) and which has an exceptional orbit of order \(m\), then every
case with host \(W\) is standard.
\end{lemma}

\begin{proposition}[A second action]\label{prop:second-action}
In the situation of Theorem~\ref{thm:fillings}, let \(D'\subset\lvert
O\rvert\) be an embedded disk whose boundary \(\beta'\) lies in
\(O^\circ\) away from \(\ell\), which meets \(\ell\) transversally in
one point and meets the singular set in at most one point,
transversally, with local group of order \(b\) (put \(b=1\) if there
is none). Then \(H=\pi^{-1}(D')\) is a solid torus meeting \(C\) once,
and for either sign the manifold \(V'=V_{T'}(m'\pm c')\) of
Corollary~\ref{cor:gluck}
\begin{enumerate}
\item[\textup{(i)}] carries a fixed-point-free circle action, equal to
the given one outside \(\nu T'\) and free on the new piece, with orbit
orbifold \(O'=O(\beta';\,m_{\beta'}\pm b\,\lambda_{D'})\), where
\(\lambda_{D'}\) is the longitude induced by \(D'\); the \(b\)-fold
twist along \(D'\) is a diffeomorphism of orbifolds \(O'\to O\), and it
carries \(\ell\) to the knot \(\ell_b\) obtained from \(\ell\) by \(b\)
full twists about the singular arc through \(D'\) (for \(b=1\), to
\(\ell\) with its longitude changed by one);
\item[\textup{(ii)}] is diffeomorphic to \(V\) by the diffeomorphism
\(\Phi\) of Corollary~\ref{cor:gluck}, which is supported near \(H\),
fixes \(C\) and turns its framing once.
\end{enumerate}
Hence \(V\) carries a second circle action, with orbit orbifold
\(O'\), for which \(C\) is again a section over \(\ell\). For the spin
structure \(\Phi^*\fs\) of \(V'\), which gives the same sphere as
\(\fs\), the functional of Theorem~\ref{thm:spin-filling} in the
unchanged chart around \(T\) is \(\alpha+a^*\), where \(a^*(a)=1\) and
\(a^*(\mu)=0\). So a slope \(p\,a+q\,\mu\) with \(p\) odd is admissible
for a given sphere over \(O'\) exactly when it is not admissible over
\(O\), and a slope with \(p\) even is admissible over both or over
neither.
\end{proposition}



1. Theorem 4.4: the claim that the invariant framing of \(T^3\) never extends over a linear filling, and the identification of the spin framing of \(\delta\) with the push-off \(\lambda\).
2. Theorem 4.3: the generation of the level-two subgroup and the claim that the circle \(\delta_{\kappa,\lambda}\) does not change with \(\lambda\).
3. Theorem 6.1: periodicity of the combined flow, and Theorem 6.2: completeness of the normalizer analysis for \(T^*_k\), \(k\ge2\), and the three free \(I^*\) families up to the action of the normalizer.
4. The identification of an odd dihedral filling with a two-bridge orbifold, and of its core class with the orbit class (uses that all reflections are conjugate and each fixes a circle).
5. Novelty: 4.2–4.5 restate known results (Baykur–Sunukjian, Montesinos, Iwase); 5.4–5.5 follow E76 and Jabłonowski; the table of 6.2 refines Hillman's Theorem 15.13 and Plotnick–Suciu, which was not read. Claim only the organization and the fixed and free division until the sources are read in full.
