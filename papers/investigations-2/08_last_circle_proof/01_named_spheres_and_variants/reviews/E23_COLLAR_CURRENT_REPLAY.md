# E21b · Independent replay of the R13 collar trial and cap enclosures

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The reader did not design the R13 trial. Actual serving variant and effort are unavailable. Frozen lead input at 7d7a0b949290 and the original marked \(u_1\) from E11. This checks the native and restored Riemannian fillings at the same oriented outer cut \(o=3/16\). The author of this replay produced E15b, whose trace constant is used here as an input and assigned to E21a for separate reconstruction. [Frozen request](../research-progress/handoffs/REQUEST_R13_ANALYTIC_REPLAY_20261129.md) · [Restored field](../notes/E11_RESTORED_CRADLE.md) · [Common annulus](../notes/E17_NESTED_CRADLE_MARKS.md) · [Trace transfer](../notes/E15B_COMMON_COLLAR.md)

## Weighted cutoff and its infimum

Write \(i=1/8\), \(T_s=\{s\}\times S^1\times S^2\), \(\theta=dt\) and \(\alpha=A|_{T_o}\). The smooth exact self-dual field \(\Omega=dA\) on the restored filling has \(F=\int_{W_o}|\Omega|^2=\int_{T_o}\alpha\wedge d\alpha\). The traces and orientations are identified with the native cut by the signed atlas. On \(T_s\) put
\[
 \langle a,b\rangle_s=\int_{T_s}|ds|\langle a,b\rangle_{g|_{T_s}}\,dS,\qquad
 J(s)=\min_{f,m}\|A_{T_s}-d_{T_s}f-m\theta\|_s^2 .
\]
Use a fixed reference mean-zero normalization for \(f\). Projection off exacts is obtained by the smooth uniformly elliptic weighted scalar equation with principal form \(\int_{T_s}|ds||df|^2dS\). Its kernel is the constants, so inversion on the mean-zero spaces is smooth in \(s\) by smooth dependence of the elliptic operator and its inverse. The projection of \(\theta\) off exacts has positive norm since \(\theta\) has period one. A scalar orthogonal projection onto this remaining direction gives the minimizing \(m\) smoothly in \(s\). Thus \(f,m\) and \(J\) are smooth up to both boundary slices, and \(J\ge0\).

For a smooth increasing cutoff \(\chi\) constant near the endpoints with \(\chi(i)=0,\chi(o)=1\), take the native one-form on the common annulus to be
\[
 B_\chi=\chi(A-df)+b(s)\theta,\qquad b(i)=0,\quad b'(s)=-\chi'(s)m(s).
\]
Here \(df\) is the full differential of the slice function extended over the annulus. The trial extends by zero on the inside. Its curvature is
\[
 dB_\chi=\chi\Omega+\chi'\,ds\wedge(A_{T_s}-d_{T_s}f-m\theta).
\]
A simple two-form in an oriented Riemannian four-space has equal positive and negative squared norms, since its square under wedge is zero. The wedge by \(ds\) has squared norm \(|ds|^2\) times the induced squared norm of the tangential covector. The coarea relation \(dV=|ds|^{-1}ds\,dS\) then gives the exact native cap cost
\[
 \|P^-dB_\chi\|_{L^2(U_o)}^2=\frac12\int_i^o\chi'(s)^2 J(s)\,ds . \tag{1}
\]
The outer trace differs from \(\alpha\) by the single-valued gauge \(-d_{T_o}f\) and the constant period \(b(o)\theta\). Exact gauges and this period leave \(\int_{T_o}\alpha\wedge d\alpha\) unchanged by Stokes. If a global trial is wanted, the exterior primitive can be changed by this exact gauge and the closed longitude of E11, both vanishing near the pole. The closed representative can be arranged to equal \(\theta\) in a collar of \(T_o\): its difference from \(\theta\) is exact there because it is closed and has zero longitude period, so subtract the differential of a cutoff extension of its local potential. Extend \(f\) smoothly through the cut and then cut it off away from the seam. The resulting exterior primitive agrees on the overlap with \(B_\chi\) read using the same extensions, with its original curvature and original pole. E11 supplies exact corrected-end matching by its far cutoff when that matching is required.

For \(J>0\), the weighted Cauchy–Schwarz inequality with \(\int_i^o\chi'=1\) gives the infimum of \(\int\chi'^2J\) as \((\int_i^o J^{-1})^{-1}\), with the unflattened optimal derivative proportional to \(J^{-1}\). Multiplying that derivative by smooth nonnegative endpoint tapers tending to one and normalizing its integral gives the same infimum in the smooth class constant near the endpoints. In fact the same value, with inverse infinity interpreted as zero, holds whenever \(J\) has a zero. Smoothness and nonnegativity give \(J(s)\le C|s-s_0|\) near any zero \(s_0\), so \(\int_i^o J^{-1}=\infty\), including an endpoint zero. For fixed \(\varepsilon>0\) use the tapered derivative proportional to \((J+\varepsilon)^{-1}\). After taking the taper limit its \(J\)-weighted cost is at most \((\int(J+\varepsilon)^{-1})^{-1}\), which tends to zero. This also covers \(J\equiv0\). Thus
\[
 D_{\min}(\alpha)\le F+\left(\int_i^o\frac{ds}{J(s)}\right)^{-1}. \tag{2}
\]
The value of the restricted variational problem in (1) is exact as an infimum. Equation (2) is an upper bound on the unrestricted filling problem.

## Holomorphic control on the physical annulus

The original background coordinates \((X,Y,\phi,\vartheta)\) on the tube have metric \(dX^2+dY^2+d\phi^2+\sin^2\phi\,d\vartheta^2\) and orientation \(dX\wedge dY\wedge d\phi\wedge d\vartheta\). Set \(q=X+iY\) and \(\zeta=\tan(\phi/2)e^{i\vartheta}\). The spherical complex orientation is positive since \(\tan(\phi/2)\) increases with \(\phi\). This chart and the function \(\zeta\) are smooth on the whole \(W_o\), which avoids both latitudinal poles. For \(k>0\) define
\[
 C=\operatorname{Re}(e^{kq}d\zeta/k),\qquad
 dC=\operatorname{Re}(e^{kq}dq\wedge d\zeta).
\]
In the oriented orthonormal coframe \((dX,dY,a\,d\operatorname{Re}\zeta,a\,d\operatorname{Im}\zeta)\), with \(a=2/(1+|\zeta|^2)\), the real and imaginary parts of \(dq\wedge d\zeta\) are orthogonal self-dual forms of squared norm \(2/a^2\). The real and imaginary parts of \(d\zeta\) are orthogonal one-forms of squared norm \(1/a^2\). It follows that \(dC\) is self-dual and \(|C|^2=|dC|^2/(2k^2)\). The letter speed is \(2\pi\) in its own parameter. The logistic formula for the flat step gives \(\max H'=2\): with \(z=2u-1\), the derivative is \(2(1+z^2)\operatorname{sech}^2(2z/(1-z^2))/(1-z^2)^2\le2/(1+z^2)\). The seven slots give \(|c_2'|\le28\pi\).

The physical absolute latitude offset is at most \(19/256\), which gives \(\sin\phi>3/4\) using \(|\sin(\phi)-\sin(2\pi/3)|\le19/256\). The inverse transverse coordinates are \(w=16(X-c_{2,1}(t),Y-c_{2,2}(t),\phi-2\pi/3)\) with \(\vartheta=2\pi t\). Differentiating \(s=|w|-1\) in the physical orthonormal coframe gives
\[
 |ds|^2=16^2\left(1+
 \frac{\big((n_1,n_2)\cdot c_2'(t)\big)^2}{(2\pi\sin\phi)^2}\right)
 < 16^2\left(1+\left(\frac{56}{3}\right)^2\right)<300^2 .
\]
The choice \(\chi=H((s-i)/(o-i))\) has \(|\chi'|\le32\), so \(|d\chi|<9600\). The trial \(\chi C\) extends smoothly by zero into \(U_o\) because \(H\) is flat at \(i\). It has the trace of \(C\) at \(o\) and matches \(C\) smoothly on the exterior with the constant continuation of \(\chi\). Its negative component comes only from \(d\chi\wedge C\). Using the simple-form factor \(1/2\), then the exact ratio of the two squared norms, gives
\[
 \frac{\|P^-d(\chi C)\|_{L^2(U_o)}^2}{\|dC\|_{L^2(W_o)}^2}
 \le\frac{9600^2}{4k^2}.
\]
The denominator is positive, and the bound uses that the physical annulus is inside \(W_o\). At \(k=2^{20}\) the strict preliminary threshold holds for this control because \(44799\cdot9600^2=4{,}128{,}675{,}840{,}000<4\cdot2^{40}=4{,}398{,}046{,}511{,}104\). Since \(D_W=\|dC\|_{L^2(W_o)}^2\) on the control trace and the native energy equals its flux plus twice the squared negative energy, this gives \(D_{\min}/D_W<1+2/44799\) for this trace on the original pair of fillings. The control is a smooth local product field with its own boundary trace. For the actual restored \(u_1\) field, (2) gives a sufficient strict pass whenever \((\int_i^o ds/J)^{-1}<2F/44799\). The control supplies no value of \(J\) or \(F\) for \(u_1\), and the signed shell test requires its own margins. [Original product orientation and metric](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Preliminary versus signed comparison](../notes/E11_RESTORED_CRADLE.md)

## Finite cap energy enclosure

Let \(B\) now be a smooth trial on \(Y\setminus p\) matching the original corrected end \(A_*\), and let \(e=\|P^-dB\|_{L^2(Y\setminus p)}\). The E11 exact solution has \(A_Y-B=O_\infty(r^{-3/2})\) with derivative \(O_\infty(r^{-5/2})\). If \(R=A_Y-B\), the boundary integral \(\int_{r=L} R\wedge dR\) is \(O(L^{-1})\), so Stokes gives \(\int dR\wedge dR=0\). Orthogonal chirality and self-duality of \(\Omega\) imply the exact identities
\[
 \|\Omega-P^+dB\|=e,\qquad
 \|\Omega-dB\|=\sqrt2\,e .
\]
The corrected-end hypothesis ensures the finite energy and vanishing boundary term of the curvature difference needed in this step. The \(L^2\) error \(e\) controls \(\sqrt F\) within \(e\) of \(\|P^+dB\|_{L^2(W_o)}\). For the transfer of primitive traces one uses the full difference of the two exact curvatures on the common annulus. With the E15b constant this gives
\[
 \left|\sqrt{D_{\min}(\alpha)}-\sqrt{D_{\min}(\widehat\alpha)}\right|
 \le\Delta,\qquad
 \Delta=274000\sqrt2\,e,\quad \widehat\alpha=B|_{T_o}.
 \tag{3}
\]
E15b gives the same bound for \(D_W\) if needed. The positive-chiral part of the approximate trial is used in the direct flux estimate; its being a projection does not supply a primitive trace for (3). [Restored corrected end](../notes/E11_RESTORED_CRADLE.md) · [Exact restored error](../notes/E15A_RESTORED_SEED.md) · [Common collar transfer](../notes/E15B_COMMON_COLLAR.md)

For a smooth explicit cap extension \(P\) of \(\widehat\alpha+\lambda\theta\) modulo exact gauge, one may take a scalar cutoff of its marked pullback to the physical annulus and continue it by zero. Use any smooth exact probe \(dC_0\) on \(U_o\), with \(C_0\) smooth up to the boundary. On the closed oriented marked boundary \(\int_{T_o}\theta\wedge dC_0=0\), the same holds for exact gauge, and Stokes gives
\[
 I_0=\int_{T_o}\widehat\alpha\wedge dC_0=\int_{U_o}dP\wedge dC_0
 =\langle dP,*dC_0\rangle.
\]
The equality holds for every allowed \(P\), including every longitude. Completion of the square gives
\[
 \|dP\|^2-(2I_0-\|dC_0\|^2)=\|dP-*dC_0\|^2 .
\]
Consequently \(L_0=\max(0,2I_0-\|dC_0\|^2)\le D_{\min}(\widehat\alpha)\le U_0=\|dP\|^2\). The exact gap formula uses the unclipped lower bound. Combining with (3) encloses the true square-root optimized energy in \([\max(0,\sqrt{L_0}-\Delta),\sqrt{U_0}+\Delta]\). These are computable bounds once the compatible trial, its validated residual and the selected cap witnesses are supplied. An interval overlap cannot settle the strict preliminary comparison, and no signed sample for the original \(u_1\) follows from these energy enclosures alone.
