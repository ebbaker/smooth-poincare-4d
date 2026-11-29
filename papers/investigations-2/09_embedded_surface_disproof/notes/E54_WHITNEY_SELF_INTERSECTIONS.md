# ESD-E54 · Wall self-intersections on the fixed Whitney collar

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving variant and effort unavailable. Bounded E54 execution on checkout `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`. The inspected E36 and E39 copies have respective SHA-256 digests `05a09966ec2da580a63bb4d436561397b7e2cb59b7038a7ff02775f3bbb70d0c` and `04838d59fc1909a82d5a0e8cbd39616ded4761c604375c1ea075852bb576a87a`. The evidence concerns the original smooth oriented standard-ball movie. [Frozen request](../research-progress/handoffs/REQUEST_REMOTE_STEM_20261129.md) · [E36 geometry](E36_WHITNEY_ARCS.md) · [E39 replay](../reviews/E39_WHITNEY_REPLAY.md)

**Result.** The fixed meridian-adjusted collar admits a framed immersed Whitney disk with every signed Wall coefficient zero, including the coefficient at the identity. Achieving this can require changing the relative homotopy class in the original disk exterior. The same collar also admits framed immersed fillings with a nonzero Wall sum. The individual coefficients of the E36/E39 filling have not been measured. Constructing an embedded framed Whitney disk remains open.

## The relative pairing

Keep the capped disk \(D_0\) from the simultaneous switches at rows 1 and 7, the sheet arcs \(v_4\to v_{10}\) and \(v_{29}\to v_1\), and the fixed collar with two negative meridional windings. Cut the collar at the boundary of the exterior \(X=B^4\setminus\nu D_0\), smoothing the plumbing corners. Call the resulting null-homotopic curve \(\gamma_*\subset\partial X\). Write \(D\subset X\) for the truncated Whitney disk. Keep the germ along \(\gamma_*\) and the normal section transported from the Whitney collar fixed. After collars are reattached, all operations below take place in the interior of \(X\).

Use \(R=\mathbb Z[t,t^{-1}]\), with \(t\) the positive meridian, \(\bar t=t^{-1}\), and \(z=(1-t)(1-t^{-1})\). Fix a common lift at the collar. For each double point of \(D\), its two preimages determine a sheet-changing loop of exponent \(k\), defined up to sign. Let \(c_n(D)\) be the signed count with \(|k|=n\) for \(n\ge 0\). Let \(e(D)\) be the relative normal Euler number with the Whitney section. The relative pairing with a pushoff using that section is

\[
P(D)=e(D)+2c_0(D)+\sum_{n\ge1}c_n(D)(t^n+t^{-n}).
\]

Each double point contributes two intersections with the pushoff, of the same sign and with inverse deck labels. Zeros of an extension of the fixed section contribute the Euler term to the coefficient of \(t^0\). A regular homotopy relative to the collar preserves each \(c_n\) and \(e\). A cusp in an interior ball changes \(c_0\) by one with sign and \(e\) by twice the opposite sign, leaving \(P\) unchanged. For a framed filling, \(P=0\) is equivalent to vanishing of all \(c_n\). [Schneiderman, §§2.1.2–2.1.3](https://arxiv.org/pdf/math/0202024#page=9) · [Cha–Orr–Powell, Definition 4.4 and §4.8](https://www.maths.gla.ac.uk/~mpowell/whitney-abelian-published.pdf#page=15)

## The exterior form and how the relative class acts

The exterior has cyclic fundamental group and \(H_2(X;R)\cong\pi_2(X)\cong R^2\). For each double point choose the auxiliary accessory disk whose interior filling lies on the cap side, as in the proof of Cha–Orr–Powell, Lemma 6.2. The crossing changes are simultaneous and the cap is standard, so each corresponding sphere uses its crossing 2-handle core once and the two spheres form a basis over \(R\). Order the based spheres \(E_+,E_-\) by positive and negative double-point sign. In this order the equivariant form is \(Q=zA\) with

\[
A=\begin{pmatrix}a&b\\\bar b&d\end{pmatrix},\qquad
A\equiv\begin{pmatrix}1&0\\0&-1\end{pmatrix}\pmod{z},\qquad
\det A=-1.
\]

The congruence is the signed accessory block of Theorem 3.2. The full signed Alexander polynomial is one. Theorem 1.4 therefore gives \(\det A=\pm t^j\). The determinant is fixed by the involution, forcing \(j=0\), and the augmentation fixes the negative sign. Thus \(Q\) has zero radical over \(R\). [Signed Alexander calculation](../reviews/E06_MOVIE_CHALLENGE.md#exact-parity-obstruction-at-the-fixed-forward-knot) · [Cha–Orr–Powell, Theorems 1.3–1.4, 3.2 and Lemma 6.2](https://www.maths.gla.ac.uk/~mpowell/whitney-abelian-published.pdf)

Let \(S(D)\) be the sphere assembled from the paired Clifford tori using \(D\) by the surgery in Cha–Orr–Powell, §4.2. Write \(v\in R^2\) for its coordinates in the two-accessory basis. Use the Hermitian convention conjugate-linear in the first variable, and write \(*\) for conjugate transpose. The diagonal push-off calculation of §4.8 gives

\[
v^*Qv=z^2P(D),\qquad v^*Av=zP(D).
\tag{1}
\]

For any closed based sphere \(F\), Lemma 4.6 with the marked local surgery collars gives \(\lambda(F,S(D))=z\lambda(F,D)\). The sphere can be placed away from the patches at the boundary so that its intersections with the four copies of \(D\) carry the four weights \(1,-t^{-1},1,-t\). If \(D'\) is formed by tubing \(D\) into a sphere representing \(\alpha\in\pi_2(X)\), then \(\lambda(F,D')-\lambda(F,D)=\lambda(F,\alpha)\). The zero radical of \(Q\) implies

\[
[S(D')]=[S(D)]+z\alpha.
\tag{2}
\]

The tube can be placed in the interior of \(X\) disjoint from the collar. Conversely, two fillings with exactly this collar determine a based difference sphere by gluing one truncated disk to the reverse of the other. Their pairings with any \(F\) differ by the pairing with that sphere. Equations (1) and (2) give an exact Wall criterion over the possible relative classes. The residue \(v\bmod zR^2\) is fixed, and a class has zero framed Wall counts if its vector is isotropic for \(A\). An isotropic class has \(P=0\), so its Euler number is even and interior cusps can frame it without changing \(P\). [Cha–Orr–Powell, §4.2, Lemma 4.6 and §4.8](https://www.maths.gla.ac.uk/~mpowell/whitney-abelian-published.pdf#page=11)

## The fixed residue has an isotropic representative

Use the same positive accessory disk for the mixed pair \((S(D),E_+)\). Theorem 3.1(3) says this pair augments to an integral basis, so \(v_-(1)=\pm1\) in the ordered accessory basis. Evaluating (1) at \(t=1\) gives \(v_+(1)^2-v_-(1)^2=0\). Thus both coordinates have augmentation \(\pm1\). The mixed pair needs only its augmented basis property here. [Cha–Orr–Powell, Theorem 3.1(3)](https://www.maths.gla.ac.uk/~mpowell/whitney-abelian-published.pdf#page=9)

Since \(z=-t^{-1}(t-1)^2\), the quotient \(R/(z)\) identifies with \(\mathbb Z[s]/(s^2)\) for \(s=t-1\). Each residue \(v_\pm\) is therefore represented by a signed monomial \(u_\pm=\varepsilon_\pm t^{k_\pm}\). Explicitly, take \(\varepsilon_\pm=v_\pm(1)\) and \(k_\pm=\varepsilon_\pm v_\pm'(1)\). Define

\[
w=\begin{pmatrix}u_+-bu_-\\au_-\end{pmatrix}.
\]

Here \(w\equiv v\pmod z\), since \(a\equiv1\) and \(b\equiv0\). Write \(N(f)=f\bar f\). For arbitrary \(x,y\in R\), expansion and \(ad-b\bar b=-1\) give

\[
a\begin{pmatrix}x\\y\end{pmatrix}^{\!*}
A\begin{pmatrix}x\\y\end{pmatrix}=N(ax+by)-N(y).
\]

For the entries of \(w\) the right-hand side is \(N(au_+)-N(au_-)=0\). As \(a(1)=1\), it follows that \(w^*Aw=0\). Take \(\alpha=(w-v)/z\in R^2\) in (2). This tubing preserves the collar and keeps the interior away from \(D_0\). The resulting immersion has \(P=0\) by (1). Its even Euler number can be reduced to zero by cusps supported away from \(D_0\), after which every \(c_n\) is zero.

For a control on the same collar, start with this isotropic class and tube by \(E_+\). Its vector becomes \(w+z(1,0)^T\). Equation (1) gives \(P(1)=2w_+(1)=\pm2\), since \(Q=zA\) and \(A(1)=\operatorname{diag}(1,-1)\). This filling can be framed on the same collar because its Euler number is even, as follows from \(P(1)=e+2\sum_n c_n\). Its unreduced Wall count is then nonzero. The class change can thus change the outcome of the test on this actual exterior.

## Evidence still needed for the Whitney move

For the particular E36/E39 null-homotopy, a marked immersion with double-point signs and the two access paths at each double point would give its coefficients directly. Alternatively, its lifted vector \(v\) and the marked accessory matrix \(A\) would compute \(P=v^*Av/z\). The meridian exponent of \(\gamma_*\) and the even framing obstruction do not specify this relative class. The isotropic representative proves vanishing of the signed obstruction in some class. To execute a smooth Whitney move one still needs an embedded framed filling on this collar with interior disjoint from \(D_0\). The coefficient cancellation gives algebraic pairs of double points of the Whitney disk. Geometric disks for their cancellation, their framings, and disjointness from the original sheets and the Whitney disk still require a separate construction. [Schneiderman, Proposition 2.1.3](https://arxiv.org/pdf/math/0202024#page=10) · [Conant–Schneiderman–Teichner, §1](https://arxiv.org/pdf/1202.3463#page=2)
