# SP4-TAM-E23 · Vanishing of the cubic distributional limit

2 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. The actual serving variant and effort are unavailable.
Input is the [R07 pre-execution freeze](../research-progress/REGISTER.md#r07--2-december-2026--pre-execution-endpoint-contest)
on checkout `44c03691`, with the working register SHA-256
`be67838623b6f632cb725bc84676ea888c7cebb6bda3524b85fee30fad093dfc`
at intake. Evidence is an independent paper derivation of the frozen E23
assertion. The distributional and monotonicity steps are proved below.

## Statement

Let \(J\) be a smooth almost complex structure on a coordinate ball about
\(0\in\mathbb R^4\). Let \(F\) be a smooth real two-form on the punctured
ball with \(dF=0\), \(F(v,Jv)>0\) for every nonzero real \(v\), and
\(|F(x)|\le C|x|^{-3}\) near zero. Then
\[
  F_t(x)=t^3 F(tx)=t\,\delta_t^*F(x)
   \longrightarrow 0
   \quad\text{in }\mathcal D'(\mathbb R^4;\Lambda^2),
  \qquad t\downarrow0,
\]
where the first formula acts on coefficients and \(\delta_t(x)=tx\).
Every compact test support lies in the rescaled ball for sufficiently small
\(t\). Use a fixed linear choice of coordinates making \(J(0)=J_0\) the
standard structure and use the standard Euclidean metric, its complex
orientation, and \(\omega_0=\sum_{j=1}^2 dx_j\wedge dy_j\). Fixed linear
coordinate changes preserve the cubic bound up to a constant.

## The residue at the puncture

Write \(F\) for the locally integrable coefficient extension across zero.
The bound gives \(\int_{B_a}|F|\le C_1a\). Choose a smooth radial cutoff
\(\chi_\varepsilon\), zero on \(B_\varepsilon\) and one outside
\(B_{2\varepsilon}\), with \(|d\chi_\varepsilon|\le C_2/\varepsilon\).
For any compactly supported smooth one-form \(\eta\), Stokes gives
\[
 \langle dF,\eta\rangle
   =\lim_{\varepsilon\downarrow0}\int d\chi_\varepsilon\wedge F\wedge\eta .
\]
Replacing \(\eta\) on the shell by its constant value \(\eta(0)\) changes
the integral by \(O(\varepsilon)\), by the shell mass bound and the first
derivative bound of \(\eta\). Therefore \(dF\) depends only on the test
value at zero and has the form \(\delta_0\gamma\) for a constant real
three-form \(\gamma\). Distributional \(d^2=0\) gives
\[
 \sum_{j=1}^4 (\partial_{u_j}\delta_0)\,du_j\wedge\gamma=0
\]
in real coordinates \(u_1,\ldots,u_4\). Testing independent first jets
gives \(du_j\wedge\gamma=0\) for all \(j\), hence \(\gamma=0\).
Thus the original coefficient extension and its rescalings are closed on
their full domains.

## Whole-space limits and the flat trace

On the rescaled domains \(|F_t(x)|\le C|x|^{-3}\). Along every sequence
\(t\downarrow0\) one can pass to a subsequence by weak-* compactness of the
bounded functions \(|x|^3F_t(x)\) in \(L^\infty(|x|^{-3}dx)\), extending
them by zero outside the expanding domains for this compactness step.
The weighted measure is locally finite and has separable \(L^1\).
The limit defines a real form \(T\) with \(|T(x)|\le C|x|^{-3}\) almost
everywhere on all of \(\mathbb R^4\). This convergence is distributional,
and \(dT=0\) since every compact test is eventually inside the rescaled
domain. On every such support, for each constant vector \(v\),
\[
 F_t(v,J_0v)\ge -C_3t |x|^{-2}|v|^2
\]
by smoothness of \(J\) and taming by \(F_t\) for \(J(tx)\).
The error tends to zero in local \(L^1\). Applying nonnegative test
functions and then taking a countable dense set of constant vectors gives
\(T(v,J_0v)\ge0\) for all \(v\) almost everywhere. Equivalently its
real \((1,1)\) component is positive semidefinite.

Take \(T_\varepsilon=\rho_\varepsilon*T\), with a nonnegative smooth
compactly supported mollifier on \(\mathbb R^4\). The convolution is
closed and has positive semidefinite \((1,1)\) component. Put \(s=|x|^2\)
and \(d^cf=-df\circ J_0\), so \(dd^cs=4\omega_0\). With the outward
boundary orientation, Stokes yields for \(R>0\)
\[
 \frac{m_\varepsilon(R)}{R^2}
 =\frac14\int_{S_R} T_\varepsilon\wedge d^c\log s,
 \qquad m_\varepsilon(R)=\int_{B_R} T_\varepsilon\wedge\omega_0 .
\]
For \(0<a<b\) the difference between the ratios at \(b\) and \(a\)
is \(\tfrac14\int_{B_b\setminus B_a}T_\varepsilon\wedge dd^c\log s\).
The Hessian in this formula is semipositive because
\[
 dd^c\log s(v,J_0v)
 =\frac{4}{s^2}\big(s|v|^2-\langle x,v\rangle^2
                   -\langle J_0x,v\rangle^2\big)\ge0 .
\]
The wedge product with \(dd^c\log s\) depends only on the \((1,1)\)
component of \(T_\varepsilon\) and is nonnegative. Indeed, diagonalize
that component in a unitary frame and multiply each nonnegative eigenvalue
by the complementary semipositive diagonal entry of \(dd^c\log s\).
The Stokes steps use closedness of the full form. In the mixed-type case
the separate \((1,1)\) component can have nonzero exterior derivative.

Local \(L^1\) convergence of the mollifiers passes the monotonicity to
\(m(R)/R^2\) for every pair of fixed positive radii, where
\(m(R)=\int_{B_R}T\wedge\omega_0\). Semipositivity and the global
cubic estimate give \(0\le m(R)\le C_4 R\), so the nonnegative,
nondecreasing function \(m(R)/R^2\) tends to zero at infinity.
Consequently \(m(R)=0\) for every \(R\). The positive semidefinite
\((1,1)\) part then vanishes almost everywhere, since its trace density
vanishes and its eigenvalues are nonnegative.

## The entire anti-invariant component

Now \(T\) and each \(T_\varepsilon\) are real forms of type
\((2,0)+(0,2)\). These are Euclidean self-dual in the chosen orientation,
as seen on the real and imaginary parts of \(dz_1\wedge dz_2\).
Hence the closed smooth form \(T_\varepsilon\) is also co-closed, so each
of its coefficients is harmonic on all of \(\mathbb R^4\).
Equivalently, in its \((2,1)\) derivative equation the remaining
\((2,0)\) coefficient is holomorphic on all of \(\mathbb C^2\).
For each fixed \(\varepsilon\), the cubic bound and compact support of the
kernel give \(|T_\varepsilon(x)|=O(|x|^{-3})\) at infinity. Applying the
maximum principle to each real harmonic coefficient and its negative
on expanding balls gives \(T_\varepsilon=0\). Local \(L^1\) convergence
gives \(T=0\). Every sequence of rescalings has a subsequence with this
same zero limit, so the entire family converges to zero in distributions.

## Controls and bearing

- The coefficient rescalings of \(d(|x|^{-2}dx_1)\) equal the same
  nonzero closed form for every \(t\). The \(\partial_{x_1},\partial_{y_1}\)
  evaluation is \(2y_1|x|^{-4}\) and changes sign. This checks the use
  of semipositivity in eliminating the trace.
- On a small standard ball, \(\omega_0+d(x_2^2dx_1)\) is smooth, closed
  and tames \(J_0\). Its \((1,1)\) projection has exterior derivative
  \(dx_2\wedge dy_2\wedge dy_1\). This checks the need to use the full
  form in Stokes.
- The puncture argument applies under the same local hypotheses on the
  spin of the Poincaré sphere and on the integral homology sphere with
  Higman's group. This is a local control. A global native marked member
  with the required puncture data remains the separate existence step.

E23 verifies the zero distributional limit in R07. Testing a smoothing
commutator against an arbitrary relative current and matching the fixed
collar belong to E24.
