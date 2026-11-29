# An explicit tail allowance for the first marked column

29 November 2026. Prepared for Edward B. Baker III by the OpenAI Codex lead, exact serving variant/effort unavailable. Input `7088ed5`, the [B04 metric](../../investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) and the [B08 global comparison](B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md). This evaluates one term of the residual for the original pilot. It also tests the previously used separated trial against the new estimator.

Write \(p=(x_3^2+x_4^2)/r^2\), \(w=p/r^2\), \(\sigma=\operatorname{sinc}(\sqrt w)\), \(C=(dx^{12}+dx^{34})/\sqrt2\), \(\beta=(dx^{12}-dx^{34})/\sqrt2\). Here \(p\) in these formulas is an angular scalar. With the reflected physical orientation \(*_h dx^{12}=-\sigma dx^{34}\), \(*_h dx^{34}=-\sigma^{-1}dx^{12}\). The exact normal metric has one shortened axis in the 34-plane, of length \(\sigma\), and three unit axes. Thus
\[
 P_h^-\beta=((1-\sigma^{-1})dx^{12}+(\sigma-1)dx^{34})/(2\sqrt2),\qquad q=-pC/12 .
\]
The B08 end correction is \(a=\sqrt2\,d_0^*(f C)\), where
\[
 f=-\log r/(24\sqrt2)+\sqrt2(p-1/2)/96.
\]
Indeed the spherical mean of \(p\) is \(1/2\). For the orthogonal projection \(P\) onto the 34-plane, let \(v=(P-pI)\theta\). Differentiation gives
\[
 r^2\nabla^2p=2(P-pI)-4(v\otimes\theta+\theta\otimes v).
\]
Here \(|v|=\sqrt{p(1-p)}\le1/2\), so \(\|\nabla^2p\|_{\rm op}\le6/r^2\). Using \(\|\nabla^2\log r\|_{\rm op}=r^{-2}\) and the two-slot action \(da=-\sqrt2(\nabla^2 f)^{[2]}C\) gives \(|da|_{\rm E}\le1/(3r^2)\).

For \(r\ge16\) we may use \(0\le w\le1\). The alternating sine series gives \(1-w/6\le\sigma\le1-w/6+w^2/120\) and \(\sigma\ge5/6\). Hence \(|\sigma^{-1}-1-w/6|\le w^2(1/120+1/(36\sigma))\le w^2/20\). The displayed exact projection gives \(|P_h^-\beta-q/r^2|_{\rm E}\le w^2/40\). In the split into two-forms containing the shortened axis and its tangential complement, the star differs from the flat star by multipliers \(\sigma^{-1}-1\) and \(\sigma-1\) followed by the flat star. Consequently \(\|P_h^--P_0^-\|_{{\rm E}\to{\rm E}}\le (\sigma^{-1}-1)/2\le w/10\). Using \(P_0^-da=-q/r^2\), \(|\cdot|_h\le\sigma^{-1}|\cdot|_{\rm E}\) on two-forms, and \(w\le r^{-2}\), we obtain
\[
 |P_h^-d(\lambda_{u_1}+a)|_h\le \tfrac65(1/40+1/30)r^{-4}
 =\tfrac7{100}r^{-4}<\tfrac1{10}r^{-4}.
\]
For any trial equal to this primitive beyond \(T\ge16\), its contribution there to \(E^2\) is at most \(\pi^2/(200T^4)\). This uses the physical volume bound and the actual angular metric on the original end. The integral on the remaining compact region must be enclosed for the chosen trial.

**Separated trial check.** Suppose \(A=A_e+A_c\), the exterior primitive \(A_e\) agrees with the corrected end and is zero on the shell, the cap primitive \(A_c\) is compactly supported, and their chiral defects have disjoint supports. Stokes gives \(\|P^+dA_c\|_2=\|P^-dA_c\|_2\le E\). Every trial moment in (2) therefore has absolute value at most \(c_0 E\). Even exact quadrature cannot make (2) positive for such a trial. Local cap insertions with these support conditions fail a second, explicitly normalized test. A coupled trial is required to improve it. The actual pole field may still have positive signed trace or a zero-free evaluation on that cap.
