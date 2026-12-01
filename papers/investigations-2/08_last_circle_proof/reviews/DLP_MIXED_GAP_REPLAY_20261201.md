# DLP-E04 · Independent replay of the local mixed-spinor bound

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model variant and reasoning effort unavailable. Bounded E calculation at repository revision `6945e9e9c890`, using [register R02](../research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r02--a-quantitative-test-suggested-by-the-rank-calculation-1-december-2026) (working-tree SHA-256 prefix `a64ba4b658e4`) and the [Dirac conventions, equations (2)–(3)](../brainstorm/notes/DIRAC_EQUATIONS_FOR_THE_LIOUVILLE_PRIMITIVE_20261201.md) (`270ea4780016`). The replay assumes the prescribed bracket rank on an ambient symplectic patch and reconstructs the bound directly from that premise. Verification of the bracket rank on either matched control belongs to DLP-E02.

## Recovering the differential of a height

Use a smooth symplectic four-dimensional patch with smooth compatible \(J\) and Riemannian metric \(\widehat g\), normalized by \(\omega(v,w)=\widehat g(Jv,w)\) and oriented by \(\omega^2\). Set \(C\xi=-\xi\circ J\) for a real one-form \(\xi\), so \(d^c h=Cdh\). Let \(V_1,V_2\) be smooth local fields of type \((0,1)\) and put \(A=[V_1,V_2]^{1,0}\), \(X=\operatorname{Re} A\), \(Y=\operatorname{Im} A\), with \(A=X+iY\). If \(B=[V_1,V_2]^{0,1}\), then

\[
\begin{aligned}
(dd^c h)(V_1,V_2)
  &= i[V_1,V_2]h -(d^c h)(A+B) \\
  &= i(A+B)h+iAh-iBh=2iAh.
\end{aligned}
\]

For the convention \(N_J(U,V)=[JU,JV]-J[JU,V]-J[U,JV]-[U,V]\), its complex bilinear extension gives \(N_J(V_1,V_2)=-4A\). The mixed-type pairs give zero, and the \((1,0)\) pair gives the conjugate formula. Since \(\Lambda^{0,2}\) has complex rank one, the real Nijenhuis image where \(A\ne0\) is spanned by \(X,Y\). Using another smooth local pair spanning that image leaves the spans of brackets of lengths at most two and at most three unchanged. This follows from the product rule for brackets, whose terms differentiating the change-of-basis coefficients lie in the spans of lower lengths.

At a point satisfying the R02 rank hypothesis, set \(T=[X,Y]\) and choose \(S\) to be either \(X\) or \(Y\) so that \(X,Y,T,[S,T]\) form a frame. These are the possible independent directions through length three for two generators. Shrink to a coordinate ball \(U\) relatively compact in the smooth patch on which that fixed frame is invertible, and denote the dual coframe by \(\tau^1,\ldots,\tau^4\).

For each smooth real two-form \(\eta\) on \(U\), define

\[
\begin{aligned}
a_1(\eta)+i a_2(\eta)&=\eta(V_1,V_2)/(2i),\\
a_3(\eta)&=X a_2(\eta)-Y a_1(\eta),\\
a_4(\eta)&=S a_3(\eta)-T a_S(\eta),\\
Q\eta&=\sum_{j=1}^4 a_j(\eta)\tau^j,
\end{aligned}
\]

where \(a_S=a_1\) for \(S=X\) and \(a_S=a_2\) for \(S=Y\). The operator \(Q\) has real coefficients as an operator on the real bundles and order at most two. For \(\eta=dd^c h\) its four entries are \(Xh,Yh,Th,[S,T]h\), giving \(Q(dd^c h)=dh\) for every smooth real \(h\) on \(U\). For \(\eta=\omega\) its entries are zero because \(\omega\) has type \((1,1)\) throughout \(U\).

## A compactly supported test

On real two-forms let \(L=I-dCQ\). The two operator identities give \(L(dd^c h)=0\) and \(L\omega=\omega\). Fix any \(\rho\in C_c^\infty(U)\) with \(\rho\ge0\) and \(\rho\not\equiv0\), and put

\[
\varphi=\rho\omega,\qquad G=d^*L^*\varphi,\qquad
L^*=I-Q^*C^*d^*,\qquad C^*=-C.
\]

These formal adjoints use \(\widehat g\) and \(dV_{\widehat g}\). The sign of \(C^*\) follows from its orthogonality and \(C^2=-I\). The derivatives in \(L^*\) and \(d^*\) preserve compact support. In particular \(G\) is smooth and supported in \(\operatorname{supp}\rho\). It may involve up to four derivatives of \(\varphi\).

Take any smooth real function \(h\) and any smooth real one-form \(\beta\) on \(U\) with \(d\beta=\omega\), and put \(e=\beta-d^c h\). Compact support removes the boundary terms in both integrations by parts.

\[
\int_U \langle e,G\rangle\,dV_{\widehat g}
 =\int_U\langle L(de),\varphi\rangle\,dV_{\widehat g}
 =\int_U\rho|\omega|_{\widehat g}^{2}\,dV_{\widehat g}
 =2\int_U\rho\,dV_{\widehat g}.
\]

Here \(|\omega|_{\widehat g}^2=2\) in a real orthonormal unitary frame. The prescribed primitive with \(h=0\) realizes the positive pairing and proves \(G\not\equiv0\). On the fixed compact set \(K=\operatorname{supp}G\Subset U\), the identity gives

\[
\|\beta-d^c h\|_{C^0(K,\widehat g)}\ \ge\
c_\rho=\frac{2\int_U\rho\,dV_{\widehat g}}{\int_U|G|_{\widehat g}\,dV_{\widehat g}}>0.
\]

The same constant works for every height and every primitive of the fixed two-form on \(U\), including all exact gauges of the prescribed primitive. The derivatives fall on the fixed test, so no bounds on derivatives of the candidate height or primitive enter this uniform separation. The constant depends on the patch and its smooth geometric data and on the test. If the bracket rank is known only at a single interior point, continuity already gives an open neighborhood for the construction. An ambient neighborhood is required for the derivatives and the integrations by parts.

## Consequence for the mixed equation

For a smooth mixed solution \(D_\alpha(s,\chi)=0\) with \(s\) nowhere zero on \(U\), take \(s=e^{-h+i\theta}\) using a phase lift on the coordinate ball. With \(d\alpha=\omega\), the form \(\beta=\alpha-d\theta\) has \(d\beta=\omega\). The scalar term of the mixed equation satisfies

\[
\bar\partial_{J,\alpha}s/s
=-\bar\partial_J h-i\beta^{0,1}
=-i e^{0,1}.
\]

Thus \(\bar\partial_{J,\alpha}^{\,*}\chi=i s e^{0,1}\). For the complex norm induced by \(\widehat g\), \(|e|^2=2|e^{0,1}|^2\) because \(e\) is real. Hence

\[
\sup_K\frac{|\bar\partial_{J,\alpha}^{\,*}\chi|}{|s|}\ \ge\ \frac{c_\rho}{\sqrt2}.
\]

Any mixed solution in this class must incur this cost somewhere on \(K\). For example, the sufficient pointwise descent estimate \(|e|<|\nabla h|\) on \(K\) requires \(\sup_K|\nabla h|>c_\rho\). The test pairs \(e\) with the fixed form \(G\). A signed estimate for \(e(J\nabla h)\) in \(dh(U)=-|\nabla h|^2-e(J\nabla h)\), or for the boundary trace \(\beta(K_H)\) on a characteristic field \(K_H\), requires additional information. The replay establishes a conditional local uniform separation, with the matched-control rank and any signed boundary or trajectory conclusion left for their respective tests.
