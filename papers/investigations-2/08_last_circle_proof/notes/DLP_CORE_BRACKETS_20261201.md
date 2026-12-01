# DLP-E01b · A bracket obstruction for the polar almost complex structure

1 December 2026, for Edward B. Baker III with OpenAI Codex assistance. Base `6945e9e9c890`. The bounded packet requested GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. Inputs are the [frozen request](../research-progress/handoffs/DLP_R01_REQUEST_20261201.md) (`ff42afbf4ef3`) and its [marked Gerig pair][pair] (`e6edd1af3b87`). The calculation uses one rational point, two sections of the real Nijenhuis image and brackets through length three.

The Nijenhuis image of the specified Euclidean-polar structure has growth \((2,3,4)\) on an open dense subset of the unmodified core. Each of the two actual collars contains an open patch in that subset. Thus neither whole collar supports a smooth real height with \(dd^c_J h=\Omega\), where \(\Omega\) is the prescribed physical two-form. In particular, the positive-action sphere also excludes the nowhere-zero pure scalar spinor for this choice of \(J\).

## The unmodified core and its polynomial fields

Use the Riemannian Euclidean reference metric and complex orientation in the scaled coordinates \(Z=x+iy\) and \(W=u+iv\). Put \(Q=|Z|^2+|W|^2\). The actual matching term \(d(b(Q)\alpha_0)\) is identically zero for \(Q<2\), by the frozen cutoff. After dividing out the positive physical factor \(P=\kappa\epsilon^2\), the two-form there is
\[
 \omega_G=f(dx\wedge dy+du\wedge dv)
            +r(dx\wedge du-dy\wedge dv)-s(dx\wedge dv+dy\wedge du),
\]
with
\[
 f=x^2+y^2-u^2-v^2-1,\qquad r=-(\lambda+x)v-yu,\qquad s=(\lambda-x)u+yv,\qquad \lambda=2^{80}.
\]
Here \(r+is=i(\lambda W-\bar Z\bar W)\). The core and the extent of its unchanged plateau follow from the defining birth form and first matching. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, (2.2), (2.5)–(2.7)](https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3) · [Marked input][pair]

Let \(e_i\) be the four coordinate fields, indexed \(0,1,2,3\). The convention \(\langle Ae_j,e_i\rangle=\omega_G(e_j,e_i)\) gives
\[
 A=\begin{pmatrix}0&-f&-r&s\\ f&0&s&r\\r&-s&0&-f\\-s&-r&f&0\end{pmatrix},
 \qquad S=f^2+r^2+s^2,\qquad -A^2=S I.
\]
Then \(J=A/\sqrt S\) on the open core \(U=\{Q<2,S>0\}\), and the physical compatible metric is \(P\sqrt S\) times Euclidean. The only excluded set in \(Q<2\) is \(W=0, |Z|=1\): if \(r+is=0\) and \(W\ne0\), then \(|Z|=\lambda\), which is outside this ball. The core is connected. Points with \(W\ne0\) can first move \(Z\) to zero along a line, then move in the punctured \(W\)-disk. Allowed points with \(W=0\) can first move a short distance in the \(W\) direction.

Use the sign convention
\[
 N_J(X,Y)=[JX,JY]-J[JX,Y]-J[X,JY]-[X,Y],
 \qquad [X,Y]=DY\,X-DX\,Y.
\]
Write \(B_k=2S\partial_k A-(\partial_k S)A\), so \(\partial_k J=B_k/(2S^{3/2})\). For coordinate fields the product rule gives the components of the polynomial vector field \(V_{ij}=2S^2N_J(e_i,e_j)\):
\[
 (V_{ij})_l=\sum_{k=0}^3\left(
 A_{ki}(B_k)_{lj}-A_{kj}(B_k)_{li}
 +A_{lk}\big((B_j)_{ki}-(B_i)_{kj}\big)
 \right).
\]
This expression extends polynomially to the whole coordinate space. On \(U\), \(N_J(JX,Y)=-JN_J(X,Y)\) and \(N_J\) is alternating, so the image is \(J\)-invariant and has real rank at most two. Indeed, evaluate on a frame \((X,JX,Y,JY)\). Every value is a real linear combination of \(N_J(X,Y)\) and \(JN_J(X,Y)\).

## One exact bracket determinant

Take \(V=V_{01}\), \(W_1=V_{02}\), and \(D=\det(V,W_1,[V,W_1],[V,[V,W_1]])\). At \(p=(0,0,1,0)\), \(Q=1\) and \(S=4+\lambda^2\). The [checker](../numerics/dlp_core_brackets.py) computes integer jets at that point and yields, modulo \(101\),
\[
 \begin{pmatrix}
 0&23&0&43\\
 29&0&55&0\\
 0&64&0&99\\
 68&0&89&0
 \end{pmatrix},\qquad D(p)=75\pmod {101}.
\]
The prime is good since \(\lambda=84\), \(S=91\) and \(2S^2=99\) modulo \(101\). No square root occurs in the polynomial formulas. To reproduce the computation, expand about \(p\), retain through cubic order for \(S\), and take first derivatives to form the second jets of \(V_{ij}\). For any two such fields the bracket has components \(\sum_k(V_k\partial_k (W_1)_l-(W_1)_k\partial_k V_l)\). Retain the first jet of the first bracket for the next bracket, then take constant terms and form the determinant. The four columns are independent on \(\{D\ne0\}\cap U\). There \(V,W_1\) are a local frame for the real Nijenhuis image. The first bracket increases its rank to three, since brackets between smooth combinations of two frame fields add only their one bracket modulo the frame. The displayed length-three bracket increases the rank to four.

## Where the actual collars meet the obstruction

Since \(D\) is a polynomial nonzero at \(p\), its zero set has empty interior. It follows that the full-rank locus meets every nonempty ambient-open part of \(U\). With the marked positive displacement \(d\), write the actual sphere radii as \(\rho_\pm=\sqrt{2+h_\pm}\). The frozen bounds give \(0\le h_\pm<2d^2\) and \(0<d<1/256\). On either sphere consider its point \(Z=0, W=d-\rho_\pm\). It lies in \(U\), since \(W\ne0\) and
\[
 Q=2+h_\pm+d^2-2d\rho_\pm<2+3d^2-2\sqrt2\,d<2.
\]
The inequality persists in an ambient neighborhood. Each ordinary collar of the full boundary, including a one-sided open exterior collar, contains a nonempty open subset of that neighborhood in \(U\). Thus each contains an open patch of growth \((2,3,4)\). The argument uses the actual zero plateau and requires only the smooth matching on the rest of the collar. [Frozen displacement and sphere definitions][pair]

## Consequence for the scalar equation

For \(d^c_J h=-dh\circ J\), direct expansion gives
\[
 (dd^c_J h)(JX,JY)-(dd^c_J h)(X,Y)=dh(JN_J(X,Y)).
\]
If \(dd^c_J h=\Omega\), the left side vanishes because the compatible two-form has type \((1,1)\). Thus \(dh\) kills the real Nijenhuis image, including \(V,W_1\). A height annihilated by two vector fields is annihilated by their bracket, and this argument applies again to the third-order bracket on the patch. There \(dh=0\), so \(dd^c_J h=0\), in contradiction with the symplectic form \(\Omega=P\omega_G\).

On any patch where a pure scalar solution of \(\bar\partial_{J,\alpha}s=0\) is nonzero, write \(s=e^{-h+i\theta}\) locally. The real equation is \(\alpha-d\theta=d^c_J h\) and hence \(dd^c_J h=\Omega\). The calculation forces such a scalar component to vanish on the full-rank patch, and by continuity on the collar's entire open-core overlap. This rules out the prescribed nowhere-zero ansatz and any proposed extension satisfying it through either collar. The obstruction concerns the fixed \(J\) on these open regions. [Scalar equation and conventions][dirac]

[pair]: TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
[dirac]: ../brainstorm/notes/DIRAC_EQUATIONS_FOR_THE_LIOUVILLE_PRIMITIVE_20261201.md
