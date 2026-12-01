# QAF-E05 · Full second-cap cutoff and signed flux

1 December 2026, America/New_York. For Edward B. Baker III with OpenAI
Codex assistance. The frozen E request designates GPT-6.2 Sol/ultra.
The serving variant and effort are unavailable to the executing helper.
Geometry baseline **ec84b4dcc674** and the issued E04 and E05 rev. 1
packets. Exact calculation in the smooth oriented marked minus sphere
with the unchanged second attachment, its original signed collar, and
the prescribed real primitive. [Request](REQUEST_E05_FULL_CUTOFF_20261201.md)
· [Incoming trace](REQUEST_E04_SECOND_SEAM_20261201.md)
· [Framing and signs](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)
· [Original paths, flat step and restored cradle](../../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

## Flux for this complete trace

Use raw inverted coordinates \(x\) with
\[
 \beta=(dx^1\wedge dx^2-dx^3\wedge dx^4)/\sqrt2,\qquad
 \lambda=\tfrac12\iota_{E_x}\beta,\qquad
 \beta^2=-dx^{1234}.
\]
At the seam and on the restored cradle \(B=S^1\times D^3\), let \(t\)
have period one, \(\theta=2\pi t\), \(w\in D^3\), and
\[
 q=c_2(t)+\epsilon(w_1,w_2),\qquad
 \phi=2\pi/3+\epsilon w_3,\qquad
 y=(q,\phi\cos\theta,\phi\sin\theta),\qquad
 \epsilon=1/16,\quad \rho=|y|.
\]
The prescribed \(A_e\) at the seam is the restriction of
\(A_B=(y/\rho^2)^*\lambda\). On all of \(B\), \(\phi>1\), so this is a
smooth periodic primitive including \(w=0\). The determinant of the
inversion in the raw coordinates is \(-\rho^{-8}\). Differentiating
\(y\) gives
\[
 dy^{1234}=dq_1\wedge dq_2\wedge\phi\,d\phi\wedge d\theta
 =2\pi\epsilon^3\phi\,(-dt\wedge dw_1\wedge dw_2\wedge dw_3).
\]
The \(c'_2(t)dt\) terms disappear in this determinant. The positive
cradle orientation is \(-dt\wedge d^3w\). Where \(w=un\) this equals
\(u^2ds\wedge dt\wedge dS\), with \(u=1+s\) and \(dS\) the outward
unit-sphere area. The outward orientation at \(u=1\) is
\(+dt\wedge dS\), identical to the outward orientation of the native
cap there. The original identity on \((t,n)\) therefore identifies the
traces with that same sign. Stokes gives the exact flux expression
\[
 \int_{\partial C_2} A_e\wedge dA_e
 =\int_B dA_B\wedge dA_B
 =2\pi\epsilon^3\int_B \phi\rho^{-8}\,(-dt\wedge d^3w)>0 .
\]
For an explicit bound, \(|c_2(t)|\le2\) by the frozen radius-one loop
formulas. Thus \(|q|\le33/16<9/4\), and \(3<\pi<4\) gives
\(1<\phi<11/4\). It follows that \(\rho^2<(9/4)^2+(11/4)^2<16\).
With \(\int_B(-dt\wedge d^3w)=4\pi/3>4\), the flux is strictly
greater than \(24/(16^3 4^8)=3/2^{25}\) for this normalization.
The volume calculation takes place on the restored cradle. It
establishes the necessary outgoing trace inequality for the native
cap.

Any smooth global primitive on the cap gives zero period of its
curvature on the belt \(Q_2=\{a=b=0\}\times S^2\) by exactness.
Likewise \(A_e\) is a genuine periodic one-form on the full collar,
so \(\int_{\{s,t\}\times S^2}dA_e=0\) on every seam section. Under the
original attachment, a section at fixed disk angle on the cap is
homologous to the belt by the radial segment times \(S^2\). The trial
below is a global smooth primitive, hence its period on both types of
section vanishes as well.

## Cap map and all cutoff terms

Write \(k=2+a\) on the genuine Cartesian disk. The specified map
\(J_-((a,b),n)=(kn,-b)\) is smooth at the center and is an embedding:
from the image recover \(a=|x_{1:3}|-2,\ b=-x_4,\ n=x_{1:3}/|x_{1:3}|\),
where \(k\ge1\). Euclidean polar coordinates in the first three raw
components give
\[
 J_-^*dx^{1234}=-k^2\,da\wedge db\wedge dS,\qquad
 (dA_c)^2=k^2\,da\wedge db\wedge dS>0 .
\]
Here \(A_c=J_-^*\lambda\), \(da\wedge db\wedge dS\) is the physical
orientation, and the radial factor remains regular at \(a=b=0\).

On the signed band use \(a=u\cos\theta\), \(b=u\sin\theta\) and the
same \(q,\phi\) as above with \(w=un\). In particular,
\[
 \begin{aligned}
 dq_j&=c'_{2,j}(t)dt+\epsilon(n_jds+u\,dn_j),\quad j=1,2,\\
 d\phi&=\epsilon(n_3ds+u\,dn_3),\qquad
 da=\cos\theta\,ds-u\sin\theta\,d\theta,\qquad
 db=\sin\theta\,ds+u\cos\theta\,d\theta .
 \end{aligned}
\]
Define the real forms
\[
 \begin{aligned}
 P_e&=q_1dq_2-q_2dq_1-\phi^2d\theta,&
 K_e&=q_1dq_1+q_2dq_2+\phi\,d\phi,\\
 P_c&=k^2(n_1dn_2-n_2dn_1)+kn_3\,db-b\,d(kn_3).
 \end{aligned}
\]
Then \(A_e=\rho^{-4}P_e/(2\sqrt2)\) and \(A_c=P_c/(2\sqrt2)\).
For \(A_e\), the terms differentiating the inversion's scalar cancel
in the alternating radial primitive. The full curvature of the frozen
trial \(A=(1-\chi)A_c+\chi A_e\) on the band is
\[
 \begin{aligned}
 \sqrt2\,dA={}&(1-\chi)
   \big[d(kn_1)\wedge d(kn_2)+d(kn_3)\wedge db\big]\\
 &+\chi\big[\rho^{-4}(dq_1\wedge dq_2-\phi\,d\phi\wedge d\theta)
                    -2\rho^{-6} K_e\wedge P_e\big]\\
 &+\frac{\chi'}2 ds\wedge(\rho^{-4}P_e-P_c).
 \end{aligned}
\]
The forms use the physical functions \(n_j\) and their differentials
on the entire sphere. Changing a longitude lift adds a constant
multiple of \(2\pi\) to \(\theta\) and preserves \(d\theta\) and all
trigonometric factors. The original \(c_2\) and its derivatives agree
at all slot joins by flatness. The constant branches of \(\chi\) join
smoothly at their endpoints, so \(A\) reduces to the smooth Cartesian
\(A_c\) near the disk center and to the incoming \(A_e\) at the seam and
outside it. This uses \(f=0\) throughout.

## Complete matrix at the witness

At \(s=-1/64,\ t=0,\ n=e_3\), put \(u=63/64\), \(k=2+u\),
\(\phi=2\pi/3+\epsilon u\), and take local positive sphere coordinates
\((p_1,p_2)=(n_1,n_2)\). Then \(dn_3=0\), \(dS=dp_1\wedge dp_2\),
and the slot join gives \(c_2=c_2'=0\). Here
\(a=u,\ b=0,\ q=0,\ \rho=\phi\),
\[
 dq_j=\epsilon u\,dp_j,\quad d\phi=\epsilon ds,\quad
 da=ds,\quad db=u\,d\theta,\quad
 K_e=\phi\epsilon ds,\quad P_e=-\phi^2d\theta,\quad P_c=ku\,d\theta .
\]
Consequently the unmixed curvatures and the primitive difference are
\[
 \begin{aligned}
 \sqrt2\,dA_e&=\epsilon\phi^{-3}ds\wedge d\theta+
             (\epsilon u)^2\phi^{-4}dp_1\wedge dp_2,\\
 \sqrt2\,dA_c&=u\,ds\wedge d\theta+k^2dp_1\wedge dp_2,\\
 2\sqrt2\,(A_e-A_c)&=-(\phi^{-2}+ku)d\theta .
 \end{aligned}
\]
At this midpoint \(\chi=1/2\). For \(H(v)=j(v)/(j(v)+j(1-v))\),
\(H'(v)=H(v)(1-H(v))(v^{-2}+(1-v)^{-2})\) on \(0<v<1\).
Thus \(H'(1/2)=2\) and \(\chi'=64\). In order
\((s,\theta,p_1,p_2)\), the antisymmetric matrix with entries
\(dA(\partial_i,\partial_j)\) is
\[
 \frac1{\sqrt2}
 \begin{pmatrix}
 0&\mathcal L&0&0\\
 -\mathcal L&0&0&0\\
 0&0&0&\mathcal T\\
 0&0&-\mathcal T&0
 \end{pmatrix},\qquad
 \begin{aligned}
 \mathcal L&=\frac{u+\epsilon\phi^{-3}}2-32(\phi^{-2}+ku),\\
 \mathcal T&=\frac{k^2+(\epsilon u)^2\phi^{-4}}2 .
 \end{aligned}
\]
The four disk–sphere components vanish there. In the original order
\((s,t,p_1,p_2)\), the only changed upper-triangular entry is
\(2\pi\mathcal L/\sqrt2\). Since \(\phi>2\), \(u<1\), and
\(\epsilon=1/16\), the first term in \(\mathcal L\) is below 1.
Also \(ku>1\) since \(k>2,\ u>1/2\). Hence
\(\mathcal L<-31\) and \(\mathcal T>0\). The exact square at the witness
is
\[
 (dA)^2=2\pi\mathcal L\mathcal T\,
                 ds\wedge dt\wedge dp_1\wedge dp_2<0
\]
relative to the positive collar density. By smoothness the negative
sign persists on an open neighborhood of the witness. A positive
flux, zero belt periods, and positive unmixed fields are compatible
with this failure of the specified cutoff: its last term reverses
the disk coefficient at the witness. This calculation rules out the
single frozen trial with its specified chart, cutoff and primitive
gauge. The existence of a different exact positive native cap with
this trace is a separate question.
