# Both Lean editions after compact primitive detection and the first-cap seam test

1 December 2026, America/New_York. Prepared for Edward B. Baker III with Codex assistance at 6945e9e9c890f5326ae83daf277f01591caeb7c4 and the relative-boundary working tree. Selected lead GPT-6.2 Astra at the author's ultra setting, with bounded GPT-6.2 Sol/ultra helpers. Independent serving telemetry unavailable. Pins: Lean v4.35.0-rc3, mathlib c55e6e786f49471c72fbddbec5415808896aec1e, DifferentialGeometry 788efe97894474c032de6dfb1289d515f613d15a. [First register](../../investigations/research-progress/REGISTER.md) · [Second register](../research-progress/REGISTER.md) · [Verification](../numerics/PRIMITIVE_INTERFACE_VERIFICATION_20261201.md)

## Compact primitive and the remaining analytic inputs

For the defined integration cochain $I_2$ on the original compact Hausdorff boundaryless smooth manifold, Lean proves
\[
 db=0\quad\Longrightarrow\quad
 \left[I_2 b|_{Z_2^{\rm sm}}=0\ \Longleftrightarrow\ (\exists a\in\Omega^1(M))\ da=b\right].
\]
The edge cochain primitive can be singular as a function of the edge. Subtracting the local one-form integrals gives vertex potentials. Their differences are smooth on whole overlaps and split by a subordinate partition of unity. The checked inclusions, triangle and tetrahedron Stokes, and the actual continuous three-chain replacement supply $H^2_{\mathrm{dR}}(M)=0$ when the original carrier is homotopy equivalent to $S^4$. The proof uses its own smooth structure. [Derivation](../01_pole_space_and_recognition/notes/SMOOTH_PERIOD_PRIMITIVE_20261201.md) · [Public inverse](../../SmoothPoincare/MasterTwo/CompactPeriodPrimitive.lean) · [Independent reading](../reviews/COMPACT_PRIMITIVE_READING_20261201.md)

At $-3<\delta<0$, the remaining analytic arguments of the original normal-end inverse are Fredholmness of the original complex operator at $\delta$, persistence of the represented primal null values, and persistence of the represented formal-adjoint null tests on the closed segment to $-3/2$. The target identifies the underlying continuous linear map with the original marked realization. A1's construction, exhaustion and remainder estimates, A2's global relative recognition and universal existence have their own requirements.

## Signed information across the original first-cap seam

For the marked minus Miller–Schupp $u_1$ and $b_0$ at weight $-3/2$, let $r=P^-dA$, $R=P^+db_0$ and $k_z$ be the degrees $1,\dots,319$ kernel. The isometry $T(P^+dC)=P^-dC$ gives $TR=-r$. The written physical calculation and non-author replay give, at every centre on either closed face and their common corner,
\[
 F_{319}(z)=-\langle w_z,r\rangle
 =\int_{\partial C_1}j^*b_0\wedge j^*w_z
 =\frac{\pi^2}{2}\langle u_1,w_z(p)\rangle_g,\qquad w_z=T k_z .
\]
The outward seam orientation and reversal at the excised pole fix both signs. The physical seam trace vanishes identically on no open piece, and $\|w_z\|_{C_1\setminus U}>1/10000$. These control transmission. The sign of the pole component is still unmeasured. Lean checks the transfer from dense compact test ranges and equal norms, the cutoff limits, the error for a compact dual trial, the complementary radius and the two-face implications. The marked-frame contraction and the factor $\pi^2/2$ are also checked in [Lean](../../SmoothPoincare/MasterTwo/FirstCapPoleSymbol.lean). The physical seam identification and exhaustion limit are written derivations. [Owner calculation](../03_signed_estimates_and_profile/notes/FIRST_CAP_INTERFACE_20261201.md) · [Physical replay](../reviews/PHYSICAL_INTERFACE_REPLAY_20261201.md)

A trial $C$ at a sample gives centre $-\langle r,P^-dC\rangle$ and error at most $\|r\|\,\|k_z-P^+dC\|$. For direct exterior truncation at inverted radius at least 64, add the spatial charge $<1/640$ if that part is omitted. Each face has its own covering radius and interpolation cost. One common sign gives a strict full-patch lower bound $\min_i(m_i-e_i-L_i\eta_i)-1/256$ under the verified full-face assumptions. Degree zero vanishes. The original pair of measured separated directions leaves zero strictly inside its interval. A scalar zero still requires mixed-component clearance, and a nowhere-zero member must pass throughout the original core and end.

## Continuing ownership

| Owner | Result or obligation on the original data |
| --- | --- |
| [01](../01_pole_space_and_recognition/research-progress/REGISTER.md) | B02/E03 now has both de Rham vanishings. Compare the pinned one-weight Fredholm machinery with the original complex realization, its domain, target, and compact perturbation. Preserve both persistence arguments. |
| [02](../02_zero_circles_and_enclosing_spheres/research-progress/REGISTER.md) | Enclose all zeros of the specified member. Independently parametrize the actual compact inside. A relative filling must match the collar and the full original exterior. |
| [03](../03_signed_estimates_and_profile/research-progress/REGISTER.md) | Enclose the signed compact pole component or certify a physical dual mismatch for the fixed member. Charge both face nets, corner and strict tail. |
| [04](../04_marked_currents_and_incidence/research-progress/REGISTER.md) | The shell or both exterior channels must concern the same current, actual degrees and multiplicities. An embedded disk requires a geometric extension. |
| [05](../05_signed_surfaces_and_fillings/research-progress/REGISTER.md) | On the signed #75 shorter $bY$ return the drilled one-piercing disk and marked 25-versus-5 Fox obstruction have different support. Keep the incoming disk, surviving dots, both framed curves and closing handle. [Scientific return](../../../papers/investigations-2/09_embedded_surface_disproof/continuation-notes/CLOSING_DRILLED_SINGLE_Y_20261201.md) |
| [06](../06_boundary_action_and_deformation/research-progress/REGISTER.md) | Every invariant probability on one fixed boundary uses its physical clock. The driven disk gives a negative mean on the specified extended-disk ball, even when its common-disk comparison excludes older adverse witnesses. The fixed-boundary positive controls and the actual native enclosure have their respective hypotheses. [Scientific return](../../../papers/investigations-2/08_last_circle_proof/continuation-notes/02_DIRAC_LIOUVILLE_AFTER_B13_20261201.md) |
| [E54 entry](../../investigations/11_intrinsic_entry_from_marked_exteriors/research-progress/REGISTER.md) | Both complete signed costs exceed $8\pi^2$ on the specified width-$1/15$ trial. Its closed Rayleigh sign and universal strict entry are open. |
| [E54 recognition](../../investigations/09_morse_heights_and_handle_recognition/research-progress/REGISTER.md) | Carry the protected strip, marked meridian, actual upper $D^*$ filling, two relative HMP cancellations and full upper closing on the entered type. |
| [E54 attainment](../../investigations/13_bour_marked_limits_and_attainment/research-progress/REGISTER.md) | The flat Euclidean cap and capped sphere each give $16\pi^2$. A nonflat return requires a connected embedded core, both end buffers, shell estimates, capped topology and the marked positive exterior. |

The universal quantifiers still require that for each smooth homotopy four-sphere there exist a class, a marked pole and one nonzero coefficient that works at every point of that puncture. [Two-edition application replay](../reviews/PRIMITIVE_INTERFACE_REPLAY_20261201.md)

## Continuation prompt

> Resume both Lean editions from this handoff, both registers and the six owners. Preserve the selected lead, ultra effort and pins. Use the checked compact smooth primitive detection and relative smoothing on the original carrier. Begin at single-weight Fredholmness for the original complex marked realization. Match the actual weighted domain and target, ellipticity, limiting operator and perturbation before applying the Fredholm theorem. Keep the comparative primal and formal-adjoint inclusions on the closed segment to the midpoint distinct. With separate ownership, test one signed sample of the transferred first-cap observable through its pole component or a certified compact dual trial on the same weighted correction. Carry the two closed faces, the common corner, interpolation and strict discarded-mode allowance. Retain all three E54 routes and the given-member, fixed-boundary, parametrized-inside, relative-filling and universal obligations. Rebuild and independently replay applications, public signatures, axioms and blueprint marks. Leave edits uncommitted.
