# Two new sphere tests for the project operators

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. CET-B09, R16. Input 909f3d2226d1af1aeb615a6ca3e47133a654603e and working notes 01–03. Lead selection gpt-6.2-astra/ultra, bounded readers gpt-6.2-sol/ultra, independent serving telemetry unavailable. The checked local implications and the external authors' claims have different evidence scopes. [Comparison freeze](../../research-progress/handoffs/38_DECEMBER_PREPRINT_COMPARISON_FREEZE.md) · [Source receipts](../../references/README.md)

The two smooth inputs are a coordinate puncture of a closed spin four-manifold and a framed interior torus with its actual two-sided sewing. An all-class curvature bound on the first can determine the twistor cohomology. On the second, two surfaces can be compared at a common cut. The December 4 manuscripts supply a test of each kind.

## Which result applies to which manifold

| Source and object | Statement used here | Evidence and scope |
| --- | --- | --- |
| Ren–Willis, arXiv:2402.10452v3, revised 18 December 2025 | Theorem 1.1 distinguishes Akbulut's two compact \(-1\)-framed knot traces by the rational \(\mathfrak{gl}_2\) skein lasagna module. | Checked the statement in the [paper the author supplied](https://arxiv.org/html/2402.10452v3#S1). The traces have a boundary and a nonzero second homology class. |
| OpenAI, *Exotic four-spheres detected by Khovanov homology*, 4 December 2026 | Proposition 2.3 gives a homotopy sphere for unit fillings of the two knot bars. For the choices \(X_i\) of Proposition 3.3, Theorem 1.1(1) gives independent ordinary rational classes \(c_j\) for every \(j\ge0\) using \(j\) opposite-oriented pairs of the product-framed polygon-0 torus. The standard closed module has dimension one. | Read the construction, final comparison, injection and scope at their point of use. Theorem 1.1(2) gives a separate connected-sum obstruction. Persistence of these very \(c_j\) after arbitrary connected sum is open in the text. The signed integration theorem and full gluing proof remain external inputs. [Theorem 1.1](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=2) · [Independent reading](../../research-progress/handoffs/40_TORUS_POWERS_AND_OPERATOR_RETURN.md) |
| OpenAI, *The exact Yamabe invariant of an exotic four-sphere*, 4 December 2026 | On the torus-filling sphere \(E\) in this companion paper the authors report \(\sigma(E)=-8\sqrt2\,\pi\), with every class strictly below the supremum. | Inspected OpenAI's own catalogue statement in the release commit and the pinned PDF metadata. The proof body was unavailable to this reading. The underlying nonabelian monopole estimate and nonattainment are imported conditionally. The separate published Lean scope concerns existence of an exotic sphere using a monopole argument. [Release commit, catalogue lines 9308–9310](https://github.com/openai/math/commit/14ea6cac63e09eabec378c78c21b8c106640cc33) · [Companion paper](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026/paper.pdf) · [Lean scope](https://github.com/openai/math/blob/main/lean/docs/381.md) |

The sphere \(E\) and the sequence \(X_i\) come with different measurements. The following estimates on \(E\) use its own cited curvature input. Earlier CET examples retain their existing case records. [Release history](https://github.com/openai/math/blob/main/history.md#december-4-2026)

## A quantitative test in the Yamabe gauge

Take a closed smooth oriented spin four-manifold, positive complex spinors, Riemannian signature, and no connection twist. In each smooth conformal class choose a volume-one Yamabe minimizer \(h\), allowing every minimizer if there are several. Its constant scalar curvature is \(R_h=Y([h])\). Write \(B_h=D_h^-D_h^+\). Orthogonal twistor projection and the Schrödinger–Lichnerowicz formula give an **operator identity** on this bundle,
\[
 4P_h^*P_h=3B_h-R_hI.
\]
Both sides have the same domain on the closed smooth manifold. Taking the smallest eigenvalue with the kernel included preserves the affine shift. This yields a closed spectral expression for the established Yamabe invariant and a separate one-sided spinor bound,
\[
 \sup_h\{3\lambda_{\min}(B_h)-4\lambda_{\min}(P_h^*P_h)\}
      =\sigma(M),\qquad
 \lambda_{\min}(P_h^*P_h)\ge -Y([h])/4 .
\]
The supremum ranges over all unit-volume Yamabe minimizers in all smooth classes. One arbitrary constant-scalar-curvature critical representative in a positive class need not give its minimum. At other volumes multiply each eigenvalue by \(\operatorname{Vol}^{1/2}\). [Yamabe existence and variational normalization, §§3–4, 11](https://math.jhu.edu/~js/Math646/lee-parker.yamabe.pdf) · [RTD operators](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex) · [Spectrum check](../../research-progress/handoffs/43_YAMABE_GAUGE_SPECTRUM_RETURN.md)

On the reported \(E\), each of those twistor eigenvalues exceeds \(2\sqrt2\,\pi\). Their infimum is at least \(2\sqrt2\,\pi\). Conformal covariance of the nullspace excludes a positive twistor at **every** smooth metric on \(E\), including every metric obtained by filling the fixed round cap. This argument needs only a nonpositive Yamabe invariant with strictly negative constant in each class for the kernel exclusion. The stated numerical gap uses the negative upper bound. This provides a separate input to the [twistor–Khovanov calculation](01_RELATIVE_TWISTOR_KHOVANOV_COMPLEX.md) and avoids taking exoticity itself as the premise.

| Project measurement | Standard \(S^4\) | Companion sphere \(E\), conditional on the stated bound |
| --- | ---: | ---: |
| Maximum of relative trefoil cohomology dimension over all compatible fillings | \(32\) | \(24\) at every filling |
| Same maximum with the unknot | \(16\) | \(16\) at every filling |
| Infimum of the closed twistor ground eigenvalue over all volume-one Yamabe minimizers | \(0\) | \(\ge 2\sqrt2\,\pi\) |
| Infimum of the norm of the four-trace filling matrix on a prescribed round collar | \(0\), attained | \(0\), approached with rank four |

The last row follows by shrinking the region containing the smooth core. It explains why finite precision on one metric fails even when the independent all-class obstruction is quantitatively strong. The signed curvature cost also has an explicit reading. Hölder in the Yamabe quotient gives \(Y_-([g])\le\|R_{g,-}\|_2\) for every metric, with equality at a volume-one Yamabe minimizer of a negative class. A sequence of classes approaching the reported supremum therefore gives \(\inf_g\int_E R_{g,-}^2=128\pi^2\), with strict inequality at each metric under the reported nonattainment. In CET's full chiral price, the nonpositive-class Gauss–Bonnet identity in note 04 gives \(\mathscr D(E)\ge32\pi^2\). The earlier inequality \(m\le\mathscr D\) leaves the unrestricted coupled spinor slope undetermined. [All-metric and shrinking-core checks](../../research-progress/handoffs/39_YAMABE_AND_TWISTOR_RETURN.md) · [Fixed-puncture price and normalization](../../notes/04_FIXED_COORDINATE_PUNCTURE.md)

For another specified sphere, an independent all-class bound or a direct positive lower bound for the closed twistor ground eigenvalue in **all** unit-volume Yamabe minimizers would make this test usable. A positive result at one nonround metric on standard \(S^4\) defeats the same inference for a single class. On refined \(Q\) the round value is attainable by its independently established smooth type. The original cap and loop can both be present on the standard carrier. The spun Poincaré and Higman controls exclude a global positive twistor for their own group reasons. An all-class negative Yamabe estimate on either would need its own proof. [Controls](01_RELATIVE_TWISTOR_KHOVANOV_COMPLEX.md)

## How much of a torus can one operator detect?

On the cuts for \(X_i\), the paired torus represents the function \(t(\gamma)=(\operatorname{tr}H)^2/\det H\) of a projective holonomy around the polygon circle. Lemma 10.1 gives variation in the matched coefficient ring. Theorem 13.1 injects the relevant positive sector after sewing to the vacuum on the other piece. The proof compares two images in the same sewn cohomology, \(c_j\) from the closed filling and \(t^j\) from the scalar ring. Multiplication is taken in the latter. A proof that these specific images agree carries more information than a computation on a local representation variety. [Cut and matching convention, §1.2](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=4) · [Theorem 13.1 and proof of Theorem 1.2](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=167)

If a fixed endomorphism \(Q\) of an \(n\)-dimensional space over the constant field represented one paired insertion and iteration represented the rest, Cayley–Hamilton would impose a relation of degree at most \(n\). The relative twistor action even has \(N_g^2=0\). Either can carry a two-class test. To carry all \(c_j\) faithfully, the evaluation needs room for unboundedly many independent images, such as the functions of a variable base point in the preprint. A finite-rank module *over that function ring* can have this property.

For just \(c_0,c_1\), suppose an evaluation through signed sewing takes values in \(k[\epsilon]/(\epsilon^2)\) at one fixed \(k\)-point of a matched family, in characteristic zero. If the two outputs are \(q_0+\epsilon q_1\) and \(p_0+\epsilon p_1\), linear independence over \(k\) follows from
\[
                         q_0p_1-q_1p_0\ne0 .
\]
With vacuum normalized to \(1\) this reads \(dt(\dot A)\ne0\). On standard \(S^4\) every ordinary closed class is a scalar multiple of the vacuum, so every compatible evaluation has zero determinant. This would be sufficient to distinguish a carrier **if** the smooth operator produces the same signed classes or its own equally well-defined ambient theory with the required standard comparison. Ordinary flat holonomy on the closed simply connected carrier is trivial. Already on the four-cap exterior in the preprint the two torus directions die in its fundamental group by Proposition 2.3. A globally flat field there gives the constant value \(4\) on those loops. The varying holonomies of the source live on different cut pieces before sewing. [Topology of the actual exterior](https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology.pdf#page=19) · [Two-class check and its limitations](../../research-progress/handoffs/40_TORUS_POWERS_AND_OPERATOR_RETURN.md)

The most promising next test uses the actual strand meridian on one knot bar. Its trace is one of the paper's polygon coordinates. The [compact calculation](05_COMPACT_HOLONOMY_ON_THE_KNOT_BARS.md) shows exactly when the proposed meridional boundary condition kills its first derivative, and gives a sharp condition for a revised one.
