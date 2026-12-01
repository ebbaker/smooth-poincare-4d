# QAF-E23 · A strict signed volume deficit at every smaller cut

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The executing Codex helper has no independently exposed serving variant or effort. Geometry baseline **ec84b4dcc674**, frozen request **3badb07b8d52**, native atlas **e50de55e90f5**, and relative inputs E14 **09a4dbcf60fa**, E20 **965d22b7fcd6**, and E21 **2e30eb2bcbae**. Working proof on the original smooth oriented minus Miller–Schupp sphere, with its original two caps, coordinate framings, closing and marked north pole. [Frozen request](REQUEST_R08_E23_E24_20261201.md)

There is a smooth real primitive \(A\) on \(V=M\setminus\{p,q\}\) with \((dA)^2>0\), retaining the original end, both chosen cap germs, the held angular sector, and the extra scaled primitive on the specified remote ball. For **every** such primitive and **every** concentric cut \(0<\tau\le s=1/128\) around \(q\), with the orientation outward from the removed ordinary ball,
\[
 \int_{S_\tau} A\wedge dA<-\frac{\pi^2R_*^4}{2},
 \qquad R_*=2R .
\]

## Physical domains and the relative prescription

Keep \(q=((0,3),e_3)\) in the retained sphere face and use the positive coordinates \(x=(X,Y-3,N_1,N_2)\) there. At the extra center \(q_-=((0,-3),e_3)\), take \(z=(X,Y+3,N_1,N_2)\). On the two coordinate balls \(|x|\le2s=1/64\) and \(|z|\le2a=1/64\), \(N_3>0\) and the outward sphere area is \(dN_1\wedge dN_2/N_3\). Thus both ordered four-dimensional coordinate marks are positive for the physical product orientation. The respective planar centers \((0,\pm3)\) have distance \(3\) to the origin and \(\sqrt{10}\) to each hole center. Throughout each ball the clearance from the outer circle is at least \(63/64\), and that from either hole circle is at least \(\sqrt{10}-1/64-1/4\). Both bounds exceed the planar rounding-collar width \(3/128\). The colatitude is at most \(\arcsin(1/64)<1/32\), below the first enlarged attaching band at \(\pi/3-5/64\). The two neighborhoods are disjoint by their \(Y\) ranges and avoid the marked pole chart since \(|Y|\ge3-1/64\). These are actual ordinary balls in the native smooth carrier. The radius-\(2a\) ball gives the slightly enlarged disjoint collar of the held ball \(D_a^-=\{|z|\le a\}\). The prescribed primitive on its neighborhood is
\[
 A_-=\frac{k}{2}\iota_{E_z}\sigma_z,\qquad
 \sigma_z=dz^1\wedge dz^2+dz^3\wedge dz^4,\qquad
 k=\frac{R_*^2}{a^2}.
\]
Here \(E_z\) is the Euler field centered at \(q_-\). [Native atlas §§1–4](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

At \(q\) keep the R07 held piece \(P=\{3s/4\le|x|\le5s/4,\ n\in Q\}\), where \(n=x/|x|\) and \(Q\) is the closed complement of the angular disk of radius \(1/16\) about \(e_1\). Use its smooth compact enlargement \(P_0\subset P^+\) from the R07 construction, within \(s/2\le|x|\le3s/2\). Its boundary is connected, and all the enlargements avoid the concentric angular disk of radius \(1/32\) at each radius. The literal primitive held near \(P_0\) is \(A_q=\tfrac12\iota_{E_x}\sigma_x\), with \(c=1\). Keep the closed end tail for \(r\ge R\) and both previously chosen native Cartesian cap germs on the two entire disjoint caps, with their small signed exterior collars. All these held sets, with their chosen small enlargements, are disjoint from the remote ball neighborhood. [Aperture and enlargement](RETURN_E20_APERTURE_20261201.md#a-smooth-enlargement-with-an-exit) · [Native replay and the common exit](RETURN_E21_APERTURE_REPLAY_20261201.md#the-native-ball-and-the-common-exit)

The complement of this held union has one component. The boundaries of the tail, the two caps, \(P_0\), and \(D_a^-\) are connected. Starting at a free point, take a path in \(V\) to \((|x|,n)=(7s/4,e_1)\), transverse to the held boundaries. Reroute each excursion through a held piece along its connected boundary and push the detour into its free-side collar. The disjoint enlargements allow these detours without entering other pieces. From the endpoint, the ray at \(n=e_1\) approaches \(q\) across the same free angular disk and escapes every compact set of \(V\). This reasoning also applies after small enlargements of all the held sets.

For the initial formal solution, take the global positive coframe adapted to the R07 end, both cap germs, and \(P_0\), before the jet is made holonomic. In particular the cap coframes match on genuine neighborhoods of the original caps. They can be matched there by the cutoffs of the respective transition homotopies into \(GL^+(4,\mathbb R)\), since each enlarged cap retracts to \(S^2\) and \(\pi_2(GL^+(4,\mathbb R))=0\). On the enlarged remote ball the positive coframe \(\sqrt{k}\,(dz^1,dz^2,dz^3,dz^4)\) has a \(GL^+(4,\mathbb R)\) transition to this global frame. The ball contracts radially, so the transition is homotopic to a constant and then to the identity. Cut off this smooth transition homotopy, equal to the given transition near \(D_a^-\) and the identity near the outer edge. Its support is disjoint from every R07 held neighborhood. The resulting global frame defines a smooth positive two-form \(\Omega\) equal to the given curvature near every held set.

Take a smooth real one-form \(a_0\) obtained by cutoffs of all five prescribed primitives on the disjoint neighborhoods. These include the two individually prescribed cap primitives, with cutoff one on an open neighborhood of each cap. For a torsion-free connection the bilinear derivative in the formal jet is
\[
 D=\operatorname{Sym}(\nabla a_0)+\tfrac12\Omega .
\]
Its exterior derivative symbol \(D(v,w)-D(w,v)\) is \(\Omega(v,w)\), and near the held union \(da_0=\Omega\) so \(D=\nabla a_0\). The relation of first jets of real one-forms with nondegenerate exterior derivative symbol is open and diffeomorphism-invariant. The sign of its square stays positive along a homotopy from this initial jet. Eliashberg–Mishachev, Theorem 7.2.4, applies with the verified escape condition and the genuine jet on a neighborhood of the closed held union. The resulting smooth \(A\) agrees **as a one-form** with all five prescriptions near their held sets, including both native cap germs and the prescribed primitive near the closed complement of the angular disk on \(S_s\). This is one exterior on the original carrier. [E14 jet and primary theorem check](RETURN_E14_SECOND_POINT_20261201.md#formal-jet-and-relative-theorem) · [E21 simultaneous prescriptions](RETURN_E21_APERTURE_REPLAY_20261201.md#simultaneous-prescriptions-for-one-chosen-disk)

## Orientation and strict Stokes deficit

Set \(F=dA\). At the original marked end let \(r=|x_p|\) in the raw inverted coordinates \(x_p\), and \(H_{R_*}=\{r=R_*\}\) oriented by the increasing-\(r\) normal of the compact side. The inversion reverses raw orientation, so the fixed \(\beta=(dx_p^{12}-dx_p^{34})/\sqrt2\) has \(\beta^2=-d^4x_p\), the positive physical Euclidean volume. For \(\lambda_\infty=\tfrac12\iota_{E_{x_p}}\beta\) one has \(\lambda_\infty\wedge\beta=\tfrac14\iota_{E_{x_p}}(\beta^2)\). In the flat model the increasing-\(r\) boundary orientation is exactly the one induced by this positive volume. Its flux on the actual held sphere is consequently the positive model volume
\[
 C_*=\int_{H_{R_*}}\lambda_\infty\wedge\beta=\frac{\pi^2R_*^4}{2}.
\]
Equivalently this integral is computed by Stokes on the radius-\(R_*\) model ball, with its physical orientation and constant \(\beta\).

For \(0<\tau\le s\), take \(K_\tau\) to be the compact part of \(M\) after removing the open marked \(p\)-ball bounded by \(H_{R_*}\) and the open \(q\)-ball \(\{|x|<\tau\}\). Write \(S_\tau=\{|x|=\tau\}\) oriented outward from the \(q\)-ball. The orientation of \(K_\tau\) induces \(H_{R_*}-S_\tau\) on its boundary. Both cap seams lie in its interior. Thus
\[
 \int_{K_\tau}F\wedge F=C_*-\int_{S_\tau}A\wedge F .
\]
The whole extra ball \(D_a^-\) lies in \(K_\tau\) for every tested \(\tau\), and \(F=k\sigma_z\) there. In its positive coordinate volume \(\sigma_z^2=2d^4z\), giving
\[
 \int_{D_a^-}F\wedge F=2k^2\,\frac{\pi^2a^4}{2}
                     =\pi^2R_*^4=2C_* .
\]
The remaining part of \(K_\tau\) contains the nonempty open marked annulus \(R<r<R_*\), where \(F^2\) is strictly positive. Positivity everywhere implies \(\int_{K_\tau}F^2>2C_*\). This proves the strict deficit, including at \(S_s\), for every solution with the prescribed end and remote ball.

For \(0<\tau_1<\tau_2\le s\), Stokes on the intervening ordinary shell also gives
\[
 \int_{S_{\tau_2}}A\wedge F-\int_{S_{\tau_1}}A\wedge F
 =\int_{\tau_1\le|x|\le\tau_2}F\wedge F>0 .
\]
The measured deficit thus persists on all smaller concentric cuts. The integrals are invariant under adding an exact gauge, by closedness of \(F\) and Stokes on the closed sphere. A smooth positive exact filling of the ordinary ball matching this exterior near any of these cuts would give strictly positive flux there. The signed contradiction concerns these fixed exteriors and remains even if their extra-ball prescription is no longer part of the proposed filling.

## Unscaled ordinary control

On the ordinary punctured standard sphere in positive Cartesian coordinates \(y\in\mathbb R^4\) with \(q=0\), use \(A_0=\tfrac12\iota_{E_y}\sigma_y\) and \(dA_0=\sigma_y\). The comparison can use the same outer normalization: choose the raw inverted end mark \(x_p\) on this specimen with \(y=2^{-1/4}\operatorname{diag}(1,1,1,-1)x_p\), so \(A_0\) pulls back to \(\lambda_\infty\) and \(\sigma_y\) to \(\beta\). With the standard positive \(y\)-chart at the center, \(c=1\), the whole angular cut is standard and \(\int_{S_\tau} A_0\wedge dA_0=\pi^2\tau^4>0\). This unscaled filling uses its own smooth carrier and its own unscaled complementary volume. The native sign estimate is a statement about solutions with the stated extra-ball prescription. Other possible native exteriors require their own volume and trace estimates. Independent replay remains pending.
