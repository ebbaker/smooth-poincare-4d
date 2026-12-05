# 15 · SP4-M3-E31 r1 · Yamabe sign and the constant boundary trace

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. This fixed E replay retains the issued gpt-6.2-sol/ultra reader configuration and the selected gpt-6.2-astra/ultra lead. Actual serving model and realized effort are unavailable in this reader. Baseline b23a684e7b0d, issue blob 6bf0bcb03d77, E30 comparison blob ae281c4ea795 as read (typography corrected in f9181e127df9) and E28 geometry blob 86cafc1b51f9. The calculation uses the smooth Riemannian hosts with the E28 marking, \(b=10^6\), \(R=1/32\), and a cut in the common exact Fermi band. [Frozen issue](14_ISSUE_E31_P9_TRACE.md) · [R18 predictions](../03_PROGRESS.md#r18--b19-boundary-test-for-the-missing-yamabe-sign) · [E30 comparison](11_E30_P9_TRANSPLANT_REPLAY.md)

The constant trace satisfies \(Q_2(1)>Q_{\rm native}(1)\). A native-positive matched cap of self-dual energy \(e\le4\pi^2\) would force a negative Yamabe constant on the order-two closing and a smooth strictly positive, nonconstant trace with the reverse inequality. The boundary density of that trace on the intact native host must change sign. The comparison for such positive traces remains open here.

## Dirichlet minimization and the required exterior inequality

Write \(B_{\rm native}\) and \(B_2\) for the two compact exteriors, \(U\) for the common intact tube up to the cut, \(\Sigma=\partial U\) for the cut, and \(C\) for the common inserted piece up to \(\Sigma\), including its part of the matching band. All four pieces are smooth with common induced boundary metric. The scalar curvature is 6 on \(U\) and both exteriors, and can have either sign on \(C\). On each piece use \(\Delta=\operatorname{div}\nabla\), \(L=-6\Delta+s\), and the quadratic form
\[
 \mathcal E_D(u)=\int_D(6|\nabla u|^2+s\,u^2)\,dV.
\]
The Yamabe quotient on each closing is this form divided by \(\|u\|_4^2\). On the native closing \(Y_{\rm native}>0\) bounds its form below by \(Y_{\rm native}\operatorname{Vol}^{-1/2}\|u\|_2^2\). Zero extension from \(H^1_0(C)\) to the closed manifold preserves the energy and \(L^2\) norm, so the cap's first Dirichlet eigenvalue is positive. The other three pieces have the same property from \(s=6\). A positive \(L^2\) lower bound \(\mathcal E_D(w)\ge\lambda_D\|w\|_2^2\) yields \(H^1_0\) coercivity since
\[
 6\|\nabla w\|_2^2\le
 \bigl(1+\|s_-\|_\infty/\lambda_D\bigr)\mathcal E_D(w).
\]
The compact smooth boundaries give a bounded \(H^1\) extension of each \(f\in H^{1/2}(\Sigma)\). Coercive minimization over its affine zero-trace class produces a unique weak \(L\)-harmonic extension on each piece, smooth up to the boundary for smooth \(f\). Adding any zero-trace perturbation increases the energy by its own quadratic form.

Let \(q_C(f)\), \(q_U(f)\), \(Q_{\rm native}(f)\), and \(Q_2(f)\) denote these minimum energies for the cap, intact tube, and two exteriors. The minima glue in \(H^1\) because their traces agree. The native glued minimum is \(q_C(f)+Q_{\rm native}(f)>0\) for every nonzero \(f\). If the comparison has negative Yamabe constant, its conformal Laplacian has negative first eigenvalue, since a negative Yamabe quotient is equivalent to a negative direction of \(\mathcal E\). The smooth positive first eigenfunction on this connected closed manifold then gives a strictly positive trace \(f\), and minimizing with this trace gives
\[
 q_C(f)+Q_2(f)<0<q_C(f)+Q_{\rm native}(f),\qquad
 -Q_{\rm native}(f)<q_C(f)<-Q_2(f).
\]
Conversely a trace satisfying this interval gives a negative comparison test by gluing the minimizing extensions. Thus the required exterior inequality is \(Q_{\rm native}(f)>Q_2(f)\), and the cap must also satisfy the displayed interval.

The matched metrics have the same chiral Weyl integral \(e\) because the oriented cap is copied once and the exteriors are locally conformally flat. This fact from E30 does not require a scalar sign on \(C\). The order-two closing has \((\chi,\tau,|\pi_1|)=(2,0,2)\). Under \(Y_2\ge0\), Sung's Theorem 1.3(i) in the self-dual operator Hilbert–Schmidt norm would give \(e\ge 2\pi^2(2\cdot2)-8\pi^2/2=4\pi^2\). Equality requires a conformal round four-sphere, excluded by the closing's group. Therefore \(e\le4\pi^2\) implies \(Y_2<0\). [E30 topology and normalization](11_E30_P9_TRANSPLANT_REPLAY.md#marked-transplant-and-normalization) · [Sung, arXiv:2108.03808v1, Theorem 1.3(i)](https://arxiv.org/pdf/2108.03808v1#page=4)

## Green kernel and outward flux on the intact hosts

Use physical time \(\tau=bt\) and the product cover \(d\tau^2+g_{S^3}\). The polar map \(x=e^\tau q\) identifies the Euclidean metric with \(e^{2\tau}(d\tau^2+g_{S^3})\). The Euclidean fundamental solution of \(-6\Delta\) is \(1/(24\pi^2|x-x'|^2)\), as seen from its unit flux through a small sphere of area \(2\pi^2r^3\). The formula
\[
 -6\Delta_{\mathbb R^4}(e^{-\tau}u)
   =e^{-3\tau}(-6\partial_\tau^2-6\Delta_{S^3}+6)u
\]
gives the cylinder Green function by multiplying the Euclidean one by \(e^{\tau+\tau'}\). This normalizes the source for the cylinder volume. Using
\[
 |e^\tau q-e^{\tau'}q'|^2
 =2e^{\tau+\tau'}\bigl(\cosh(\tau-\tau')-\cos d_{S^3}(q,q')\bigr)
\]
gives
\[
 G_{\rm cyl}((\tau,q),(\tau',q'))=
 \frac{1}{48\pi^2\bigl(\cosh(\tau-\tau')-\cos d_{S^3}(q,q')\bigr)} .
\]
In particular the diagonal singularity has the coefficient \(1/(24\pi^2)\) on inverse squared distance.

The intact host deck groups are \(\Gamma_{\rm native}=K\rtimes\langle T\rangle\), \(K=Q_8\times C_9\), and \(\Gamma_2=\{\pm1\}\times\langle T\rangle\). Here \(T(\tau,q)=(\tau+b,J^{-1}q)\) with \(Jq=\omega qj^{-1}\) as in E28. For either group \(\Gamma_H\) sum \(G_{\rm cyl}(\widetilde x,\gamma\widetilde y)\) over \(\gamma=hT^m\) with its fibre elements \(h\) and \(m\in\mathbb Z\). The second argument has physical time \(\tau'+mb\) and spherical coordinate \(h J^{-m}q'\), with \(h\) acting by its marked spherical isometry. For large \(|m|\) the terms and their derivatives decay exponentially on compact lift charts, since the hyperbolic cosine grows exponentially and the remaining spherical factors stay bounded. The sum descends and has one unit source near each quotient diagonal. As \(L=-6\Delta+6\) is invertible on the compact intact host, this is its Green function. The sum uses the quotient Riemannian volume and has unit diagonal singularity, with no sheet multiplier. [E30 deck convention and degree-one tube](11_E30_P9_TRANSPLANT_REPLAY.md#order-two-comparison)

The common embedded tube lifts by degree one from the native host to the order-two host, and its universal-cover tube component has stabilizer \(\langle T\rangle\). Thus lifts of \(x,y\in\Sigma\) can be taken in the same component. A deck element outside \(\Gamma_2\) cannot map \(\widetilde y\) to \(\widetilde x\) because it takes that component to a disjoint one. The difference of the two Green kernels restricted to \(\Sigma\times\Sigma\) is therefore
\[
 K_\Sigma(x,y)=\sum_{\gamma\in\Gamma_{\rm native}\setminus\Gamma_2}
 G_{\rm cyl}(\widetilde x,\gamma\widetilde y)>0 .
\]
This sum is well defined on the common boundary, independently of the compatible lift choice. It is smooth, including at the diagonal, by the disjointness and the derivative convergence. Every summand is positive, and the group inclusion is proper. The kernel acts using the common induced surface measure \(d\sigma\). [E28 tube embeddedness](08_E28_P9_GEOMETRY.md#embeddedness-and-the-exact-attaching-chart)

On the intact host of label \(H\), define the restricted single-layer operator \(S_H:H^{-1/2}(\Sigma)\to H^{1/2}(\Sigma)\) by taking the trace of \(L_H^{-1}(\rho\,\delta_\Sigma)\), where the source pairs with the trace of a test function using \(d\sigma\). Let \(u_U(f)\) and \(u_H(f)\) be the minimizing extensions on the intact tube and exterior. Gluing them and integrating the form by parts gives source
\[
 \rho_H(f)=6\,\partial_{\nu_U}u_U(f)+6\,\partial_{\nu_H}u_H(f),
\]
where both normals are outward from their own pieces. The sign is the sum of the two outward fluxes. The glued function has trace \(f\), so \(S_H\rho_H(f)=f\). Conversely the inverse Green solution from a surface source is \(L\)-harmonic on each side, hence equals these extensions for its trace by Dirichlet uniqueness. This proves \(S_H^{-1}=\Lambda_U+\Lambda_H\) with \(\Lambda_D f=6\,\partial_{\nu_D}u_D(f)\), including the factor 6. In particular
\[
 \langle f,S_H^{-1}f\rangle=q_U(f)+Q_H(f).
\]
The two layer operators and their inverses are self-adjoint in the boundary duality by symmetry of the energy. The kernel \(K_\Sigma\) above represents \(S_{\rm native}-S_2\).

## Constant trace and the remaining sign question

The common intact tube energy cancels in the difference. The resolvent identity in the required order is
\[
 S_2^{-1}-S_{\rm native}^{-1}
 =S_2^{-1}(S_{\rm native}-S_2)S_{\rm native}^{-1}.
\]
For smooth \(f\), it gives the exact exterior test
\[
 Q_2(f)-Q_{\rm native}(f)
 =\int_{\Sigma\times\Sigma}
 \rho_2(f)(x)K_\Sigma(x,y)\rho_{\rm native}(f)(y)
 \,d\sigma(x)\,d\sigma(y).
\]
At \(f=1\) the solution on each intact piece and exterior satisfies \(0<u<1\) in the interior by the maximum principle for \(L=-6\Delta+6\). The function \(1-u\) has zero trace, is positive in the interior, and satisfies \(L(1-u)=6>0\). The outward Hopf derivative of \(1-u\) is strictly negative, so the outward derivative of \(u\) is strictly positive on each side. Both joined densities are therefore strictly positive. The strictly positive kernel gives \(Q_2(1)-Q_{\rm native}(1)>0\), and the same strict sign holds for nonzero constant multiples by homogeneity.

The formula gives strict positivity when the two nonzero densities are each of one sign and have the same sign, and strict negativity when they have opposite signs. For a strictly positive trace \(f\), a density of one sign must be nonnegative because \(\langle f,\rho_H(f)\rangle=q_U(f)+Q_H(f)>0\). Thus when both densities have a sign the required reverse inequality is excluded.

The same identity gives a necessary sign change on the native side. With \(K_\Sigma\) denoting also its integral operator, \(\rho_2=\rho_{\rm native}+S_2^{-1}K_\Sigma\rho_{\rm native}\), and so
\[
 Q_2(f)-Q_{\rm native}(f)
 =\langle\rho_{\rm native},K_\Sigma\rho_{\rm native}\rangle
  +\langle K_\Sigma\rho_{\rm native},S_2^{-1}K_\Sigma\rho_{\rm native}\rangle.
\]
The second term is nonnegative by the energy formula for \(S_2^{-1}\). If the nonzero native density has one sign, the first term is strictly positive by \(K_\Sigma(x,y)>0\).

A trace from a negative comparison first eigenvalue would therefore have to be nonconstant with a sign-changing native density and a strictly negative cross integral. It remains to decide whether that cross integral can be negative for a smooth \(f>0\) with these two intact-host inverses. Nonnegativity for every positive trace would transfer native positivity, since any nonpositive comparison principal eigenvalue would supply a positive trace with comparison minimum \(\le0\) and native minimum \(>0\). The pointwise sign of the kernel leaves the cross integral undetermined when the native density changes sign.
