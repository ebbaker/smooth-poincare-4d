# E77 · Independent replay of the nonradial disk-area sign

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author replay of the nonradial E77 supplement at input revision 726be8d23549. The frozen supplement has SHA-256 prefix e3968514c5f0 and requests GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. The reviewer authored the separate E72 calculation on R32 and shares that R26/R30 background. The replay is independent of E75 and uses the frozen E77 supplement and pre-R32 inputs. It applies to the fixed smooth oriented Riemannian one-circle preparation, exact real form \(\Omega=d\alpha\), original metric, primitive period, compact ball and prescribed embedded graph comparison. [Frozen E77 supplement](../research-progress/handoffs/DLP_R33_PINNED_RADIUS_20261201.md) · [R26 transport, orientation and metric](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md) · [R30 primitive and Hamiltonian endpoints](../notes/DLP_B17_ATTACHMENT_ACTION_20261201.md) · [R30 physical ribbon](DLP_B17_ATTACHMENT_GEOMETRY_REPLAY_20261201.md) · [Pre-R32 disk divergence calculation](../notes/DLP_B17_ANNULAR_TWIST_MEASURE_20261201.md#moving-wall-formula-for-a-transported-disk)

The full offset disk carries a strictly negative physical invariant area mean for every admitted smooth height, including a time-dependent nonradial one. The required time-and-area mean height for positivity is at least \(1011p_*/16\), while the graph plateau gives an upper bound below \(3p_*/2\). This discrepancy persists after measuring the moving wall and physical clock.

## Trace, signed action and invariant clock

Let \(D=\overline B(e,r_2)\) be the offset disk in rotating material coordinates \(y\), \(A=\pi r_2^2\), and \(D\subset\{|y|\le R_*\}\), with \(R_*<\delta\). The height \(H(s,y)\) includes every rotating-coordinate term above the resonant quadratic and vanishes on a common neighborhood of \(\partial D\). It preserves the stipulated central height and seam. Put \(u=R_{\omega s}y\), \(\omega=-2\mu/\delta^2\), \(\mu=p_*/4\), and \(a=P_{\rm period}/\ell\). The deck \(R_{\omega\ell}=-{\rm Id}\) makes \(y\) periodic. Let \(J\) be the counterclockwise quarter-turn and \([u,v]\) the planar determinant. Write the untransported and translated pre-shear heights as
\[
 F=p_*-\mu |u|^2/\delta^2+H(s,y),\qquad
 L=F+g-[q',u].
\]
The reference track is \(E=(s+B(L),L,V)\), \(V=u+q\), and the physical track is \(\widehat E=\Psi\circ E\) under the unchanged R30 compact Hamiltonian map. The mixed terms from \(dV_1\wedge dV_2\) cancel those from the linear term in \(L\), and the shear adds \(B'(L)dL\wedge dL=0\). The rotating planar area contributes \(ds\wedge d_y(\mu |y|^2/\delta^2)\), which cancels the quadratic height. Symplecticity of \(\Psi\) yields
\[
 \widehat E^*\Omega=dA_y+ds\wedge d_yH,\qquad
 X=\partial_s+J\nabla_yH,\qquad dA_y=dy_1\wedge dy_2 .
\]
Here \(dA_y\) denotes the area element, while \(A\) denotes the area of \(D\). The material wall is characteristic because \(J\nabla H=0\) in its collar. The complete transport preserves \(dA_y\) and carries \(D\) onto itself at each \(s\). This statement uses the entire disk; individual trajectories may mix angular and radial coordinates in its interior. The embedded material seam is a global transverse section of this torus. Its reference return in decreasing \(s\) is the area-preserving backward map \(Q\). The physical material section is its R30 image under the seam map. A first-hit statement on the extended common ribbon additionally uses its inherited intersection property; the invariant disk suspension already follows from the embedded material seam itself.

For \(z=y-e\), use \(\lambda(z)=[z,dz]/2\). In the R26 longitude class the primitive has the representative \((a-L)dt+\lambda(V)\). Define \(U_B'(L)=(a-L)B'(L)\), zero below the shear, and let \(\psi_{\rm loc}\) be the exact difference from the original primitive on the chart. For the generator \(\mathcal H_{\rm amb}\) of \(\Psi\), Cartan's formula gives \(\Psi^*\alpha-\alpha=d\mathcal B\), with \(\mathcal B=\int_0^1\Psi_j^*(\alpha(X_{\mathcal H_{\rm amb}})-\mathcal H_{\rm amb})\,dj\). Thus
\[
 \widehat E^*\alpha=
 (a-p_*-H-g+[q,q']/2)\,ds+\lambda(z)+d\mathcal E,\qquad
 \mathcal E=\tfrac12[q,u]+U_B(L)+\tfrac12[e,z]
                         +\psi_{\rm loc}\circ E+\mathcal B\circ E .
\]
Any other boundary primitive adds a smooth exact term on the marked three-sphere. Along a descending segment the action is the integral with increasing bounds of
\[
 p_*-a+g-[q,q']/2+H-\tfrac12 z\cdot\nabla_y H
\]
along the actual material trajectory, plus \(\mathcal E(\mathrm{end})-\mathcal E(\mathrm{start})\). Fold extrema of the projected longitude leave this orientation and formula intact. Translation and height pulses contribute \(\ell p_*/8+\pi\delta^2\) per turn in the outward sign. Put \(C=\ell(9p_*/8-a)+\pi\delta^2\). On the two halves the baseline is \(C/2\) each. The height contribution may differ between halves. On \(\ell\to\ell/2\) the potential difference is the actual midpoint value minus the launch value, and on \(\ell/2\to0\) it is the actual end minus that same midpoint. Area preservation makes the area-averaged seam potential difference over the turn zero.

With the original physical metric let \(\mathcal D(s,y)=\sqrt{\det(\widehat E^*g_{\rm phys})}\) in \((s,y_1,y_2)\). The outward volume is \(-\mathcal D\,ds\wedge dA_y\), so the physical field with \(\iota_K\nu=\Omega|_{T\partial}\) is \(K=-\widehat E_*X/\mathcal D\). For a launch \(y_0\) at \(s=\ell\) let \(y_s\) be its actual path. The physical elapsed times are \(\int_{\ell/2}^{\ell}\mathcal D(s,y_s)\,ds\) and \(\int_0^{\ell/2}\mathcal D(s,y_s)\,ds\). Their sum is the roof \(T(y_0)>0\). Neither a folded longitudinal period nor the R30 unedited time gives this normalization.

Away from the scar, the metric calculation uses the defining function \(L_{\rm phys}-L(s,u)\) after inverting \(s=t-B(L_{\rm phys})\) and \(u=V-q(s)\). Its conormal on the graph is \((1+B'M)dL_{\rm phys}-Mdt-\nabla_u L\cdot dV\), where \(M=L_s-\nabla_uL\cdot q'\) at fixed \(u\). The R26 ambient density and the conormal norm give \(\mathcal D=|d(L_{\rm phys}-L)|_{g_{\rm phys}}/Q_{\rm met}\), \(Q_{\rm met}=\rho_{\rm ax}^2+4z_{\rm ax}^2\) at the actual point. The determinant formula applies on the entire Hamiltonian image, including the scar, with no assumption that \(\Psi\) is a metric isometry. Where the actual scar is expressed as a graph \(P=P_{\rm graph}(\tau,\xi)\) in its ribbon Darboux coordinates, its actual Gram density \(\mathcal D_{\rm box}\) gives the elapsed time \(\mathcal D_{\rm box}|d\tau|\) along the graph characteristic, agreeing with the material clock on overlap. These formulas replace the old clock even when \(H\) has large derivatives.

## Both wall calculations

In the centered rotating plane \(\lambda(z)(J\nabla_yH)=z\cdot\nabla_yH/2\). For each slice the disk has
\[
 \int_D(H-\tfrac12 z\cdot\nabla_yH)\,dA_y
   =2\int_D H\,dA_y-\tfrac12\oint_{\partial D}H\,z\cdot n\,d\sigma
   =2\int_D H\,dA_y .
\]
Here \(n\) is outward, so the normalization uses the full outer edge and its zero added height.

For the physical moving wall before shear, put \(d_s=R_{\omega s}e\). Its plane footprint is \(V=q+d_s+r_2n\). The normal speed in increasing material parameter is \((q'+\omega Jd_s)\cdot n\), since the term \(\omega Jr_2n\) is tangential. The actual boundary integral is
\[
 \begin{aligned}
 \mathcal W_L(s)&=\frac1{2A}\oint_{\partial(q+R_{\omega s}D)}
                               L\,V\cdot n\,d\sigma\\
 &=p_*-\mu(r_2^2+2|e|^2)/\delta^2+g
        -\mu q\cdot d_s/\delta^2-\tfrac32[q',d_s]+\tfrac12[q,q'] .
 \end{aligned}
\]
Indeed \(\fint u=d_s\), \(\fint|u|^2=|e|^2+r_2^2/2\) on the unshifted rotated disk. Planar divergence of the vector \(F_0u\), with \(F_0=p_*-\mu|u|^2/\delta^2\), gives the unshifted wall \(2\fint F_0-p_*\). Translating \(u\) to \(V=u+q\) adds \(q\cdot\fint\nabla F_0/2=-\mu q\cdot d_s/\delta^2\). The divergence of \([q',u]\,(u+q)\) is \(3[q',u]+[q',q]\), which yields the last two displacement terms including the factor \(1/2\). The boundary values of \(H\) vanish, so they add zero to this full wall even when \(H\) is nonradial in the interior.

Subtracting \(\mathcal W_L(s)\) from \(2\fint L-a\) gives
\[
 p_*-a+g-[q,q']/2+2\fint_D H\,dA_y
                      -\tfrac12\frac{d}{ds}[q,d_s].
\]
For this derivative, \([q,d_s']=\omega\,q\cdot d_s\). Its integral vanishes because \(q=0\) at both seams, or contributes the corresponding open-half endpoints. The physical shear adds the exact differential \(dU_B\) and the attachment adds \(d\mathcal B\). The full exterior wall is the image \(\widehat E(s,\partial D)\) and stays tangent to \(K\). Its restricted two-form is zero because its tangent plane contains \(K\), so exact primitive changes also produce no wall error in integrating \(\alpha\wedge\Omega\) over the tracked torus. Each wall label completes one outward material turn, with signed action \(C\) and its own positive Gram time. The disk-area calculation uses the whole interior and assigns the wall zero area.

## Height ceiling and result

Define \(\overline H=(\ell A)^{-1}\int_0^\ell\int_D H\,dA_y\,ds\) and \(\overline T=A^{-1}\int_D T(y_0)\,dA_y\). The physical invariant probability is suspension of \(dA_y|_D\) with roof \(T\), divided by \(A\overline T\). Equivalently it is the normalized physical volume of the invariant torus, as area transport and the clock give \(\overline T=A^{-1}\int_0^\ell\int_D\mathcal D(s,y)\,dA_y\,ds\). Its mean is exactly
\[
 \frac{C+2\ell\overline H}{\overline T}.
\]
Strict positivity requires
\[
 \overline H>-\frac{C}{2\ell}
           =\frac a2-\frac{9p_*}{16}-\frac{\pi\delta^2}{2\ell}
           \ \ge\ \frac{1011}{16}p_* .
\]
The last inequality uses the resonant \(\pi\delta^2/\ell\le p_*/2\) and \(p_*\le a/128\).

Apply the graph ceiling to the translated pre-shear height \(L\). At every slice \(L\le9p_*/4\), so
\[
 \overline H\le\frac{5p_*}{4}+
          \frac{\mu}{\delta^2}(|e|^2+r_2^2/2)
          -\frac{p_*}{8}+\frac1\ell\int_0^\ell[q',d_s]\,ds .
\]
The quadratic moment is \(<\delta^2\) since \(D\subset\{|y|\le R_*\}\) and \(R_*<\delta\). The transverse excursion has \(\int_0^\ell|q'|ds=2\pi\delta\). Thus the last term is at most \(2\pi\delta |e|/\ell\le p_*|e|/\delta<p_*/512\). This gives \(\overline H<(11/8+1/512)p_*<3p_*/2\). Under the untransported convention for the pre-fold graph, \(F\le9p_*/4\) directly gives \(H\le5p_*/4+\mu R_*^2/\delta^2<3p_*/2\). Both conventions give the strict bound
\[
 \frac{C+2\ell\overline H}{\ell}<\frac{37}{8}p_*-a<0 .
\]
This proves the area obstruction at the stipulated plateau and wall for all allowed time dependence and angular mixing. The central height and seam constraints supply the geometric comparison; the area sign here already follows from the wall, period and plateau. A positive disk-area mean would require different quantitative input to the normalized height criterion. The result gives a whole-boundary upper bound on the least invariant mean through this disk probability. It does not assign individual interior actions or signs on other parts of the boundary.
