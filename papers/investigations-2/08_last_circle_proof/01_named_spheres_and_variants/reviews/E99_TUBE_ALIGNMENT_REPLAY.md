# E99 · Independent replay of whole-tube alignment

29 November 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Root is the non-author reader of E97; selected lead retained, actual serving variant/effort unavailable. Input `e6c4d628cb148247432b0b9ee0932d7398b1365f`. Working smooth oriented four-dimensional calculation, no Lean establishment. [Frozen request](../research-progress/handoffs/REQUEST_E96_E99_LATITUDE_AND_ALIGNMENT_20261129.md) · [Sole register](../research-progress/REGISTER.md).

## Independent reconstruction

I reconstructed the spin comparison and relative tube-cover argument from CERT E06/E09, the one-belt ambient construction, E91/E93, and E88/E89 before reading the E97 note. Producer messages identified the constant orientation correction and clarified the distinction between an isotopy and replacement of the pair; those details are explicitly checked below. The earlier signed genus-one rank theorem and ESD E73/E74 rotated-cap comparison remain shared premises.

### The actual auxiliary frame and the two original frames

In the planar F, cutting along an arc between the holes gives its boundary sum of two annuli. Thickening by D³ gives a boundary connected sum of two rounded S¹×D⁴ pieces. In one annulus use polar angle around its hole and the radial interval as product coordinates. Its fixed-cross-section core, with transverse frame given by the planar radial direction and two sphere tangents, is precisely a product-framed auxiliary generator. Moving its radius to the displayed L_x or L_y circle and holding the sphere point at colatitude 1/2, longitude zero gives the representative in the [one-belt construction](../../../07_counterexample_tests/notes/ONE_BELT_TRANSFER.md). This is a choice of that explicitly permitted product auxiliary model, not a change to an original handle framing.

The stabilized frame along this auxiliary circle rotates once in the planar factor. Its spin lift ends at the negative of its starting point, the same sign as the disk-boundary frame for the attached cap. The Euclidean reference spin therefore extends this auxiliary surgery. CERT E06/E09 independently give the same extending sign for either original coordinate frame: contract the planar tangent component, keeping its positive spherical longitude component, and the remaining sphere frame rotates once. The retained original cap also extends that reference spin. The resulting ordinary ball has a unique spin structure, whose restriction is consequently this reference one. One cannot omit the auxiliary-frame step and infer that conclusion merely from unmarked standard-ball recognition. A full auxiliary turn would change the restriction.

The E91 annulus is the companion annulus of the +2-twisted double. Its surface push-off has even difference, two turns, from the Seifert-zero framing. The latter, completed by the inward fourth direction, has the bounding spin sign: the zero framing extends across a Seifert surface and its boundary carries the disk-bounding spin circle. Two turns have trivial class in π₁(SO(3)). Thus the E91 even tube and each target original tube have matching orientation-compatible normal-framing parity.

Freely homotopic oriented embedded circles in this ordinary ball can be joined by an isotopy relative to the outer collar: a generic parametrized homotopy has no spatial double points, since the distinct-pair-plus-time domain has dimension three and equality in the four-manifold has codimension four. The derivative-zero condition also has negative expected dimension. The homotopy stays off the protected collar. Extend its velocity through a tubular neighborhood to obtain an ambient isotopy; matching framing classes permit a further tubular adjustment and radial rescaling. This is the same elementary curve argument already supplied in the one-belt source. It says nothing about isotopy of surfaces with different knotting.

Let Φ be E91's positive chart and Φ_i the original raw chart. There is a necessary constant sign correction: Φ_i is negative in ordered (t,w₁,w₂,w₃), whereas Φ is positive. Set L=diag(1,1,−1). The framed transport can therefore be chosen with

`h ◦ Φ(t,v) = Φ_i(t,Lv)`

on the selected closed tube, including its collar (with a positive constant radius rescaling if the chosen original tube is smaller). L is just the coordinate identification with CERT's declared tangent-first normal frame; it is not a full turn or a change of either native framing. Reversing this constant sign would incorrectly make h orientation-reversing.

### Original seam character after transport

Define the actual partially placed surface G_i=h(G^(0)) in the fixed ordinary comparison ball. The original seam time loop at a fixed sphere point away from the two endpoints pulls back to a time loop at a fixed point of the E91 seam. All such fixed-point loops are homotopic through the punctured sphere in its product seam. In particular the constant L sends the north point to the south point but adds no meridian. The E91 exterior character on that time loop is zero. Thus the original ordinary character is actually

`alpha(ell_i)=0`

for these two partial placements. This computation uses a justified transport to the original chart; the local bit on an unspecified surface cannot supply it. The resulting whole-tube intersection is a product with the knotted arc J° (up to L), and the transported complement of the annulus is connected. Auxiliary-belt clearance is not proved. These are partial placements, not either required reverse placement.

### Why this interaction fails the clean-annulus test

The even branched tube is S¹×M, where M is the punctured double cover of the positive-positive trefoil sum. E91/E93 give H₁(M;Z)=(Z/3)². Its actual integral first group is therefore Z⊕(Z/3)². The seam cover is S¹×S², and its first group includes the free Z summand by the fixed branch-end section. A clean trivial-arc product annulus has tube cover S¹×B³ and first group Z. The two pairs cannot be equivalent relative to the boundary. This excludes every boundary-fixed ambient isotopy supported inside the tube, even one mixing time and fiber coordinates. It does not forbid replacing the surface by a different annulus.

For that different-pair operation, keep the transported exterior and replace the branch inside the tube by a clean annulus with the prescribed radial ends. The exterior cover has H₁=0 by E91's Mayer–Vietoris elimination of the old trivial tube; transport preserves this. The seam-to-clean-tube map is the primitive isomorphism Z→Z, with connected degree-zero gluing. Mayer–Vietoris gives total H₁=0 after replacement. Consequently such a repaired pair cannot satisfy all reverse hypotheses: in the actual even sector, the original native-cap theorem forces ordinary mod-three rank at least two. The local replacement is possible but cannot complete the requested reverse. The sector-one statement, if used for another placement, requires ESD's separate rotated cap and its own T₁ and marked axis; it is not obtained by substituting the original native group.

The aligned original pair still has ordinary H₁=(Z/3)² and zero integral boundary map. A successful different placement of this pair would still require its own sector s, r_s=3, b_s nonzero modulo 3T_s, and d_s in the cyclic subgroup generated by b_s. None of these necessary group conditions supplies the missing geometry.

## Scope and comparison status

The candidate support genuinely coincides with a reverse-surgery tube. The failure is that its entire knotted arc cannot be the required clean arc. No conclusion here excludes a placement in which a short trivial subarc crosses the original tube while the knotting extends outside it, possibly also interacting with the auxiliary region. Such a placement must control both the actual original seam and auxiliary-belt clearance. Both native framed belts, the reflected signed collar, and both opposite prism framings remain unchanged.

The completed E97 note was read after this reconstruction. Its explicit planar product auxiliary model, positive transport with constant L, original seam computation, cover distinction and different-pair replacement calculation agree. Its more detailed proof of the Seifert-zero spin sign uses the odd boundary tangent winding 1−2g, agreeing with the bounding-spin argument above. The exact companion-annulus diagonal entry +2 was independently checked in Balm–Friedl–Kalfagianni–Powell, proof of Corollary 7.1, p. 250 (PDF p. 16), for their positive n-twisted Whitehead plumbing at n=2. No cosmetic-crossing theorem is imported. [Primary matrix passage](https://users.math.msu.edu/users/kalfagia/BFKPgenus.pdf#page=16). Final producer SHA-256 is `ac4da932fd9f803964ac6dae83507ff1c3642d5ee676c03fc9b1a72bdcf0d885`. The [return](../research-progress/handoffs/RETURN_E99_20261129.md) records identities and the independent versus shared scope.
