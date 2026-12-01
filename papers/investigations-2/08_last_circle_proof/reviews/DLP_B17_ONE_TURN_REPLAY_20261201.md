# An interior one-turn orbit on the folded radial band

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent non-author check DLP-E61 on base `7c644bae2097`. The packet specifies Sol 6.2/ultra. Actual serving variant and effort are unavailable. Inputs are the [one-turn request](../research-progress/handoffs/DLP_R29_ONE_TURN_CHECK_20261201.md) (`910004f3ebf3`), the [radial band request](../research-progress/handoffs/DLP_R29_RADIAL_BAND_20261201.md) (`27252a542837`), the [frozen geometry of the displaced band](../research-progress/handoffs/DLP_R28_ANNULAR_TWIST_20261201.md) (`7f694ea04f68`), and the [original R26 fold](../research-progress/handoffs/DLP_R26_SECOND_FACE_20261201.md) (`feaa456f0605`). Parenthetical identifiers are SHA-256 prefixes for the request files. This is a direct calculation for the prescribed smooth oriented Riemannian boundary trace and metric.

Every prescribed two-edge radial band with positive width contains an interior one-turn orbit of strictly negative outward action. The action is strictly below \(C+2\pi(I_+-I_-)\). The orbit carries an invariant probability on the full marked boundary. Its density in physical time is smooth and positive along the embedded circle, and the probability is singular with respect to the three-dimensional boundary volume.

## Rotation and circulation on the actual band

On the undriven annulus the pre-fold height is
\[
 F_k=p_*+\tfrac\omega2 |u|^2+k(s,I),\qquad
 u=R_{\omega s}y,\qquad I=|y-d|^2/2,\qquad \omega=-2\mu/\delta^2.
\]
Write \(y=d+\sqrt{2I}(\cos\theta,\sin\theta)\). The nondegenerate compact band has \(0<I_-<I_+\), and \(k\) is smooth, \(\ell\)-periodic in material \(s\), and zero at each edge for the whole turn. The resonance \(R_{\omega\ell}=-\mathrm{Id}\) cancels the old deck map \(u\mapsto-u\). Thus \(y\) has the ordinary periodic seam and a characteristic closes after one material turn exactly when its rotating angle has changed by an integer multiple of \(2\pi\).

Use the physical chart primitive \((a-L)dt+\lambda(v)\), where \(a=P/\ell\), \(\lambda(v)=\det(v,dv)/2\), \(L=F_k+g-\det(q',u)\), \(v=u+q\), and \(t=s+B(L)\). The chart primitive has the original longitude period. Substituting the fold gives
\[
 (a-F_k-g+\tfrac12\det(q,q'))ds+\lambda(u)
   +d\bigl(\tfrac12\det(q,u)+C_B(L)\bigr),
 \qquad C_B'(L)=(a-L)B'(L).
\]
Here \(\det(q,u)\) is seam-periodic because both factors are antiperiodic. Rotation contributes \(\tfrac\omega2|y|^2ds\) to \(\lambda(u)\), which cancels the quadratic part of the height. The displacement contributes the exact term \(\tfrac12 d\det(d,y-d)\) to \(\lambda(y)=I\,d\theta+\tfrac12d\det(d,y-d)\). In particular the off-center contribution has zero period on a closed orbit regardless of the angular winding. The resulting pullback is
\[
 (a-p_*-k-g+\tfrac12\det(q,q'))ds+I\,d\theta+d\Psi
\]
with \(\Psi\) single-valued on the band. Its derivative is \(dI\wedge d\theta+k_I\,ds\wedge dI\). Thus the characteristic field normalized to unit increasing material speed is \(X=\partial_s+k_I\partial_\theta\). If \(D>0\) is the actual folded volume density in \(|ds\,dI\,d\theta|\), the signed outward volume is \(-D\,ds\wedge dI\wedge d\theta\), so the outward field is \(K=-X/D\). The physical time from \(s=\ell\) to \(s=0\) is \(T=\int_0^\ell D(s,I,\theta(s))\,ds>0\). The volume density is smooth and positive through any reversal of the physical base projection. [R26 sign, clock and primitive data](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md#transported-trace-and-physical-clock)

Set \(H(I)=\int_0^\ell k(s,I)\,ds\). The angular increment is \(H'(I)\) in increasing \(s\) and \(-H'(I)\) in the outward direction. If \(H'(I)=2\pi n\) for \(n\in\mathbb Z\), the closed orbit therefore has action
\[
 A(I)=C+H(I)-I H'(I),\qquad
 C=\ell(9p_*/8-a)+\pi\delta^2.
\]
The scalar shift contributes \(\int_0^\ell g\,ds=\ell p_*/8\), and the transverse path contributes \(-\frac12\int_0^\ell\det(q,q'),ds=\pi\delta^2\). Exact terms cancel at the identified endpoints. This cancellation also applies to any difference of two primitives on the full marked three-sphere by \(H^1(S^3;\mathbb R)=0\). [R26 transverse path and period](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md#signed-rates-and-both-traversals)

## Interior return and section area bound

The edge heights give \(H(I_-)=H(I_+)=0\), so the mean derivative is zero. Let \(M=\max_{[I_-,I_+]} H'\). If \(M=0\), continuity and the zero mean give \(H'=H=0\) throughout. Every interior radius then has a one-turn return of action \(C\). Zero angular winding counts as a one-turn orbit in material longitude and is necessary to cover this case.

If \(M>0\), set
\[
 m=2\pi\bigl(\lceil M/(2\pi)\rceil-1\bigr),\qquad
 0\le m<M,\qquad 0<M-m\le2\pi.
\]
This choice uses the preceding multiple when \(M\) itself is a multiple of \(2\pi\). The zero mean gives some negative derivative. By continuity there is an interior point with \(H'<m\) near any negative value, and there is an interior point with \(H'>m\) near any maximum, even one attained at an edge. The intermediate value theorem gives \(I_\circ\in(I_-,I_+)\) with \(H'(I_\circ)=m\). Integrating from the inner edge, where \(H=0\), gives
\[
 A(I_\circ)-C=H(I_\circ)-mI_\circ
 \le (M-m)(I_\circ-I_-)-m I_-
 <2\pi(I_+-I_-).
\]
The last inequality uses \(m\ge0\), \(I_->0\) and the strict interior location. The same strict bound holds when \(M=0\) because the band has positive width.

On an actual material section, the trace restricts to \(dI\wedge d\theta\), even when physical \(t\) varies along the section under the shear. Its band area is exactly \(2\pi(I_+-I_-)\). The band's coordinate domain lies in the original R26 tracked transverse disk of radius \(R=\delta/2\), giving the upper bound \(\pi\delta^2/4\) even if the embedding elsewhere has changed. With \(\pi\delta^2/\ell\le p_*/2\) at the prescribed resonance and \(p_*\le a/128\),
\[
 C+2\pi(I_+-I_-)
 \le \ell(9p_*/8-a)+\tfrac54\pi\delta^2
 \le \ell(7p_*/4-a)<0.
\]

## Boundary measure and scope

Each launch angle at the selected radius yields an embedded smooth periodic characteristic. The material longitude is strictly monotone along its lift and first returns modulo \(\ell\) after the full turn, so that period covers the circle once. The actual marking sends it into the full boundary by the assumed embedding. Push forward \(D(s,I_\circ,\theta(s))|ds|/T\) on this orbit to the full boundary. It is normalized positive physical time and hence invariant there, with mean \(A(I_\circ)/T<0\) for every primitive of the boundary trace. The single orbit already obstructs a positive primitive on this boundary. The claim applies to the prescribed smooth radial trace with both fixed edge heights, original longitude period and outward clock, and the stated containment in the R26 track. General nonradial changes, loss of the material section structure and existence of an enclosing ball for the native pole are outside this calculation.
