# Tame punctures, finite volume and the choice of a marked representative

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex (GPT-6 family). Exact lead variant and effort are unavailable. Inputs are investigation 10 through R09, its E13 and E30 readings, the second master, and the signed E38 construction at `da84286b4dfa`. These scientific inputs are unchanged at `d0e3292c7461`. This is B-level brainstorm work with two bounded non-author mathematical checks requested as `gpt-6.2-sol` at ultra effort. Separate serving telemetry is unavailable. One reader checked the local implication and the example, the other the marked construction and its directional test. The new arguments below are working results in this note. The investigation manuscript and its register retain their own review status. [R09 question](../../../investigations-2/10_tame_structures_and_punctures/continuation-notes/AFTER_ISOLATED_SHELLS_R09_20261202.md) · [Signed continuation](03_SIGNED_MINUS_N2_CONTINUATION_20261202.md)

## Why investigation 10 is a good place to press

Delete \(p\) and \(q\) from a closed oriented smooth integral homology four-sphere. The project already constructs a smooth exact symplectic form \(F=dA\) there with prescribed constant curvature in the marked end at \(p\). If the hole at \(q\) can be filled while retaining that exterior, marked recognition gives a diffeomorphism with \(S^4\). This turns a universal existence question into a concrete question about the *same* punctured form, a small ball and a prescribed boundary primitive. It also identifies where smooth topology must enter. The construction with two holes is available on both the spin of the Poincaré homology sphere and the integral homology four-sphere with Higman's group. Either control would contradict recognition if the second hole could be filled. [Master recognition](../../manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [TAM review of the marked hypotheses](../../../investigations-2/10_tame_structures_and_punctures/reviews/E09_REMOVAL_20261202.md) · [Gromov, §§2.4.A₁–A₂, p. 337](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/945.pdf#page=31)

For a fixed \(J\), taming means \(F(v,Jv)>0\) for every nonzero \(v\). If \(J\) comes from an honest complex chart, the investigation already removes the puncture with no size hypothesis on \(F\). Closedness kills the possible point residue of the positive \((1,1)\) part. For a smooth almost complex structure, which may be nonintegrable, R09 obtains removal whenever \(r\inf_h\|A-dh\|_{L^\infty(r<|x|<2r)}\) stays bounded along some sequence \(r\downarrow0\). Its handoff asks about unbounded gauges on **every** sequence. A finite volume criterion answers part of that question and has a converse. [TAM manuscript, Theorems 1.1, 11.1 and 12.1](../../../investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex) · [R09 proof and scope](../../../investigations-2/10_tame_structures_and_punctures/notes/B05_ISOLATED_GOOD_SHELLS_20261202.md)

## A finite-volume criterion for a fixed smooth \(J\)

Let \(J\) be a smooth positive almost complex structure across the origin of an oriented real four-ball. Let \(A\) be smooth on the punctured ball and \(F=dA\) strictly tame \(J\) there. Use coordinates Hermitian for \(I=J(0)\), outward-oriented \(S_r\), and helicity \(\mathcal H(r)=\int_{S_r}A\wedge F\). It is unchanged by a scalar gauge. The following conditions are equivalent locally.

1. Inside arbitrarily small balls one can replace \(A\) by a smooth primitive over the centre whose differential tames the **same \(J\)**. The new primitive agrees literally with \(A\) on a wall collar and on the exterior.
2. The puncture has finite symplectic volume, \(\int_{0<|x|<R}F\wedge F<\infty\) for some small \(R\). We omit the conventional factor \(1/2\) throughout.
3. The actual \(\mathcal H(r_j)\) are bounded below along some sequence \(r_j\downarrow0\).

Stokes gives \(\mathcal H(R)-\mathcal H(r)=\int_{r<|x|<R}F\wedge F>0\), proving \(2\Leftrightarrow3\). If arbitrarily small replacements exist, for each small \(r\) a replacement supported inside \(S_r\) gives \(\mathcal H(r)=\int_{B_r}F_{\mathrm{cap}}\wedge F_{\mathrm{cap}}>0\). This proves \(1\Rightarrow3\). It explains why the sign on E38's one outer sphere leaves the criterion undecided.

**The estimate needed for \(2\Rightarrow1\).** In a smooth \(J\)-Hermitian metric write \(F=H+B\) in real invariant and anti-invariant parts. The Hermitian eigenvalues \(\lambda_1,\lambda_2\) of \(H\) are positive and

\[
 F\wedge F=(2\lambda_1\lambda_2+|B|^2)\,dV .
\]

Finite volume gives \(B\in L^2\). It only bounds the product of the eigenvalues directly. To bound their sum, take \(u=|x|^2\), \(\alpha=-du\circ J/4\) and \(\omega_0(v,w)=\langle Iv,w\rangle\). Then \(\alpha=\iota_x\omega_0/2+O(r^2)\), \(d\alpha=\omega_0+O(r)\), so \(d\alpha\) uniformly tames \(J\) on a small ball. On \(TS_r\), \(\ker\alpha=TS_r\cap JTS_r\) is a complex line. The three-form \(\alpha\wedge d\alpha\) is outward positive by the displayed expansions (its leading coefficient is \(r/2\) in the unit Hopf frame). Both \(F\) and \(d\alpha\) are positive on that oriented complex line. Consequently \(\alpha\wedge F\) is outward positive on **every** sufficiently small \(S_r\). Stokes now gives the uniform upper bound

\[
 \int_{r<|x|<R}F\wedge d\alpha
   =\int_{S_R}\alpha\wedge F-\int_{S_r}\alpha\wedge F
   \le \int_{S_R}\alpha\wedge F .
\]

In a unitary eigenbasis, \(H\wedge d\alpha\ge c(\lambda_1+\lambda_2)dV\), while \(|B\wedge d\alpha|\le C|B|dV\) is integrable. Letting \(r\downarrow0\) proves \(H\in L^1\) and hence \(F\in L^1\). The sign of this auxiliary boundary integral uses only the common tamed complex line. It does not assume a contact primitive for \(F\) on \(S_r\).

**Closedness at the point.** Let \(\overline F\) be the \(L^1\) coefficient extension. Its distributional derivative is supported at zero. If a compactly supported test one-form \(\gamma\) vanishes at zero, multiply it by a cutoff equal to one near zero and supported in \(B_{2r}\), with derivative \(O(1/r)\). The derivative of the product stays uniformly bounded since \(\gamma=O(r)\). Its pairing with \(\overline F\) tends to zero by absolute continuity of the \(L^1\) integral. Thus \(d\overline F(\gamma)\) depends only on \(\gamma(0)\). It vanishes on \(df\) for all compactly supported \(f\) by \(d^2=0\), and the \(df(0)\) span all covectors. Hence \(d\overline F=0\).

These are precisely E30's coefficient hypotheses. Its smoothing and quadratic mass estimate give strictly positive boundary action uniformly over all normalized positive \(J\)-plane currents closed in the interior. E13's relative separation gives a smooth tame exact form with the prescribed collar primitive. The collar retracts to \(S^3\), so the primitive correction is exact there. Apply on any smaller ball to obtain condition 1. The contrary possibility in R09 was finite volume with nonintegrable Hermitian trace or a surviving centre derivative. The two estimates dispose of those specific failures. An arbitrary form taming a smoothly extending, nonintegrable \(J\) might still have infinite symplectic volume. [E30 finite-energy action](../../../investigations-2/10_tame_structures_and_punctures/reviews/E30_FINITE_ENERGY_ACTION_20261202.md) · [E13 relative separation](../../../investigations-2/10_tame_structures_and_punctures/reviews/E13_RELATIVE_ACTION_20261202.md)

## A case outside the earlier growth bounds

In \(\mathbb C^2\), take the standard \(I,\omega_0\), \(\lambda_0=\iota_x\omega_0/2\), \(d^c=-d\circ I\), and

\[
 Q=|z_1|^2+|z_2|^4,\qquad A=\lambda_0+d^c\log Q,\qquad F=\omega_0+D,\qquad D=dd^c\log Q .
\]

\(D\) is semipositive of complex rank at most one by pullback of \(dd^c\log|w|^2\) under \((z_1,z_2)\mapsto(z_1,z_2^2)\). Thus \(D^2=0\) and \(F^2=2F\wedge\omega_0-\omega_0^2\). The positive boundary integral \(\int_{S_r}\lambda_0\wedge F\) and Stokes bound the integral of \(F\wedge\omega_0\) on shrinking annuli, hence the volume is finite. Yet the loop \(z_2=t=3r/2,\ |z_1|=t^2\) lies in \(r<|x|<2r\) for small \(r\), has length \(2\pi t^2\), and has \(\oint d^c\log Q=2\pi\). Its \(\lambda_0\)-action is positive. Integrating any gauge of \(A\) around this loop gives \(r\inf_h\|A-dh\|_\infty\ge r/t^2\to\infty\). Also \(|F(0,t)|\gtrsim t^{-4}\), so the older cubic curvature bound fails.

The same example tests a genuinely nonintegrable fixed structure. With \(K(z_1,z_2)=(-\overline z_2,\overline z_1)\), \(\theta=(\operatorname{Im}z_2)^6\), set \(J=\cos\theta\, I+\sin\theta\,K\). Here \(|F|\le C r^{-4}\) since \(Q\gtrsim r^4\) and the holomorphic map has bounded derivative. Since \(F(v,Iv)\ge|v|^2\) and \(J-I=O(r^6)\), \(F\) tames \(J\) near zero. The manuscript's Nijenhuis calculation with \(\partial_{y_2}\theta=6y_2^5\) gives a nonzero tensor at points arbitrarily close to zero. The finite-volume criterion therefore supplies a same-\(J\) filling for which neither prior growth test succeeds. This example uses the logarithmic potential already studied for line actions in §10. [TAM manuscript, §§10–11](../../../investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex)

## What one inner sphere can tell us

On the signed example the [companion handoff](03_SIGNED_MINUS_N2_CONTINUATION_20261202.md) constructs a changed member \(\widetilde A=\Psi^*A'\) by mapping the inner radial interval onto \((a,b)\). It has finite local volume and retains the marked exterior. Write \(F'=dA'\), \(P_n=1-n\otimes n\). In the fixed positive chart,

\[
 G_n(v,w)=\lim_{r\downarrow0}r^2(d\widetilde A)_{rn}(v,w)
        =a^2 F'_{an}(P_n v,P_n w).
\]

This limit is uniform in \(n\), of rank two, with kernel \(K_n=\langle n,\ell_n\rangle\), where \(\ell_n\) is the characteristic line of the trace on \(S_a\). Any continuous extension of a tamed structure has a positive linear centre value \(I\) and forces \(G_n(v,Iv)\ge0\). For \(u\in K_n\), testing \(u+\epsilon v\) for both signs of \(\epsilon\) shows \(G_n(v,Iu)=0\) for every \(v\). The kernel is \(I\)-invariant. Since \(In\) cannot be real proportional to \(n\), this forces \(\ell_n=\mathbb R\,P_n I n\) for **all** \(n\).

For the chosen profile \(\rho=a+cr\) near zero this condition is sufficient as well. The quotient by \(K_n\) is a complex line, and the sign of the nondegenerate quotient area is constant on connected \(S^3\). Choose \(I\) or \(-I\) to make it positive. Use the \(I\)-Hermitian orthogonal complement \(E_n\) of \(K_n\) for any fixed \(I\)-Hermitian inner product. For \(w\ne0\) in \(E_n\), evaluate \(F'^2/2\) on the positive basis \((n,P_n In,P_n w,P_n Iw)\). The middle vector spans the characteristic line so the result is the product of \(F'(n,P_n In)\) and \(F'(P_n w,P_n Iw)>0\). Thus \(F'_{an}(n,In)>0\). On \(K_n\), \(D\Psi\) has positive determinant \(\rho'\rho/r\), giving a uniform tame lower bound of order \(1/r\) there. On \(E_n\) the positive leading form gives a lower bound of order \(1/r^2\). The crossed term is \(O(1/r)\), since its \(r^{-2}\) coefficient is zero and \(F'_{\rho(r)n}-F'_{an}=O(r)\). Compactness makes the estimates uniform in \(n\). Completing the square leaves a strictly positive form on all complex lines for small \(r\). This particular constant \(I\) then suffices. No archived trace verifies the hypothesis on the signed sphere.

There is also a direct contact proof on the source sphere under the all-directions hypothesis. The signed continuation gives the primitive and its sign. An antipodal mismatch is much cheaper to establish and excludes this radial construction at the tested radius. The three-member rotation check there shows that complete radial helicity and volume data can agree while at least one member fails to admit even a continuous tame extension.

## Where simple connectivity could enter

Both controls admit the radial construction and the local theorem. A globally marked member on either control with finite local volume **and** a smoothly extending tamed \(J\) would fill and contradict its nontrivial fundamental group. Equivalently, whenever a marked member on a control admits such a \(J\), its volume near \(q\) must be infinite and \(\mathcal H(r)\to-\infty\). On a simply connected compact core, every native generator does admit a based null-homotopy. The project has a model where contracting one loop on a holomorphic torus leaves another positive torus disjoint from the modification. Positive test currents can also be diffuse. A list of contracted loops alone gives no sign for the actions on all those currents. [Chamber and two-torus test](../../../investigations-2/10_tame_structures_and_punctures/notes/B03_CHAMBER_AND_NULL_DISK_20261202.md) · [Relative-current quantifier](../../../investigations-2/10_tame_structures_and_punctures/reviews/E13_RELATIVE_ACTION_20261202.md)

I would use the signed example to force a choice between two outcomes. Obtain actual characteristic lines on one inner native sphere, or construct a replacement for which the contractions control the *whole* inner trace and preserve the overlap with the known exterior. A positive Hopf trace would settle this example through the existing recognition theorem. A failed antipodal test on the original member would locate exactly which construction must change. A proof for arbitrary smooth homotopy spheres would still need a way to produce the controlled trace or another qualifying germ from simple connectivity on every such core. [Pasteable continuation and source data](03_SIGNED_MINUS_N2_CONTINUATION_20261202.md)
