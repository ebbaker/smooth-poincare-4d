# SP4-GHM · Source and inspection record

## Initial research and the stabilized level

2 December 2026, America/New_York. The primary versions below supplement the setup reading. The named native inputs are SHC E14, E16, E17, E19, E23 and E24 at their dated working-tree versions; E02/E06 give individual hashes or source pointers. Lead intake at `25a39d80f080d30d889651fe044e2356d4992442`; the shared checkout then advanced to `f2025325bd03323e2e1ec3e1657fd425061109bc`. [Canonical source catalog](../../../../references/README.md#five-dimensional-handles-and-the-coordinate-puncture) · [SHC source receipt](../../08_last_circle_proof/03_smooth_handle_cancellation/references/README.md)

- Auckly, Kim, Melvin, Ruberman and Schwartz, *Isotopy of surfaces in 4-manifolds after a single stabilization*, arXiv:1708.03208v1, 10 August 2017. Inspected §2, pp. 1–3. In a simply connected smooth four-manifold the theorem treats oriented closed homologous same-genus surfaces with simply connected individual complements. The ordinary class admits the even stabilization; the characteristic case has a different stabilization. The proof uses the new factors to build a common geometric dual. In the n=0 case of the corollary, surgery recovers the pairwise nondiffeomorphic original manifolds. Example 1 gives the knot-surgery family. These are the sources for the existence input and the general obstruction to automatic singleton descent. [Primary theorem, proof and examples](https://arxiv.org/pdf/1708.03208v1) · [E07](../reviews/E07_STABLE_TRANSFER_REPLAY_20261202.md) · [E10](../reviews/E10_SINGLETON_AND_DESCENT_20261202.md)
- Milnor, *Lectures on the h-Cobordism Theorem*, §5, Theorem 5.4 (1965). One transverse trajectory permits adjacent cancellation with small support. Gabai, *The 4-dimensional light bulb theorem*, Theorem 1.2, uses homotopic embedded spheres in an orientable four-manifold with no 2-torsion in its fundamental group and a common transverse sphere. The application here supplies that sphere in the appropriate exterior. A fixed neighborhood requires matching local germs. The product of spheres in the new summand is taken with the even framing. [Milnor §5](https://www.math.auckland.ac.nz/~hekmati/Books/Milnor2.pdf) · [Gabai offprint](https://web.math.princeton.edu/facultypapers/Gabai/Light.Bulb.pdf) · [Native source replay](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E24_LAST_REVIEW.md)
- Durst, Geiges and Kegel, *Handle homology of manifolds*, published 2019 and arXiv:1811.09055v2, §4.1, Figure 5, for slides as framed sums on distinct same-index handles. Gabai, Naylor and Schwartz, author copy dated 1 August 2023, proof of Theorem 4.3, steps 4–7, identifies tubing at a geometric dual with the upper and reverse lower handle slides. Powell and Ray, §11.2.1, are used only for the clean framed Whitney move. The inherited receipt also distinguishes the pagination of the chapter and the full book. [Durst–Geiges–Kegel](https://arxiv.org/pdf/1811.09055v2) · [Gabai–Naylor–Schwartz](https://web.math.princeton.edu/facultypapers/Gabai/Doubles.Gluck.pdf#page=20) · [IWP source record](../../08_last_circle_proof/03_smooth_handle_cancellation/01_inherited_whitney_pairs/references/README.md) · [Exchange replay](../reviews/E08_EXCHANGE_AND_RELATOR_REPLAY_20261202.md)

The ordinary product conventions use the [ACP source receipt](../../14_andrews_curtis_and_handle_presentations/references/README.md). The sharp exponent-row argument in the new draft proves the necessary projective-line normal-form fact directly. Use the source-specific [E01 return](../notes/E01_FRAMED_LAP_20261202.md) and [E03 replay](../reviews/E03_FRAMED_LAP_REPLAY_20261202.md) for the extent of the marked GST lap, and the paper's existing §9–10 record below.

## Setup receipt

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Repository base `25a39d80f080d30d889651fe044e2356d4992442`. Selected research routing is GPT‑6.2 Astra/ultra for the lead and GPT‑6.2 Sol/ultra for bounded execution. The setup helper inherited the parent launch configuration without an explicit model or effort override. The runtime identifies Codex in the GPT‑6 family. The actual serving variant, effort and tier are unavailable. The evidence below comes from checked online passages and the existing project receipts. [Reference workflow](../../../../REFERENCE_WORKFLOW.md) · [Canonical catalog and entries](../../../../references/README.md#five-dimensional-handles-and-the-coordinate-puncture)

## Four-dimensional moves

**`GompfScharlemannThompson2010`, published *Geometry & Topology* 14 (2010), 2305–2347.** In §9 the input is a framed \(n\)-component link in \(S^3\), \(n\geq 1\), whose surgery is \(\#_n(S^1\times S^2)\). Weak Generalized Property R permits both distant auxiliary unlinks and cancelling Hopf pairs. Proposition 9.2 identifies this conjecture with smooth Poincaré for closed homotopy four-spheres admitting a handle decomposition without 1-handles. Its smooth recognition argument uses the upper 3- and 4-handle attachment after producing the unlink. Section 7 relates ordinary framed slides to relator products in the dual presentation. [§7, pp. 2332–2333](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=28) · [§9 and Proposition 9.2, pp. 2336–2339](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=32)

| Surgery-link addition in four dimensions | Direct handle indices on the surgery-link side | Effect on the dual presentation |
| --- | --- | --- |
| Distant 0-framed unknot | Cancelling 2/3 pair | A new free generator \(z\) and its relator \(z\) |
| Distant dotted unknot and its 0-framed meridian | Cancelling 1/2 Hopf pair | One extra trivial relator in the same free group |

In the Figure 9 **left** presentation handlebody, Gompf's auxiliary pair has indices 2/3. Its upside-down four-dimensional description is the 1/2 Hopf pair on the surgery-link side. The bracketed components in Figure 9 **right** describe the ambient surgery boundary. Figures 10–13 reduce this background and identify the two forward link components. For \(k=1\) they give \(L_{n,1}=Q\cup V_n\), where \(Q\) is the square knot and \(V_n=T_{n,n+1}\#\overline{T}_{n,n+1}\). [Figure 9 and §7, pp. 2329–2332](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=25) · [§10, p. 2339](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=35)

## The controlled lap

**GST Proposition 10.1, pp. 2340–2344.** Start with \(L=L'\cup L''\) in an oriented three-manifold \(M\), and let \(M'\) be obtained by surgery on \(L'\). An immersed torus in \(M'\) is foliated by embedded circles \(C_t\). Its generic encounters with \(L''\) occur on finitely many pairwise disjoint fibers outside the surgery solid tori, one point per fiber. The starting fiber \(C_0\) is disjoint from every other fiber and bounds an embedded disk in \(M\) with algebraic intersection \(\pm1\) with nearby fibers. The resulting integer spiral changes in transverse annuli give framed links equivalent by slides after adding one cancelling Hopf pair. The annular framing is tangent to the annulus and transported unchanged outside it. [Proposition 10.1 and Figure 16](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=37) · [Proof and Figure 17](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=38)

In the \(k=1\) control, take \(M\cong S^3\) after the bracketed surgeries. The torus in \(M'\) is formed by tubing the two spheres produced by surgery on the small black \(L'\) along both bracketed curves. Choose a meridian of one bracketed component as \(C_0\). The added 2-handle there has framing \(\pm2\) in \(M\), one twist from the torus framing, and the dotted parallel \(C^*\) stays out of the sweep. The auxiliary handle slides over \(L'\) at filled-solid-torus crossings, while the long black component slides over it at the two transverse intersections. At return, the parallel subtraction gives a 0-framed meridian of \(C^*\). Any other intersections with the dotted spanning disk are cleared by slides over the meridian before removing the pair. [Proof and framing calculation, pp. 2342–2343](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=38) · [Figure 18 and base case, p. 2344](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=40)

The first proposed replay is one decreasing lap on \(L_{3,1}^{*}\to L_{2,1}^{*}\), taking the signed twist boxes \((+3,-3)\to(+2,-2)\). Figure 17 gives the local framing compensation, and Figure 18 supplies the diagram for the four-slide reconstruction described in the text. A complete marked replay would identify the four actual bands, check both framing and inverse transport, and retain the incoming and outgoing boundary identifications. Two further decreasing laps reach \(n=0\). At \(k=1\), Figures 12–13 identify the undotted endpoint with Figure 5, where sliding the square knot over the unknot yields the 0-framed unlink. GST gives the unmarked reduction. The marked lap and the transport through the cancelling pairs are the proposed work. [Figures 12–13](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=27) · [Figure 5](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=6)

## Exact AK(3) and the five-dimensional comparison

**`Gompf1991Killing` and `GayKirby2007LefschetzType`.** At \((n,k)=(3,1)\) GST Figure 9 left reproduces Gompf's framed diagram. GST §7 gives \(b=(ba)^{-1}a(ba)\) and \(a^4=b^3\). In the SPB generator and orientation conventions the ordered pair is \((xyxYXY,x^3y^{-4})\), where uppercase letters are inverses. GST §8 reports that the actual compact four-dimensional body \(K_{3,1}\) is \(D^4\), and §10 reports the added direct 2/3 pair. Publisher metadata for the 1991 article were available. Its original slide sequence remains unreplayed. [Gompf 1991 publisher record](https://doi.org/10.1016/0040-9383%2891%2990036-4) · [GST §8, p. 2334](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=30) · [SPB E02 exact endpoint and markings](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/reviews/E02_AK_THICKENING_20261202.md)

Gay–Kirby §4.1 and Lemma 4.7 identify the unmarked smooth five-dimensional thickening of a balanced trivial presentation with the rounded interval product of a four-dimensional realization. Its boundary is the identity double. Here \(H(\mathrm{AK}(3))\cong (K_{3,1}\times I)_{\mathrm{rounded}}\cong D^5\). Product with \(I\) keeps handle indices. For a geometric 2/3 cancellation in dimension five, the 3-handle's attaching sphere meets the paired 2-handle's belt sphere in one transverse point in the four-dimensional level. The direct four-dimensional 2/3 pair therefore gives an auxiliary 2/3 pair in the product handle description. Gay–Kirby's separate example \(x^4=y^5\) corresponds to the adjacent index after renaming generators. Ordinary Andrews–Curtis equivalence, marked relative cancellation and the unmarked \(D^5\) identification are distinct conclusions. [Gay–Kirby §4.1, Lemma 4.7 and Remark 4.9](https://msp.org/gt/2007/11-4/gt-v11-n4-p03-p.pdf#page=21) · [Investigation 14 realization and source scope](../../14_andrews_curtis_and_handle_presentations/references/README.md#rank-two-and-handle-results) · [Investigation 08 protected handle work](../../08_last_circle_proof/03_smooth_handle_cancellation/README.md)

## Reciprocal presentation and descent on 2 December 2026

Prepared for Edward B. Baker III. Lead routing Astra/ultra, with bounded Sol/ultra readers. Serving details unavailable. Base `fd274ac32958007de87788c1a8a3aaa609b6adc0`. Prefixes below identify working input bytes at integration. The register entry is the R03 input before R04/R05 were appended.

| Input | SHA-256 prefix |
| --- | --- |
| [RESUME_STABLE_ENDPOINT_AND_AUXILIARY_BELT_20261202.md](../continuation-notes/RESUME_STABLE_ENDPOINT_AND_AUXILIARY_BELT_20261202.md) | `93bed407f28ed3a0` |
| [REGISTER.md](../research-progress/REGISTER.md) | `3a8356b65aaadab5` |
| [E07_STABLE_TRANSFER_REPLAY_20261202.md](../reviews/E07_STABLE_TRANSFER_REPLAY_20261202.md) | `0d1e261291a64062` |
| [E10_SINGLETON_AND_DESCENT_20261202.md](../reviews/E10_SINGLETON_AND_DESCENT_20261202.md) | `ca647b1a4c6362e0` |
| [self_dual_pole_forms_and_smooth_poincare.tex](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | `ed139c4af7d0050a` |
| [E14_COLUMN.md](../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E14_COLUMN.md) | `229eb68728d3d3e0` |
| [E17_FINAL_DUAL.md](../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E17_FINAL_DUAL.md) | `e1174e5379714f23` |
| [E23_UPPER.md](../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E23_UPPER.md) | `f9e40e8b3c30b7fb` |
| [common_torus.tex](../../08_last_circle_proof/03_smooth_handle_cancellation/manuscript/common_torus.tex) | `7c341e61dc86045c` |
| [RETURN_E19_RELAXED_DUAL.md](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E19_RELAXED_DUAL.md) | `b500ec50d6390825` |
| [RETURN_E20_THREE_FACTORS.md](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E20_THREE_FACTORS.md) | `02d30bd73031ade5` |
| [RETURN_E24_LAST_REVIEW.md](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E24_LAST_REVIEW.md) | `003088ddd3a8cefc` |
| [FROM_ACM_THREE_POINT_MIXED_RETURN_20261202.md](../research-progress/handoffs/FROM_ACM_THREE_POINT_MIXED_RETURN_20261202.md) | `e3bb6d0af45dd34c` |
| [THREE_INTERSECTIONS_ON_THE_NATIVE_TRACE_20261202.md](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/notes/THREE_INTERSECTIONS_ON_THE_NATIVE_TRACE_20261202.md) | `69935d81f710c845` |

Orson and Powell, *Mapping class groups of simply connected 4-manifolds with boundary*, Journal of Differential Geometry 131 (2025), 199–275. Definition 2.4 (p. 213) specifies a product diffeomorphism with fixed lateral face. Definition 2.11 and Remark 2.13 give the relative variation and its composition with the absolute-to-relative map. Theorem 3.1(1), p. 219, gives injectivity in the smooth relative pseudo-isotopy category for simply connected compact oriented spin four-manifolds. Here the relative spin group is zero and the relative variation vanishes. A smooth level-preserving path on this exact middle level is a further requirement. [Journal text](https://www.maths.gla.ac.uk/~mpowell/JDG-131-1-a6-Orson.pdf#page=21) · [DOI](https://doi.org/10.4310/jdg/1755544135)

AKMRS §2 and Gabai Theorem 1.2 are used in the inspected versions above. For the embedded disk the prescribed seam is on the reference sphere T. The homotopy moves a proper arc off A in four dimensions. Boundary twists into the moving sheet alter the relative Whitney framing and may add moving-sheet hits. [Powell and Ray, §15.2.2, Figure 15.4](https://people.math.ethz.ch/~dkosanovic/24-FS/DET-book-chapter-15.pdf#page=4) · [E18 construction](../reviews/E18_TWO_PIERCED_GUIDES_20261202.md) · [E20 replay](../reviews/E20_ANCHORED_BAND_DISK_20261202.md)

## The marked stabilization fiber and the reciprocal disk collars

For Edward B. Baker III, 2 December 2026 working session, checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The register hash is the pre-integration R05 text. Master 2 §8 concerns the one-birth minimum and its singleton criterion. ACM supplies both the three-point mixed return and a later HNN argument for its own ordered pair. The new calculations use the reciprocal pair and its own signed meridians.

| Input read | Working SHA-256 prefix |
| --- | --- |
| [REGISTER.md](../research-progress/REGISTER.md) | `68510abc1bfc35ed` |
| [RESUME_DESCENDED_SPHERE_AND_THREE_POINT_TRACE_20261202.md](../continuation-notes/RESUME_DESCENDED_SPHERE_AND_THREE_POINT_TRACE_20261202.md) | `1effaf04e958b742` |
| [reciprocal_presentation.tex](../manuscript/reciprocal_presentation.tex) | `4188ecf5ef35b050` |
| [self_dual_pole_forms_and_smooth_poincare.tex](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | `ed139c4af7d0050a` |
| [FROM_ACM_THREE_POINT_MIXED_RETURN_20261202.md](../research-progress/handoffs/FROM_ACM_THREE_POINT_MIXED_RETURN_20261202.md) | `e3bb6d0af45dd34c` |
| [TO_SHC_GHM_NSV_NATIVE_GUIDES_20261202.md](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/research-progress/handoffs/TO_SHC_GHM_NSV_NATIVE_GUIDES_20261202.md) | `b76c7a202c1f33db` |
| [NATIVE_WHITNEY_GUIDES_AND_CORNER_SPHERES_20261202.md](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/notes/NATIVE_WHITNEY_GUIDES_AND_CORNER_SPHERES_20261202.md) | `d1e904352d883e6f` |
| [E12_INDEPENDENT_NATIVE_GUIDE_REPLAY_20261202.md](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E12_INDEPENDENT_NATIVE_GUIDE_REPLAY_20261202.md) | `6b157c94f6cab8a6` |
| [E13_EXTERIOR_AND_TOPOLOGICAL_DISK_20261202.md](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E13_EXTERIOR_AND_TOPOLOGICAL_DISK_20261202.md) | `d93ed6af7eaaed9c` |
| [E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E14_CORNER_SPHERE_AND_MERIDIAN_20261202.md) | `9fe7c8e33694c0bb` |
| [E11_FACTOR_TRACK_20261202.md](../reviews/E11_FACTOR_TRACK_20261202.md) | `45f2bbf74627a5ab` |
| [E12_NECK_EXCHANGE_20261202.md](../reviews/E12_NECK_EXCHANGE_20261202.md) | `3271c26c7a94c339` |
| [E13_INTERCHANGE_CLASSES_20261202.md](../reviews/E13_INTERCHANGE_CLASSES_20261202.md) | `bc2fc6d5da4a5689` |
| [E14_PSEUDOISOTOPY_TRACE_20261202.md](../reviews/E14_PSEUDOISOTOPY_TRACE_20261202.md) | `bfd4395a87efe77b` |
| [E15_REPLAY_DESCENDED_ENDPOINT_20261202.md](../reviews/E15_REPLAY_DESCENDED_ENDPOINT_20261202.md) | `2d528ef7e1d7315a` |
| [E16_RECIPROCAL_WHITNEY_20261202.md](../reviews/E16_RECIPROCAL_WHITNEY_20261202.md) | `cebc0f42ea11188e` |
| [E17_ACM_THREE_POINT_INTAKE_20261202.md](../reviews/E17_ACM_THREE_POINT_INTAKE_20261202.md) | `68da8de6609ee74e` |
| [E18_TWO_PIERCED_GUIDES_20261202.md](../reviews/E18_TWO_PIERCED_GUIDES_20261202.md) | `461a15d7832982a1` |
| [E19_DESCENDED_SINGLETON_20261202.md](../reviews/E19_DESCENDED_SINGLETON_20261202.md) | `f06497590e35dff3` |
| [E20_ANCHORED_BAND_DISK_20261202.md](../reviews/E20_ANCHORED_BAND_DISK_20261202.md) | `34caef5feb517f26` |
| [E21_INTEGRATED_ENDPOINT_REPLAY_20261202.md](../reviews/E21_INTEGRATED_ENDPOINT_REPLAY_20261202.md) | `3a1b7ca3c4c33838` |

Giansiracusa, arXiv:math/0510599v4, Propositions 3.1 and 3.7 and Lemma 3.6, gives the boundary-twist capping kernels for connected sums of sphere products. Gabai, Theorem 1.2, needs a common geometric dual to the two homotopic embedded spheres. The normal-circle tubes and Whitney twists use the smooth local models of Singh §2.2 and Powell–Ray §15.2.2. Orson–Powell’s stable mapping class computation allows an unspecified number of stabilizations. The specific additional-birth statement here uses the two compatible plumbing exchanges. [Giansiracusa](https://arxiv.org/pdf/math/0510599#page=11) · [Gabai](https://web.math.princeton.edu/facultypapers/Gabai/Light.Bulb.pdf) · [Singh](https://arxiv.org/pdf/2111.15658#page=8) · [Powell–Ray](https://doi.org/10.1093/oso/9780191876929.003.0015) · [Orson–Powell](https://doi.org/10.4310/jdg/1755544135)

Launch receipt for R06–R08. The selected lead remained GPT-6.2 Astra/ultra. The six existing readers were originally launched with the explicit model and effort arguments GPT-6.2 Sol/ultra. Each new finite assignment resumed its reader under that launch. Reader headers that describe inheritance from the lead are inaccurate as descriptions of the launch arguments. Neither the reader nor lead has an independent serving-variant or effort readout. The local Git baseline and working input hashes above identify the scientific inputs separately.

## Relative braid and framed sweep on 3 December 2026

For Edward B. Baker III, checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The GHM register hash below is the R08 input. The individual readers resumed their explicitly selected Sol/ultra configurations on disjoint finite requests. The selected lead remained Astra/ultra. Serving variant, effort and tier were unavailable independently. The earlier launch clarification applies to the new review headers.

| Working input | SHA-256 prefix |
| --- | --- |
| [REGISTER.md](../research-progress/REGISTER.md) | `a107849c585082df` |
| [RESUME_PLUMBING_COMPONENT_AND_SECONDARY_DISKS_20261202.md](../continuation-notes/RESUME_PLUMBING_COMPONENT_AND_SECONDARY_DISKS_20261202.md) | `bceb574a460834c5` |
| [plumbing_minimum.tex](../manuscript/plumbing_minimum.tex) | `de2de3702d0817c3` |
| [anchored_disk_intersections.tex](../manuscript/anchored_disk_intersections.tex) | `5abd3a2555f7663f` |
| [self_dual_pole_forms_and_smooth_poincare.tex](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | `ed139c4af7d0050a` |
| [REGISTER.md](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/research-progress/REGISTER.md) | `0b2df0f167f2f3ea` |
| [E11_DUAL_TUBE_REPLAY_20261202.md](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E11_DUAL_TUBE_REPLAY_20261202.md) | `9bc623320ee8e994` |
| [NATIVE_WHITNEY_GUIDES_AND_CORNER_SPHERES_20261202.md](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/notes/NATIVE_WHITNEY_GUIDES_AND_CORNER_SPHERES_20261202.md) | `d1e904352d883e6f` |
| [E22_TRIPLE_EXTERIOR_20261202.md](../reviews/E22_TRIPLE_EXTERIOR_20261202.md) | `26d2338ef8c0348a` |
| [E23_DOUBLE_POINTS_AFTER_CLEARANCE_20261202.md](../reviews/E23_DOUBLE_POINTS_AFTER_CLEARANCE_20261202.md) | `93daff64184a710a` |
| [E24_STABILIZATION_FIBER_20261202.md](../reviews/E24_STABILIZATION_FIBER_20261202.md) | `6bb228096742b1ed` |
| [E25_ARC_TRACK_LEDGER_20261202.md](../reviews/E25_ARC_TRACK_LEDGER_20261202.md) | `b6e3b4e5d56312c4` |
| [E26_LOCALIZATION_AND_SWAPS_20261202.md](../reviews/E26_LOCALIZATION_AND_SWAPS_20261202.md) | `86239e621a371ed1` |
| [E27_SECONDARY_GUIDE_REPLAY_20261202.md](../reviews/E27_SECONDARY_GUIDE_REPLAY_20261202.md) | `b3fa0a3b222231ea` |
| [E28_THREE_DISK_ENDPOINT_REPLAY_20261202.md](../reviews/E28_THREE_DISK_ENDPOINT_REPLAY_20261202.md) | `09feaafda31e5a04` |
| [E29_LOCALIZED_MINIMUM_20261202.md](../reviews/E29_LOCALIZED_MINIMUM_20261202.md) | `bd92fdb8193aa9ab` |
| [E30_POINT_PUSHED_SECONDARY_20261202.md](../reviews/E30_POINT_PUSHED_SECONDARY_20261202.md) | `1d6fb06352f88161` |
| [E31_SECONDARY_DISKS_20261202.md](../reviews/E31_SECONDARY_DISKS_20261202.md) | `130f768102a09bca` |
| [E32_COMPRESSED_CORNER_TORUS_20261202.md](../reviews/E32_COMPRESSED_CORNER_TORUS_20261202.md) | `9553ee6b16a4c00e` |
| [E33_COMPLETION_AND_PUSH_REPLAY_20261202.md](../reviews/E33_COMPLETION_AND_PUSH_REPLAY_20261202.md) | `5d2b98e04ada588e` |
| [E34_CORNER_TUBING_REPLAY_20261202.md](../reviews/E34_CORNER_TUBING_REPLAY_20261202.md) | `84735f67cdc85e3d` |
| [E35_INTEGRATED_PLUMBING_AND_DISKS_20261202.md](../reviews/E35_INTEGRATED_PLUMBING_AND_DISKS_20261202.md) | `c23f7a8a7baf27a5` |
| [E36_TWO_BIRTH_EXCHANGES_20261202.md](../reviews/E36_TWO_BIRTH_EXCHANGES_20261202.md) | `af9dfaf81c1c9dda` |
| [E37_TWO_BIRTH_REPLAY_20261202.md](../reviews/E37_TWO_BIRTH_REPLAY_20261202.md) | `b49af473515bee5d` |
| [E38_RECIPROCAL_CORNER_EXTERIOR_20261202.md](../reviews/E38_RECIPROCAL_CORNER_EXTERIOR_20261202.md) | `1d8cc20d8b7b7e0d` |
| [E39_RECIPROCAL_MERIDIAN_REPLAY_20261202.md](../reviews/E39_RECIPROCAL_MERIDIAN_REPLAY_20261202.md) | `05dde944c8bdc63b` |

Krannich–Kupers, proof of Theorem A, equation (2), provides the restriction fibration for parametrized born tubes. Its filling operation is used at one specified stage. Gay §§1–2 gives the relation between parametrized spheres, their normal gauges and surgery. Giansiracusa, Lemma 3.6 and Propositions 3.1, 3.7, supplies the two-mark spin and capping comparison. The Whitney and fiber energy calculations are worked out in the assigned reviews. The grope assertion uses finite products of commutators with literal boundary maps. [Krannich–Kupers](https://doi.org/10.1112/blms.70009) · [Gay](https://arxiv.org/pdf/2102.12890) · [Giansiracusa](https://arxiv.org/pdf/math/0510599#page=10) · [Freedman–Teichner](https://math.berkeley.edu/~teichner/Papers/Freedman2.pdf)

## Returning belt and four cap sections on 3 December 2026

For Edward B. Baker III, with OpenAI Codex assistance. Checkout ca6f0cb2c713ae3720c8c4272a6b0d7b8e0ae1c7 versions the input register R09–R11, all E40–E57 proofs, Master 2 §8, both end controls, and the ACM R05–R08 cap passages. The [issued assignments](../research-progress/handoffs/B11_B13_RETURNING_BELT_AND_DONOR_20261203.md) link each subsequent working input and independent return. Each reader recorded the actual input versions available at inspection. The selected lead was GPT-6.2 Astra/ultra and all bounded reader launches explicitly requested GPT-6.2 Sol/ultra. Service-side variant, effort and tier were unavailable independently.

Gabai, Theorem 1.2, applies to homotopic embedded spheres in an orientable smooth four-manifold with no \(2\)-torsion in its fundamental group and a common transverse sphere. The relative clause requires matching the spheres near the transverse sphere. In the two returning-belt exteriors the punctured opposite sphere kills the meridian before this application. Auckly, Kim, Melvin, Ruberman and Schwartz, arXiv:1708.03208v1, §2, first finger one of the two old surfaces across the other to prepare the immersed transverse sphere; the added factor and its parallel spheres are used subsequently. Their ordinary-class theorem requires simply connected individual complements. Their \(n=0\) examples recover distinct surgeries. Singh §2.2 describes the Whitney framing and the local tubing. [Gabai, Theorem 1.2](https://doi.org/10.1090/jams/920) · [Auckly, Kim, Melvin, Ruberman and Schwartz](https://arxiv.org/pdf/1708.03208v1#page=2) · [Singh](https://arxiv.org/pdf/2111.15658#page=8)

The four-section proof uses the cap and wall comparison from ACM as a construction to rederive on the GHM sheets. The donor meridian in GHM is \(x^{-1}y^2xy^{-3}\); the two four-factor calculations here use GHM's own negative-first cap orders and the retained core crossings refer to its own primary. [ACM comparison](../../14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts/reviews/E26_DONOR_ONLY_REPLAY_20261203.md) · [GHM word](../reviews/E72_CLUSTER_LONGITUDES_20261203.md) · [GHM disk](../reviews/E73_FOUR_CAP_SECTIONS_20261203.md)

## Old forward bound and concentrated cap returns on 3 December 2026

Editorial integration for Edward B. Baker III with OpenAI Codex assistance. Selected bounded E routing was GPT-6.2 Sol/ultra. The integration inherited the active parent session, and independent service-side variant, applied effort and tier were unavailable. The input commit was 39b1738b70577867241c89ae23024a5c029ea029. E78–E86 were written against the prior baseline d96eb2cada5f84fe0240747e5ba058eeb87f45c5. Each file records its own input provenance.

| Working input | SHA-256 prefix |
| --- | --- |
| [Register through R15](../research-progress/REGISTER.md) | 1e6ff2dde1648a40 |
| [E78 return](../reviews/E78_CONCENTRATED_CAP_RETURN_20261203.md) | a2b124ac0e09575 |
| [E79 path group](../reviews/E79_RETAINED_CORE_PATH_GROUP_20261203.md) | 2381c762b8ecda4 |
| [E80 cap pairs](../reviews/E80_SAME_COPY_CAP_PAIRS_20261203.md) | 5ee1c607e7f0a7e |
| [E81 donor cost](../reviews/E81_TRANSVERSE_DONOR_AND_OLD_COST_20261203.md) | b0f0760f15b8394 |
| [E82 surgery count](../reviews/E82_SURGERED_DUAL_FORWARD_COUNT_20261203.md) | 76a074e2f4e86d2 |
| [E83 liftable parent replay](../reviews/E83_FULL_CAP_RETURN_REPLAY_20261203.md) | b46f13beec13da7 |
| [E84 old Norman count](../reviews/E84_OLD_NORMAN_FORWARD_COUNTS_20261203.md) | dec2d3743bd2f4b |
| [E85 framing hits](../reviews/E85_TWO_CONCENTRATED_FRAMING_HITS_20261203.md) | 165ae8008d898a1 |
| [E86 fresh cap and corner replay](../reviews/E86_FRESH_CAP_AND_CORNER_REPLAY_20261203.md) | 9b0aa6bde93ab45 |

The prepared old immersion uses AKMRS §2 up to its framed immersed Whitney push, with the preparatory fingers of the other old sphere included in the placement. Singh §2.2.3 and Fig. 3 describe the normal-circle tubing used to eliminate double points. Gabai Theorem 1.2 uses homotopic embedded spheres with a common transverse sphere in an orientable four-manifold whose fundamental group has no 2-torsion. Here the marked old exterior is simply connected and the common sphere is respectively the placed \(C\) or \(F\). The isotopies used for the count carry the compared sheet along with the transverse intersections. [AKMRS §2](https://arxiv.org/pdf/1708.03208v1#page=2) · [Singh](https://arxiv.org/pdf/2111.15658#page=10) · [Gabai](https://web.math.princeton.edu/facultypapers/Gabai/Light.Bulb.pdf#page=1)

The cap-return calculation uses HNN normal form and ambient cyclic length in the marked Baumslag–Solitar group. The optional two-meridian comparison uses Culler–Morgan Proposition 1.5 for disjoint hyperbolic axes in an \(\mathbb R\)-tree. The contact-trace map comparison uses the relative Postnikov extension through a four-dimensional pair and the Hopf and Whitehead description for a wedge of spheres. [Bridson–Haefliger III.F §6.4](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/bridsonhaefligerx.pdf#page=521) · [Clay–Forester–Louwsma, Definition 2.5 and Remark 2.6](https://math.ou.edu/~forester/papers/sclbs.pdf#page=7) · [Culler–Morgan §1.5](https://marc-culler.info/static/home/papers/RTrees.pdf#page=7) · [Hatcher §4.3](https://pi.math.cornell.edu/~hatcher/AT/ATch4.pdf#page=74) · [Hatcher §5.A](https://pi.math.cornell.edu/~hatcher/AT/ATch5.pdf#page=89)

Milnor §9, Proposition C(1), gives the actual compact smooth five-manifold as a disk once it is simply connected, has integral homology of a point, and has smooth standard boundary. The double-cobordism result explains the compatible incoming chart and induced outgoing identification after puncturing. Prescribed outgoing maps and native handle transport require separate marked comparisons. [Milnor §9](https://webhomes.maths.ed.ac.uk/~v1ranick/surgery/hcobord.pdf#page=115) · [DCR E21](../../13_double_cobordisms_and_reflections/notes/E21_EQUIVARIANT_ANNULUS.md)
