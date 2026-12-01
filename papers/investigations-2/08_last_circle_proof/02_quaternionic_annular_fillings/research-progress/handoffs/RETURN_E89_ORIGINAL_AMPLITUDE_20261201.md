# QAF-E89 · The original normalization amplitude and its shortest radial displacement

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical E89 under B23 at checkout **c6c8e6e93775**. Exact serving model and effort are unavailable. Inputs include [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) **472a0bb38806**, [E57](RETURN_E57_ONE_DISK_REPLAY_20261201.md) **12152287c43a**, [E59](RETURN_E59_INLET_FACTORIZATION_20261201.md) **80cc1450a497**, [E64](RETURN_E64_BAND_PATH_20261201.md) **9df6b9b43784**, [E67](RETURN_E67_MOVING_CUT_20261201.md) **2b62d0b6fbf2**, [E70](RETURN_E70_ISOFLUX_PATH_20261201.md) **4b76a0d54311**, [E78](RETURN_E78_TERMINAL_INTERVAL_20261201.md) **383af7298dcb**, [E79](RETURN_E79_COLLAR_CONTINUATION_20261201.md) **0114b97a5e5d**, [E83](RETURN_E83_STATIONARY_COLUMNS_20261201.md) **2382ae331111**, and [E88](RETURN_E88_NORMALIZATION_RIM_20261201.md) **40bd5d19379a**. The continuation is [R37's middle and side cuts](../../continuation-notes/RESUME_MIDDLE_AND_SIDE_CUTS_20261201.md).

For the same E70 column, the least radial cost per unit amplitude in the class that retains part of the pulse and reverses it in the later rim is the unique \(m_*>0\) satisfying \(\int(a(t)-m_*)_+\,dt=\ell m_*\), with \(a(t)=\max_W\beta(t,W)\) and actual rim length \(\ell\). A true two-sided collar exists in that class exactly when the strict tests \(c_+m_*<d_-\) and \(c_-m_*<d_+\) hold. The original zero-gauge comparison also has an exact local reachable collar for every label, including a region with positive profile arbitrarily close to its zero set. The signed numerical amplitudes and the full-column test remain unresolved by the recorded generators.

## Identifying the two amplitudes on the original path

Use the original smooth oriented twice-punctured minus Miller–Schupp specimen, fixed E38 exterior \(A'\), same E57 comparator \(B_U\) in the E59 regular inlet, and same flat-normalized E70 path. Keep \(q=((0,3),e_3)\), \(s=2^{-7}\), \(I=r^2/2\), \(I_0=2^{-15}\), the entire rounded held set \(C\), the Cartesian center, the marked end and both framed attachments and cap germs. All curvatures are smooth, real, exact and positive in the chosen orientation. In the auxiliary unitary **physical** coordinates \((I,t,W)\) of the normalization column, \(\lambda=I\,dt+\eta\), \(\eta=(x\,dy-y\,dx)/2\), and \(\omega=d\eta=dx\wedge dy\). The normalization profile \(\beta(t,W)\ge0\) is a smooth scalar bump, with \(J_\beta=\int\beta\,dt\wedge\omega>0\). The same \(I\) is used in the original marking. The physical \(t,W\) of this column differ in general from those of the E59 inlet and its later slot. [E70 column](RETURN_E70_ISOFLUX_PATH_20261201.md#a-literal-column-on-the-actual-band) · [E59 physical footprints](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs)

Let \(P_v\) denote the genuine E64 primitive before normalization, with \(P_0=B_U,\ P_1=A'\), and define \(H(v)=\int_{S_s}P_v\wedge dP_v\) using the outward orientation. On the original normalized column \(A_v=\lambda+c(v)\beta\,dt\). At the two parameter ends \(H(v)=V_0=\pi^2 2^{-28}\), hence \(c(v)=0\) through their stationary germs. Stokes on the closed cut and the vanishing of \((\beta\,dt)\wedge d(\beta\,dt)\) give exactly
\[
 c(v)=\frac{V_0-H(v)}{2J_\beta},\qquad
 c_+=\frac{V_0-\min_{[0,1]}H}{2J_\beta},\qquad
 c_-=\frac{\max_{[0,1]}H-V_0}{2J_\beta}.
 \tag{1}
\]
The two signs spend inward and outward clearance, respectively. Rescaling the scalar profile by a positive constant rescales \(m_*\) and \(J_\beta\) by that constant and divides \(c_\pm\) by it. The two width costs are independent of this normalization convention. [E70 correction and orientation](RETURN_E70_ISOFLUX_PATH_20261201.md#flat-cut-flux-correction)

A smaller direct measurement suffices to evaluate (1). On the cut let \(u_v=j_s^*(P_v-A')\). Its angular support is compact inside \(U_0\Subset U\). Use the E59 first-box chart on that support, where \(j_s^*A'=I_0\,dt+\eta\). Write \(u_v=u_t\,dt+u_x\,dx+u_y\,dy\) in these coordinates. Since \(u_v\) is compactly supported,
\[
 \begin{split}
 H(v)-V_0
 &=\int_{S_s}(2u_v\wedge j_s^*dA'+u_v\wedge du_v)\\
 &=2\int_{\text{first box}}
       \big[u_t(1+\partial_x u_y-\partial_y u_x)-u_x\partial_t u_y\big]
       \,dt\,dx\,dy .
 \end{split}
 \tag{2}
\]
The second equality integrates the \(\partial_xu_t,\partial_yu_t,\partial_tu_x\) terms by parts in the compact angular support. Thus genuine cut coefficients and their first **angular** derivatives over the parameter range suffice for both extrema. The amplitude test itself requires neither the normal component of \(P_v\) nor a radial derivative of its curvature. The whole residual Moser solve has additional dependencies. [E86 residual requirements](RETURN_E86_MIDDLE_SEPARATION_20261201.md#check-on-the-original-residual)

## What the generators specify

| Stage | Fixed input and available construction | Data needed for a numerical test |
| --- | --- | --- |
| E38 native exterior | The original marked end and cap germs, standard inlet neighborhood, held geometry and exact \(V_0\). The generator is a genuine positive seed, followed by pullback under the inverse of a finite ambient volume relocation at its first flux hit. | The holonomic seed on the free domain, the actual relocation velocities and charts, and the selected first-hit value of the parameter. The seed's formal jet and the signed endpoint volume inequalities certify existence. [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md#full-native-match-and-exact-signed-flux) · [E74 inverse formulas](RETURN_E74_NATIVE_CLOCK_20261201.md#pulled-back-coefficients-on-the-actual-box) |
| E57 comparator and E59 placement | A comparator at exact \(V_0\) with full \(A'\) agreement off \(U\), fixed center and full \(C\). E57 constructs an auxiliary positive seed by the relative open theorem and moves volume outward at its first flux hit. E59 gives a literal product before the curved box and a disjoint later comparison slot, with strict clearances. | The radii, selected disk and point coordinates, genuine smooth auxiliary seed, chosen relocation and first-hit value for this comparator. The choice of the uniform \(r\)-width \(e>0\) uses a strict held-volume inequality with an unevaluated integral. The chart formulas and quantitative clearance tests determine widths from the actual geometric choices. [E57 generator](RETURN_E57_ONE_DISK_REPLAY_20261201.md#uniform-radial-width-from-the-held-volume-slack) · [E59 placement](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs) |
| E64 prenormalization path | A smooth family of positive real exact primitives on the open band, literal on both parameter end germs and near the held angular complement. The construction chooses a relative formal homotopy, makes it holonomic and smooths the parameter on a smaller band. | A cut evaluator or rigorous cut enclosures for this genuine family. The formal positive homotopy and its interpolated underlying sections are intermediate inputs to holonomization. Theorem 7.2.4 supplies a relative parametric homotopy for an open invariant relation when each complementary component has an exit. E64 uses the free radial ends for that exit and gets no coefficient estimates from the theorem. [E64 application](RETURN_E64_BAND_PATH_20261201.md#relative-formal-homotopy-and-parametric-passage) · [Eliashberg–Mishachev, §§6.2C and 7.2.4, pp. 59, 64](https://www.nzdr.ru/data/media/biblio/kolxoz/M/MD/MDdg/Eliashberg%20Y.%2C%20Mishachev%20N.%20Introduction%20to%20the%20h-Principle%20%28AMS%2C%20Graduate%20Studies%20in%20Math.%2C%20vol.%2048%2C%202002%29%28216s%29_MDdg_.pdf#page=78) |
| E70 normalization and E88 rim | A full-band physical product in the common literal rim \(U\setminus\overline U_0\), a nonzero nonnegative smooth compact profile, and a positive spare time interval after its support. The whole transverse disk and the closed corners have strict clearance. | The chosen profile, its support projection and \(J_\beta\), the available time \(\ell\), and the signed \(I\)-widths \(d_\pm\) on that closed product. For a chosen common \(r\)-band \([a_r,b_r]\) those widths are \((s^2-a_r^2)/2\), \((b_r^2-s^2)/2\) whenever the product fits over the whole band. E88's certified widths must also fit the literal physical side and corner neighborhoods. [E70 physical product](RETURN_E70_ISOFLUX_PATH_20261201.md#a-literal-column-on-the-actual-band) · [E88 rim](RETURN_E88_NORMALIZATION_RIM_20261201.md#the-same-graph-on-the-flat-cut-and-its-neighborhood) |

The cut endpoint fluxes, positivity and the held germs alone impose no bound on either intermediate amplitude. For a logical test of those premises, the common literal neighborhood of \(\partial U_0\) furnished by the relative construction admits a compact subcolumn just inside \(U_0\), separated from the E70 normalization support. To see the uniform clearance, restrict to the closed tested band and the compact parameter interval, and use the fixed genuine angular neighborhood in E64. A physical product fits by the strict angular clearance and \(W=r\widehat W\). Adding \(\vartheta(v)\gamma(t',W')\,dt'\) in this subcolumn to a prenormalization family, with \(\gamma\ge0\) compact and nonzero and \(\vartheta\) any smooth function supported between the end germs, preserves both half-squares pointwise in the two literal subcolumns. The new prenormalization helicity differs by \(2\vartheta(v)\int\gamma\,dt'\wedge\omega'\), by the same Stokes computation as (1). Thus either sign can be prescribed at any interior parameter away from the end germs in a family satisfying those qualitative premises. This calculation establishes the information content of the premises. Formula (1) for the fixed E70 path still uses its own \(H(v)\). [E64 genuine relative germs](RETURN_E64_BAND_PATH_20261201.md#relative-formal-homotopy-and-parametric-passage) · [E70 square](RETURN_E70_ISOFLUX_PATH_20261201.md#flat-cut-flux-correction)

## Exact reach of the zero-gauge comparison

On the actual physical product the map
\[
 \mathcal T_v(I,t,W)=\bigl(I-c(v)\beta(t,W),\,t,\,W\bigr)
 \tag{3}
\]
satisfies the full primitive identity \(\mathcal T_v^*A_v=\lambda\). It also solves the E67 Moser equation with \(f_v=0\), since its velocity is \(-c'(v)\beta\,\partial_I\) and \(\iota_{\partial_I}dA_v=dt\). All identities are at fixed physical \(t,W\). The map travels in the radial and angular directions when expressed in the original angular labels \(W/r\). [E67 relative Moser equation](RETURN_E67_MOVING_CUT_20261201.md#signed-radial-motion) · [E83 coordinate conversion](RETURN_E83_STATIONARY_COLUMNS_20261201.md#the-actual-normalization-column-and-the-angular-mark)

Let \((I_-,I_+)\) be the tested open radial interval for the actual box, with \(d_-=I_0-I_-\) and \(d_+=I_+-I_0\). For a subinterval \(\mathcal J\subset[0,1]\) containing a given parameter \(v\), the exact interval of radii at \(v\) whose zero-gauge trajectories stay strictly inside the box throughout \(\mathcal J\) is
\[
 \left(
 I_-+(\max_{\mathcal J}c-c(v))\beta(t,W),\
 I_+-(c(v)-\min_{\mathcal J}c)\beta(t,W)
 \right).
 \tag{4}
\]
Indeed the curve at \(w\in\mathcal J\) is \((I+(c(v)-c(w))\beta,t,W)\), so the two bounds are attained extremes over the closed \(\mathcal J\). Use \([0,v]\) for exact reach to the E57 comparison endpoint and \([v,1]\) for reach to the native end of the parameter path. Their intersection gives the two-sided middle overlap in the same gauge. For the native terminal label at \(v=1\), the maximal interval through the whole slab is
\[
                   (I_-+c_+\beta,\ I_+-c_-\beta).
 \tag{5}
\]
If a terminal label lies strictly inside this interval it returns to the same physical point at \(v=0\), in the literal comparison column. Every compact set of these labels admits positive common radial half-widths on both sides by the minima of the two strict inequalities. For the flat terminal cut this includes the region
\[
 c_+\beta(t,W)<d_-,\qquad c_-\beta(t,W)<d_+ .
 \tag{6}
\]
Because the amplitudes are finite, (6) holds on a neighborhood of the whole zero set of \(\beta\) in the closed box. Every sufficiently small positive profile level also satisfies (6). A continuous nonzero profile with a literal side or time collar takes arbitrarily small positive values, so when \(c\not\equiv0\), this certifies some genuinely varying labels. Their exact sizes require the profile and its amplitudes. The transport uses the same zero gauge as E83, including wherever these regional certificates overlap. It controls the original normalization column in the specified slab. [E79 reachable collars](RETURN_E79_COLLAR_CONTINUATION_20261201.md#supremum-of-widths-first-loss-and-the-terminal-overlap) · [E83 strict overlap](RETURN_E83_STATIONARY_COLUMNS_20261201.md#a-true-two-sided-regional-overlap-at-every-parameter)

## Sharp cost for partially retaining and reversing the pulse

Use E88's actual closed pulse interval \(P_t=[p_0,p_1]\), the common closed transverse disk \(\mathcal D\) and the later spare rim \(R_t=[r_0,r_1]\) of length \(\ell>0\) in the **same** normalization product. They have \(p_1<r_0\); all profiles are supported strictly inside the first product in time and transversely. Allow a smooth retained profile \(h(t,W)\) with \(0\le h\le\beta\) on the first interval, a nonincreasing smooth replay clock \(k\) from \(p_1\) to \(p_0\) on \(R_t\), constant near its two ends, and the radial displacement
\[
 D_v(t,W)=
 \begin{cases}
 -c(v)(\beta(t,W)-h(t,W)) & t\in P_t,\\
 c(v)k'(t)h(k(t),W) & t\in R_t,\\
 0 & \text{elsewhere}.
 \end{cases}
 \tag{7}
\]
Both parts have sign \(-c(v)\) on their supports. For \(M(h,k)=\max(\|\beta-h\|_\infty,\sup_{t\in R_t}|k'(t)|\|h(k(t),\cdot)\|_\infty)\), their combined inward and outward maxima are \(c_+M(h,k)\) and \(c_-M(h,k)\).

Write \(a(t)=\max_{W\in\mathcal D}\beta(t,W)\), \(b=\max a>0\) and \(J=\int_{P_t}a(t)\,dt\). For a trial peak \(m>0\), set
\[
 R(m)=\int_{P_t}(a(t)-m)_+\,dt .
\]
If \(\|\beta-h\|_\infty\le m\), then pointwise \(h\ge(\beta-m)_+\), hence \(\int_{P_t}\max_W h\,dt\ge R(m)\). Substitution in the reversed clock gives
\[
 \int_{R_t}|k'(t)|\max_W h(k(t),W)\,dt
 =\int_{P_t}\max_W h(t,W)\,dt .
\]
A replay with peak at most \(m\) has integral strictly below \(m\ell\) because it is stationary on the time collars. Therefore \(M(h,k)\le m\) requires \(R(m)<m\ell\). The equation \(R(m_*)=\ell m_*\) has exactly one solution with \(0<m_*<b\), by continuity, monotonicity and the endpoint values \(R(0)=J>0\) and \(R(b)=0\).

Conversely, for \(m>m_*\) choose \(m_*\!<m'<m\) and \(0<\varepsilon<m-m'\). Let \(\rho\) be a smooth increasing step, zero on \((-\infty,0]\) and one on \([1,\infty)\). Set
\[
 h(t,W)=\int_0^{\beta(t,W)}\rho\!\left(\frac{z-m'}{\varepsilon}\right)dz.
\]
This is smooth and compactly supported, and \((\beta-m'-\varepsilon)_+\le h\le(\beta-m')_+\). Thus the first peak is at most \(m'+\varepsilon<m\), and the replay integral is at most \(R(m')<\ell m\). A smooth positive majorant of the continuous profile \(\max_W h(t,W)\) with integral below \(\ell m\) gives, by the E88 inverse-primitive time schedule, a smooth reversed clock with peak \(<m\), including the two stationary time collars. This proves the infimum \(m_*\), with strict loss for any allowed fixed smooth clock. The necessity applies even if the retained profile and clock vary with \(v\), by testing each nonzero signed amplitude at its maximizing parameter. The sufficiency uses one shared retained profile and clock at every parameter. [E88 smooth scheduling](RETURN_E88_NORMALIZATION_RIM_20261201.md#strict-scheduling-optimal-fraction-and-actual-widths)

To verify the comparison, translate \(I\) by (7) on the full reference collar. The resulting primitive is \(I\,dt+\eta+H_v\,dt\), where \(H_v=c(v)h\) in the first interval and \(H_v=c(v)k'h(k,\cdot)\) in the rim. In the convention \(\iota_{X_{H_v}}\omega=d_WH_v\), use the genuine first through-time flow on the whole transverse disk, hold its label on the connector and run that very flow in reverse with \(k\) on the rim. Denote the combined label map by \(L_v(t,\cdot)\). It is identity on both outer time collars and near the transverse side. In the map
\[
 \Phi_v(I,t,w)=\bigl(I+D_v(t,L_v(t,w)),\,t,\,L_v(t,w)\bigr),
\]
the pullback of \(d_WH_v\wedge dt\) cancels the mixed term of the transported \(\omega\) by the defining Hamiltonian equation. Thus \(\Phi_v^*d_xA_v=dI\wedge dt+\omega\) on the full collar. The primitive difference is closed on the contractible product and its relative potential \(G_v\) can be fixed to zero on the connected union of literal face and side collars. For \(Z_v=(\partial_v\Phi_v)\circ\Phi_v^{-1}\) the Moser gauge is \(f_v=(\partial_vG_v)\circ\Phi_v^{-1}-A_v(Z_v)\) by Cartan differentiation. Strict clearances allow the common radial cutoff of this gauge on a smaller image collar. The comparison is stationary through the parameter endpoint germs by \(c=0\). All its support lies in the original normalization box. [E88 relative gauge](RETURN_E88_NORMALIZATION_RIM_20261201.md#relative-gauge-isotopy-and-flux)

Consequently the necessary and sufficient strict condition for a common positive two-sided collar **in this class on this physical product** is
\[
                 c_+m_*<d_-,\qquad c_-m_*<d_+.
 \tag{8}
\]
The common reference half-widths can be taken strictly below \(d_--c_+M(h,k)\) and \(d_+-c_-M(h,k)\). For any nonzero amplitude the corresponding equality in (8) gives insufficient clearance. When \(c\equiv0\) the identity works. For an actual comparison with certified data, it suffices to find \(m>0\) with \(R(m)<\ell m\) and \(c_+m<d_-\), \(c_-m<d_+\). Equations (1) and (2) give the requisite two extrema. E88's constant fraction has infimum \(m_{\rm const}=bJ/(b\ell+J)\). For \(0<m<b\) the pointwise inequality \((a-m)_+\le(1-m/b)a\) is strict wherever \(0<a<b\), a set of positive length by continuity, nontriviality and the time support condition. Thus \(R(m_{\rm const})<\ell m_{\rm const}\) and \(m_*<m_{\rm const}\).

## Clearing the whole original pulse with an arbitrarily short unmeasured rim interval

The lead's full-retention choice \(h=\beta\) in (7) yields a second regional certificate even when (8) is undecided. Pick any positive-length closed interval \(R_*\) strictly inside the actual spare rim, and do the full reverse replay there. Here \(R_*\) denotes a time interval in the column. Its clock has stationary collars inside \(R_*\). Extend the formulas for \(\lambda,A_v,\Phi_v\) in a temporary model with \(I\in\mathbb R\), just to obtain \(G_v,f_v\). This model places no extra physical domain in the specimen.

In that computation \(\Phi_v\) preserves \(t\), and its shift in \(I\) and map on \(W\) are independent of \(I\). Thus \(\Phi_v^*A_v-\lambda\) has no \(dI\) component and is independent of \(I\). Its normalized primitive potential \(G_v\) is independent of \(I\). The vector \(Z_v\) is tangent to the constant-\(t\) slices, so \(A_v(Z_v)=\eta(Z_v^W)\) is independent of \(I\) as well. The relative \(f_v\) consequently descends to every \(I\) in the actual physical product. Use it there and extend by zero through the literal time and side collars. If radial extension is needed, use a cutoff equal to one on an open neighborhood of the entire closed certified slab and supported in a slightly larger actual column. The relative conditions and the stationary parameter end germs hold for this one smooth gauge.

On every constant-\(t\) slice outside \(R_*\) the displacement is identically zero. Its real \(I\)-coordinate is therefore fixed throughout the parameter path. The transverse label is carried by \(L_v(t,\cdot)\), a diffeomorphism of the whole disk fixed near its side. It can move through the first pulse and on the connector. It is the absolute identity at \(v=0,1\) since \(c=0\), and the relative comparison is the identity on the outer physical time collars since the pulse and its replay have inverse exit maps. On those certified slices a radial plateau cutoff has no effect on the model trajectories. This gives a true two-sided comparison collar through the full original normalization pulse, the connector, and the rest of the box outside \(R_*\) with the same gauge. One may choose \(R_*\) to have arbitrarily small positive physical time length within the literal rim.

The gauge has its own radial displacement inside \(R_*\), where the original zero-gauge trajectories are stationary. The zero-gauge certificate there needs a compatible gauge join before it can complement this construction. The radial cost in \(R_*\) for the chosen full replay has infimum \(J/|R_*|\) per unit \(|c|\), with strict loss for the stationary clock. Thus concentrating the replay gives the stated localization while leaving the complete collar inside \(R_*\) conditional on its own signed widths. Neither the normalized primitive nor its path has been altered.

## Necessary flux load and residual scope

For any relative radial graph on the same product whose trace is compared to the standard trace by a diffeomorphism fixed near the outer time and transverse faces and a relative exact primitive correction, Stokes gives \(\int_P D_v\,dt\,\omega=-c(v)J_\beta\). Indeed the trace primitive differs from \(I_0\,dt+\eta\) by \((c(v)\beta+D_v)\,dt\). Its relative helicity is \(2\int_P(c(v)\beta+D_v)\,dt\,\omega\), which a relative comparison forces to zero. If displacements are supported on the allowed subset \(P_{\mathrm{disp}}\) of that product, both necessary width tests include
\[
 c_+J_\beta< d_-\,\operatorname{vol}_{dt\,\omega}(P_{\mathrm{disp}}),\qquad
 c_-J_\beta< d_+\,\operatorname{vol}_{dt\,\omega}(P_{\mathrm{disp}}).
\]
Here a compact support with strict radial clearance bounds the integral of each signed component by its corresponding width times the available coordinate volume. This test allows signed graphs outside the partial-replay class as well. For (7) the integral identity follows directly by reversing the clock. The whole-sphere flux when only this column is moved becomes \(V_0-2c(v)J_\beta\); the original E70 fixed-sphere flux stays \(V_0\). A whole transported sphere would have to supply the compensating change in the remaining region. [E88 displaced flux](RETURN_E88_NORMALIZATION_RIM_20261201.md#relative-gauge-isotopy-and-flux)

The corresponding necessary bound with the full product volume also applies to a folded cut if the relative comparison extends to an orientation-preserving ambient diffeomorphism of the physical closed slab, fixed near its entire boundary. Let \(\mathcal K_-=[I_-,I_0]\times P\) and denote its image under this diffeomorphism at \(v\) by \(\mathcal K_{-,v}\). Use coordinate volume \(dI\,dt\,\omega\). The original and image other faces are fixed, and \(F_v^2=2\,dI\wedge dt\wedge\omega\) throughout the actual slab. Stokes on the two lower regions gives
\[
 \operatorname{vol}(\mathcal K_{-,v})-\operatorname{vol}(\mathcal K_-)
   =-c(v)J_\beta ,
\]
since the moved cut trace has the standard relative helicity and the flat cut trace has an excess \(2c(v)J_\beta\). The image lower region and its complement have strictly positive volume by the two radial face collars. This forces \(c_+J_\beta<d_-\operatorname{vol}(P)\) and \(c_-J_\beta<d_+\operatorname{vol}(P)\) even with folds, within this ambient support class. It is a necessary estimate for this product and gives no obstruction to a larger globally coupled support.

The bounded return supplies an exact regional comparison, the signed sharp partial-replay test and the explicit readout for its missing numerical inputs. Application of (8) to the whole original normalization column awaits the genuine prenormalization cut coefficients or signed flux extrema, the chosen profile, and quantitative physical product dimensions. The unmeasured E64 active support outside this normalization product and the full relative seam on the original compact carrier remain with B23 and the [sole register](../REGISTER.md#r33r37--middle-overlap-side-sweeps-and-actual-outer-exits).
