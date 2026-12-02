# SP4-SHC-E07 · The first cap and its exterior collar · Return 1

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI
Codex assistance. The launcher configuration was GPT-6.2 Sol with ultra
reasoning effort. Independent serving variant, effort and tier telemetry are
unavailable. The repository input baseline is `63512a30ce677b86941a2eee5d5ac670618195cf`. The scope is
the smooth, oriented first cap and its specified collar in the original
marked presentation, with positive definite conformal data. The two results
below are exact calculations. [Issued request](REQUEST_E07_CAP.md) ·
[E04 freeze](REQUEST_E04_SEAM.md) · [E04 return](RETURN_E04_SEAM.md)

## Fixed exterior germ

Write \(p_N=(0,0,1)\), \(\epsilon=1/16\), \(\phi_1=\pi/3\),
\(r=1+s\), and \(\theta=2\pi t\). The exterior points in the signed collar are
\[
 (X,Y,\phi,\theta)
   =\bigl(c_1(t)+\epsilon r(p_1,p_2),\
          \phi_1+\epsilon r p_3,\ \theta\bigr)
\]
with the last component read modulo \(2\pi\). These are local charts on
the given exterior, including at repeated planar points of \(c_1\). On the
lift of the small north patch for all longitudes and \(1<r<1+\eta\), let
\(\theta\in\mathbb R\) and use this formula as a single developing map
\(D\) into the Euclidean chart of \(S^4\). Its induced conformal atlas is
the one from the raw exterior metric
\(g_{\rm raw}=dX^2+dY^2+d\phi^2+d\theta^2\). The inverse of the attaching chart
recovers \(t\) locally from longitude and then recovers \(r,p\) from the
three other coordinates. In particular \(D\) is a local diffeomorphism.
[CERT E06, cap map and signed collar](../../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications)

The deck generator \(t\mapsto t+1\) keeps \(X,Y,\phi\) unchanged since
\(c_1\) is periodic. Hence
\[
 D(t+1,r,p)=T\bigl(D(t,r,p)\bigr),\qquad
 T(X,Y,\phi,\theta)=(X,Y,\phi,\theta+2\pi).
\]
The holonomy of the positive longitude loop is conjugate to the nonidentity
Möbius transformation \(T\). Liouville's theorem gives Möbius transitions
for a smooth locally conformally flat structure in dimension four.
The developing map on the universal cover is unique up to postcomposition
by one Möbius transformation, and equivariance gives the holonomy.
Restricting such an atlas to an open subset restricts its holonomy by
composition with the induced fundamental-group map. This follows by
continuing the same local chart along loops in the subset.
[Schoen–Yau, Invent. Math. 92 (1988), §1, pp. 49–50, primary passage checked](https://math.jhu.edu/~js/Math646/schoen-yau.conformal.pdf#page=3)

Suppose a smooth conformally flat neighborhood contained the seam meridian
at \(p_N\), its cap disk \(D^2\times\{p_N\}\), and agreed with the raw germ.
By compactness of the seam meridian, a uniform short outward annulus at
\(p_N\) lies in that neighborhood. Choose \(r_0>1\) in this annulus and
the stipulated germ. The loop \(t\mapsto\Phi_1(t,r_0p_N)\) bounds the
union of the cap disk and this annulus. Its holonomy in the neighborhood
is the identity, in contradiction with \(T\). This excludes a conformally
flat extension keeping the prescribed germ all the way around the
meridian. The argument uses conformal developing holonomy and makes no
flatness assumption about the Obata connection of a general hypercomplex
structure.

## Flat data on the full cap with the exterior germ released

Use the original cap chart \((a,b,p)\), with \(a+ib=re^{i\theta}\), through
the whole cap and out to \(r=9/8\) by the signed collar continuation.
The oriented domain is the product of the standard \(a,b\) disk and the
outward-oriented unit two-sphere. Put
\[
 G(a,b,p)=((3+a)p,b)\in\mathbb R^3\times\mathbb R
\]
with the target oriented by \((x_1,x_2,x_3,y)\). For an oriented
orthonormal tangent pair \(v,w\) on \(S^2\), the columns for
\((\partial_a,\partial_b,v,w)\) are \((p,0),(0,1),((3+a)v,0),((3+a)w,0)\).
Moving the second column past both sphere columns gives even sign, so the
determinant is \((3+a)^2>0\). Thus the sign on \(b\) is positive.
On the entire domain \(3+a\ge15/8\). The inverse at \((\mathbf x,y)\) in the
image is
\[
 (a,b,p)=(|\mathbf x|-3,\ y,\ \mathbf x/|\mathbf x|).
\]
This proves injectivity and smooth invertibility, including at \(a=b=0\)
and at every sphere point. The formula involves no angular coordinate at
the disk center and is single-valued on the signed collar.

Pull back the Euclidean metric, the constant left \(i,j,k\) structures
in target order \(1,i,j,k\), and the flat target connection. The pulled-back
connection is flat, torsion-free and preserves the three individual
endomorphisms. Thus the triple is integrable, and the pulled-back metric is
positive with self-dual fundamental forms in the prescribed orientation.
The compatible metric throughout the cap and signed collar is
\[
 g_G=da^2+db^2+(3+a)^2g_{S^2}
     =dr^2+r^2\,d\theta^2+(3+r\cos\theta)^2g_{S^2},
\]
where the second expression is used for \(r>0\).
[Joyce, Math. Ann. 290 (1991), §2, pp. 324–325, primary passage checked](https://people.maths.ox.ac.uk/joyce/hqqq.pdf#page=2)

On the exterior side apply the actual inverse of \(\Phi_1\):
\[
 z=\epsilon^{-1}\bigl(X-c_1^X(t),\ Y-c_1^Y(t),\ \phi-\phi_1\bigr),
 \qquad t=\theta/(2\pi)\pmod{1},\qquad r=|z|,\quad p=z/r.
\]
The chart there is
\[
 G_E(X,Y,\phi,\theta)
   =\bigl((3+|z|\cos\theta)z/|z|,\ |z|\sin\theta\bigr),
\]
and its induced exterior metric is
\[
 (G_E)^*g_{\rm Euc}
   =dr^2+r^2\,d\theta^2+
     \frac{(3+r\cos\theta)^2}{r^2}\bigl(\langle dz,dz\rangle-dr^2\bigr).
\]
Here \(dz=\epsilon^{-1}(dX-(c_1^X)'(t)dt,\ dY-(c_1^Y)'(t)dt,\
d\phi)\). In the signed collar, substitution on either side gives the
same chart
\[
 (s,t,p)\longmapsto
 \bigl((3+(1+s)\cos(2\pi t))p,\ (1+s)\sin(2\pi t)\bigr).
\]
It agrees smoothly across \(s=0\), including normal derivatives, for
every \(t\) and every \(p\). This one chart develops the whole constructed
piece, so its conformal holonomy around the capped longitude is trivial.

The new exterior conformal germ differs from the raw one. For example,
along the north patch at \(t=0\) and \(1<r<9/8\), the old squared lengths of
\(\partial_r,\partial_\theta\) are \(\epsilon^2,1\), since \(c_1'(0)=0\).
The new ones are \(1,r^2\). The angular-to-radial ratios
\(\epsilon^{-2}\) and \(r^2\) differ. The gluing map, product marking and
cap framing are unchanged.
The construction reaches \(s=1/8\). Distant marked charts remain in their
original positions, and geometric data matching the constructed triple
on the rest of the exterior are still needed.

## Whole-sphere criterion and control outcomes

For a closed oriented smooth homotopy four-sphere \(M\) and a marked point
\(q\), the PHI criterion requires a smooth positive hypercomplex triple
on all of \(M\setminus\{q\}\) with a smooth positive definite representative
\(\bar g\) of its conformal class on the original closed \(M\).
Hyper-Hermitian integrability gives \(W^+=0\) on the puncture, hence on
\(M\) by continuity. Since \(\sigma(M)=0\), the closed signature formula
in Weyl-operator Hilbert–Schmidt norm gives \(W^-=0\). Thus \(M\) is
conformally flat. Simple connectivity gives a developing local
diffeomorphism \(M\to S^4\). Compactness makes it a surjective covering,
and simple connectivity of the target makes it a diffeomorphism.
Stereographic coordinates on the standard sphere with the round metric
as compactifying representative realize this criterion. In particular,
if the cap and its raw collar are contained in the puncture, the first
calculation obstructs satisfying the criterion while keeping that raw germ.
Agreement with the criterion on the full puncture for the released-germ
construction remains open.
[Dunajski, arXiv:math/9808137v1, §1, primary passage checked](https://arxiv.org/pdf/math/9808137#page=1) ·
[PHI end criterion and signature normalization](../../../../12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-overview/OVERVIEW.md#precise-equivalence)

- **Poincaré spin.** It is an integral homology four-sphere, so the
  same criterion would give a conformally flat closed metric. The compact
  simply connected universal cover would develop diffeomorphically to
  \(S^4\). Its degree \(120\) instead gives Euler characteristic \(240\),
  inconsistent with \(\chi(S^4)=2\).
- **Higman homology four-sphere.** It would likewise be conformally flat
  on the closed manifold. The finitely generated image of its fundamental
  group in \(PO(5,1)\) is linear and residually finite. Higman's group
  has no nontrivial finite quotient, so the image is trivial. The
  developing map would descend and make this compact manifold cover
  \(S^4\), contradicting its nontrivial fundamental group.
  [Control provenance and primary group-theorem references](RETURN_E04_SEAM.md#end-criterion-and-group-controls)

Each control admits the local flat cap model in an embedded coordinate
neighborhood. The whole-sphere obstructions apply independently of that
local construction. The exact endpoint of the successful alternative is
the far boundary of the first cap's exterior collar.
