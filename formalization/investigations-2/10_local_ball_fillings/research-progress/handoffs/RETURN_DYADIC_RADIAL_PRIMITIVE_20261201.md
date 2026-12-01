# QAF-F10-E02 · Radial transport of the inner primitive

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E assignment specifies `gpt-6.2-sol` at ultra effort. Exact serving settings are unavailable. Baseline `d3a456c74437608f191a2c637e851ba4aa91aa0f`. The ball-filling section's 1 December Git blob is `4a3643f7b428e49e70e662b4ac0bc6f01343a342`. [Manuscript, one dyadic shell](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) · [Owner register](../02_REGISTER.md)

## Full model-cylinder derivative

Let $U$ be open in a real normed space, let $J$ be an open convex radial interval containing $s$, and let $\eta$ be an actual smooth closed real two-form on $U\times J$. The horizontal restriction at $r$ is $b(r)$. Define $p(r)_x(v)=\eta_{(x,r)}((0,1),(v,0))$. For a smooth initial one-form $a_s$ with $d_Ua_s=b(s)$, the checked primitive is
\[
 a_{(x,r)}(v,u)=a_{s,x}(v)+\int_s^r p(t)_x(v)\,dt.
\]
The variable-endpoint Bochner integral is smooth jointly on $U\times J$ by affine reparametrization to $[0,1]$. For $s\le r$ in $J$, radial differentiation gives the full mixed coefficient $p(r)$. Spatial differentiation gives $b(r)-b(s)$, using $\partial_t b=d_Up$ from the signed cylinder identity and the fundamental theorem of calculus. Restriction to the horizontal slice commutes with the exterior derivative, and the horizontal and mixed coefficients determine a two-form by bilinearity and alternation. `extDeriv_radialCylinderPrimitive` concludes $da=\eta$ on that band. [Lean implementation](../../../../SmoothPoincare/QAF/DyadicRadialPrimitive.lean) · [Cylinder and parameter-integration return](RETURN_SPHERE_HOMOTOPY_20261201.md)

## Dyadic size estimate

For $0<s\le r\le2s$ and $\varepsilon\ge0$, the hypotheses are $\lVert a_s\rVert\le\pi s^2\varepsilon$ and $\lVert p(t)\rVert\le t\varepsilon$ for every $s\le t\le r$. The declaration `dyadicRadial_primitive_norm_bound` proves
\[
 r^{-1}\left\lVert a_s+\int_s^r p(t)\,dt\right\rVert\le\pi s\varepsilon .
\]
The proof integrates $t\varepsilon$, then uses $(r-s)(\pi s-(r+s)/2)\ge0$. It is a normed-space estimate with the angular-to-physical factor written explicitly as division by $r$. [Lean implementation](../../../../SmoothPoincare/QAF/DyadicRadialPrimitive.lean)

For the application on a marked ball, the polar pullback of $\Omega=dA_e-F_0$ must be supplied on the actual sphere cylinder, and the models must be identified with its angular charts. The polar derivative gives the input $\lVert p(t)\rVert\le t\varepsilon$ and the physical angular factor $r^{-1}$. The same-exterior inner primitive is available. The single-valued difference gauge on an open shell, smooth cutoff with the required derivative bound and plateaus, and ambient positive replacement still enter the full dyadic filling proof. [Same-exterior initial primitive](../../../../SmoothPoincare/QAF/DyadicShellFilling.lean)

## Independent readback of the inner primitive

Read back `exists_roundSphere_primitive_le_pi_mul` and `OrdinaryCut.exists_dyadicInnerPrimitive` in an independent import of `DyadicShellFilling`. The first uses a smooth closed degree-two form on the full angular sphere and $s>0$. Its norm is defined by the actual derivative of the physical radius-$s$ embedding in every tangent slot. The radial lift through the punctured quaternionic model preserves closedness. Its rotation sweep preserves spatial lengths and has speed at most $\pi$ at unit radius. The total Borel logarithm choice takes values in a compact generator space. The signed primitive uses the negative time contraction integral, with endpoint zero equal to the original form and endpoint one forced to vanish by the two stabilizer half-turns. The physical comparison inserts $s^2$ for the two-form and $s$ for the primitive's single tangent slot, yielding $\pi s$. [Sphere primitive](../../../../SmoothPoincare/QAF/RoundSpherePrimitive.lean) · [Averaged sweep](../../../../SmoothPoincare/QAF/SpinHomotopyIntegral.lean)

The second theorem uses the given shell witness `QualifyingShell C E F₀ s`. It retains its strict $(1+2\pi)\varepsilon$ comparison and its bound on $dA_e-F_0$ throughout the inclusive dyadic shell. The derivative of the returned angular primitive equals the inner restriction `shellSphereError ... E F₀` of that same marked exterior. Both public declarations report `[propext, Classical.choice, Quot.sound]`. [Same-exterior theorem](../../../../SmoothPoincare/QAF/DyadicShellFilling.lean)

## Pinned verification

Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The targeted `lake build SmoothPoincare.QAF.DyadicRadialPrimitive` passed with 3,581 jobs. A temporary import replay ran `#check`, `#print`, and `#print axioms` on the eight public declarations in the module and on the companion `hasDerivAt_cylinderHorizontal_of_closed`. Each axiom report is `[propext, Classical.choice, Quot.sound]`. The source SHA-256 is `1e592d03a401b71de2d4f51f273b0572f9f102965194a5febd3270c7f8dc14a9`.
