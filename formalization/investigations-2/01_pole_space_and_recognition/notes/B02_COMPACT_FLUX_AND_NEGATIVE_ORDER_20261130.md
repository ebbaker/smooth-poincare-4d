# Compact Hodge tests at the marked pole

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra, bounded helpers configured GPT-6.2 Sol/ultra. Actual serving settings unavailable. Input checkout 6f2dc19bfafd8acd4351a652b9194feb419c966d. The hypotheses are those of the [original compact weak field](../../../SmoothPoincare/MasterTwo/WeightedCompactDistribution.lean) and the [A1 midpoint argument](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md).

## The measured field in the original chart

Take an oriented smooth closed Riemannian four-manifold with its given normalized top form, metric g and marked point p. Let F be the given weak negative two-form. In any smooth chart c centred at z choose a closed coordinate ball in its target, with interior B. Write q=c⁻¹(x), D=dc at q and J for the positive compact Riemannian density including the model Haar factor. For either the signed wedge coefficient or the two-form metric pairing A, form the scalar density

$$
K_A(x;\xi,\eta)=J(x)\, A_q\big((\xi\circ D)\wedge(\eta\circ D),F(q)\big).
$$

Continue each coordinate linear functional smoothly from a neighborhood of the closed ball. The test one-form given by one continued function times the differential of the other has derivative equal to their wedge. Its compact tests prove Lebesgue integrability on B for each constant-covector entry. This argument also gives measurability of the scalar entries from the tested pairings. A scalar test ψ with support closed in the model and contained in B extends smoothly by zero outside the chart. Testing ψ times a continued coordinate differential gives

$$\int_B K_A(x;d\psi(x),\eta)\,dx=0.$$

Both equalities hold at z=p with no restriction on ψ(0). Transport to the original restricted volume uses the actual chart maps in both directions and the same J. [Chart proof](../../../SmoothPoincare/MasterTwo/CompactHodgeChartTests.lean)

## Symbol and identification of the field

Fix a nonzero real covector ξ. Pullback by D keeps it nonzero. The scalar and normalized negative components of the previously checked physical gauge symbol at this covector form a surjective map onto the scalar plus negative fibre. Given a negative B, choose a preimage of (0,B). If all the signed wedge evaluations against ξ∧η vanish, the normalized pairing gives its squared norm as zero. Thus the symbol detects B. On each ball it suffices to compare the four coordinate directions for η. Taking four almost-everywhere equalities simultaneously, linearity gives equality on all directions and the inverse chart gives F=G almost everywhere for the **original** restricted Riemannian volume. This conclusion concerns two negative fields and does not require measurability of a candidate global gauge derivative. [Physical symbol and a.e. theorem](../../../SmoothPoincare/MasterTwo/CompactHodgeSymbol.lean)

Extend the real density from B by zero and complexify. Its Fourier transform has norm bounded by the L¹ norm. Since the dimension is four, the integral of (1+|k|²)⁻³ is finite. The resulting weighted L² Fourier transform represents the Bessel potential of order −3 of this distribution. For Lebesgue measure and the library Fourier convention, the energy bound is

$$
\int (1+|k|^2)^{-3}|\widehat K(k)|^2\,dk
\leq \left(\int_B |K(x)|\,dx\right)^2
      \int (1+|k|^2)^{-3}\,dk .
$$

This yields actual tempered-distribution membership in H⁻³. The checked flat gain uses the Bessel identity of order two, with the library factor (2π)⁻². If u and Δu belong to Hˢ, then u belongs to Hˢ⁺². In particular u in Hˢ and Δu in Hˢ⁻¹ give Hˢ⁺¹. These statements apply to global tempered distributions with their actual distributional Laplacian. The chart equation was tested on the interior of B. Differentiating the sharp zero extension can introduce terms at its outer boundary. [Fourier estimate](../../../SmoothPoincare/MasterTwo/CompactHodgeFourierEntry.lean) · [Flat gain](../../../SmoothPoincare/MasterTwo/CompactHodgeFlatGain.lean) · [Application to the physical flux](../../../SmoothPoincare/MasterTwo/CompactHodgeInterior.lean)

## The cutoff and the normalized square

For the given full-ball test, insert χψ with smooth χ supported in the ball. The localized flux paired with dψ integrates to minus the integral of ψ times the flux paired with dχ on all of the model. Both integrands are Lebesgue integrable. Where χ equals one on a smaller ball the original and localized coefficients agree at every point, and the cutoff error is zero there. [Localized tests](../../../SmoothPoincare/MasterTwo/CompactHodgeLocalizedFlux.lean)

For each fixed η and either physical pairing, let aᵢ=χK(dxᵢ,η) and k=K(dχ,η). The library distributions are the complexifications of these actual Lebesgue integrable functions, with the positive Riemannian chart Jacobian still inside K. Lean proves ∑ᵢ∂ᵢT(aᵢ)=T(k) in the full complex Schwartz dual, with aᵢ and k all in H⁻³. The derivative's test-function sign cancels the weak localization sign. On the smaller ball where χ=1, k vanishes pointwise and all four columns equal their original measured entries, including at the center. This controls the localized divergence at the initial order; recovering all first derivatives requires the remaining variable-coefficient estimate. [Tempered flux](../../../SmoothPoincare/MasterTwo/CompactHodgeTemperedFlux.lean) · [Checked return](../research-progress/handoffs/RETURN_M2F_01_TEMPERED_FLUX_20261130.md)

For the unscaled signed wedge row, let v represent η ↦ wedge(ξ∧η,B) under the physical cometric, with B in the actual negative fibre. If σ is the normalized physical gauge symbol, the compiled identity is σ(ξ)v = −(√2/2)|ξ|²(0,B) and |v|² = |ξ|²|B|²/2. Choose a with σ(ξ)a=(0,B). The checked bilinear square on its source and the negative pairing formula give v=−(√2/2)|ξ|²a. Thus the norm is exact for this slot, even before choosing a coordinate basis. The chart flux also includes its Jacobian and the pulled-back frequency. [Principal square](../../../SmoothPoincare/MasterTwo/CompactHodgeFluxSquare.lean)

## Across-pole conclusion in classical analysis

Here is a direct route at the integrability actually available. On a smaller chart ball the six coordinate wedges are a smooth basis of the two-form bundle. The metric pairing matrix is invertible and the density strictly positive. Inverting this smooth matrix on compact subballs shows that the physical components of F are locally integrable and determine a distributional section. The weak wedge equation is dF=0 by the definition of the exterior derivative of a current. Negative chirality for the smooth normalized star gives δF=0. Equivalently a three-form test for dF can be written as the star of a one-form test, and the weak metric equation gives the one-form tests for δF.

Place that field in degree two of the **full complexified exterior bundle**, with zero in the other degrees. Let P=d+δ act on the entire graded bundle. Its principal symbol in the oscillatory convention is i times exterior multiplication by ξ minus i times contraction by ξ-sharp. The exterior/interior anticommutator gives its square |ξ|² times the identity. Thus P acts between equal-rank bundles, is elliptic at every nonzero real cotangent vector, has smooth coefficients, and PF=0 distributionally on a whole neighborhood of each point. The vector-bundle elliptic regularity theorem gives an empty singular support. The real degree-two part of the resulting smooth section agrees with the original locally integrable field almost everywhere because equal regular distributions have equal densities almost everywhere. Its distributional closedness is classical closedness for a smooth form. Smooth local representatives agree on overlaps by full support of the Riemannian volume and glue on M. This argument does not use compact H² vanishing, a weighted inverse, or an a priori L² estimate at the pole. [Dyatlov, §14.3.3 and Theorem 15.23](https://math.mit.edu/~dyatlov/18.155/155-notes.pdf#page=206) · [A1 compact removal](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md)

## Lean dependency

The manuscript argument above uses vector-bundle distributional elliptic regularity as an external theorem. There is no import of that theorem in the verified Lean application. The proven gluing equivalence admits local smooth **closed** representatives on actual open submanifolds and compares them in the original restricted or induced volume. The marked inverse now consumes this local supplier directly. A constructive next implication is an interior variable-coefficient gain for the same Hodge system. With nested cutoffs χ, χ₁ (χ₁=1 near the support of χ), one needs χF in Hˢ⁺¹ from χ₁F and χ₁PF in Hˢ, beginning at s=−3. A proof using a frozen operator must estimate multiplication by the smooth coefficient differences and the cutoff commutator at those negative orders, transfer between flux and physical coordinates, and retain the correct volume. Iterating first to order zero would justify an interior L² bound. Higher regularity must be for the two-form system. The previously checked one-form Green theorem has a different field and test system. [Gluing](../../../SmoothPoincare/MasterTwo/CompactHodgeGerms.lean) · [Updated inverse](../../../SmoothPoincare/MasterTwo/CompactHodgeInterior.lean)
