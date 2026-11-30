# Using the same example in both searches

30 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving variant and effort unavailable. Source baseline `bcacf7aa9e3b`. Dates and evidence levels of the underlying computations remain with their source records.

**Native comparison.** The stable case identifier is [miller_schupp_native](miller_schupp_native/README.md). The handle input fixes the closed sphere before either search. A question about the embedded surface additionally fixes the north ball, outward reflected boundary parametrization, both belts and signed knot. Standardness of a stabilization and strict genus saving in the original puncture are different statements.

**Knot-surgery comparison.** Record the signed seed K and friend J, the smooth properly embedded disk D in the standard ball bounded by K, and the orientation-preserving zero-surgery map φ with direction and ordered meridian–longitude bases. With the disk exterior oriented as in the ball, close it by the reversed zero trace of J. Fix the cusp order, filling slopes, framed dual curve, puncture and identifications with the two diagrams. A case may start as a knot test. Promote it to a fixed closed object only when both teams can recover these choices. Different maps for the same knots can have different extension properties. [Manolescu–Piccirillo, §3](https://doi.org/10.1112/jlms.12800) · [Abe–Kegel–Weiss, Examples 9.5–9.6](https://nyjm.albany.edu/j/2026/32-19v.pdf)

At [10_87 #862](10_87/README.md) the certificate selects a particular ribbon movie. [The signed transport replay](10_87/signed_seed_transport.json) verifies its boundary with the refill of the archived decorated two-cusp exterior. It also checks [10_35 #1159](10_35/README.md), where two maps induce the identity peripheral action on the seed. Preserve a geometric representative carrying the framed attaching curve to the disk-exterior diagram. For [K13n3162 #75](K13n3162/README.md) use the certificate in row 1 and its actual drilling. For [18nh_00000601](18nh_00000601/README.md), compare to the disk and gluing depicted in the published proof.

**The parity test before trace extension.** In the seed surgery diagram, let m with framing k represent the transported zero-framed friend meridian. The trace double is presented by the zero-framed seed and this component, followed by a four-handle. The linking number is ±1 because the meridian generates the homology of the zero surgery. In the handle basis the intersection form is
$$
  \begin{pmatrix}0&\pm1\\ \pm1&k\end{pmatrix}.
$$
Thus odd k precludes even a topological extension of this particular map. At #862 and #75, k is −3 and +3 respectively. Pass directly to a Kirby diagram of the closed disk-exterior gluing on the recognition side. At #1159, k = +4 passes the parity test. A smooth extension still needs a certificate such as a zero-framed unknotted representative. The parity calculation concerns a map between traces and leaves the diffeomorphism type of the closed sphere open. [Repository lift and framing convention](../notes/claude/02_FRIENDS_DUAL_FRAMED_KNOTS_AND_TRACE_CRITERIA_20261130.md) · [Manolescu–Piccirillo, Definition 3.6 and Theorem 3.7](https://arxiv.org/html/2102.04391)

**Joint endpoint.** A verified disk in this sphere’s coordinate puncture plus an independent ordinary-ball nonsliceness obstruction on its boundary knot proves exoticness. A verified diffeomorphism identifies this closed sphere with the standard sphere. A bounded search, a zero value or a stabilization ends only its indicated test. If apparent certificates disagree, freeze promotion and independently reconstruct the disk, orientation, gluing map and theorem hypotheses from the same inputs.

| Authoritative input | SHA-256 |
| --- | --- |
| [Original thickened presentation and framings](../../05_certificates/numerics/e06_handles.json) | `f898a239259886909d3831361a4fc93c908ac7198e65dd1bf4f3750d26fe5f21` |
| [Native puncture and D#D](../notes/E02_NATIVE_DOUBLE_SUM.md) | `3d08384500077f43c85a634da7afccdb7ed6325de07952269e8f0b2766610efd` |
| [One-band control certificates, including 10_35 and 10_87](../numerics/claude/esd_friends/bands/tests_all.json) | `b642c42d6f160da643806f1cba858c2df95f1abda4ef31fc38e71bdf0c55001f` |
| [Pilot drilled exteriors, fillings and diagrams](../numerics/claude/esd_friends/out/pilot/pilot_records_and_results.json) | `1e8ff13c0ecbf2fefe35898b8ed17584d386b8c6f1abdc8af4bde75d5266731b` |
| [Independent pilot dual identifications](../numerics/codex/gap_replay/verification.json) | `fe101d9b0cb72ed0e083dd82d46cf2881273cf6de2aac83ee5d39e991d36174e` |
| [RibbonLinks disk and drilled cores for row 1](../numerics/codex/census/seed_1.json) | `00436307b52786e66c94f74afca83efc46df1912e056bcc2b874c5ff68223d82` |
| [Independent row-75 marked comparison](../numerics/codex/census/comparison_1_75.json) | `e4ee8114ff6cf5620a6be23bf156b6082602166482d0b38eb742c8941b1b48b1` |
| [Signed named-friend replay](../numerics/codex/friend_markings/results.json) | `80fb7f46f0affd6b40d99e1b505af64c7e8dd4ac74ac7023b6cebab7ef3dc2a7` |

For signed #75, the [two-band row-1 movie](../02_standard_sphere_recognition/numerics/codex/row1_movie/stage_1.json), [three terminal caps](../02_standard_sphere_recognition/numerics/codex/row1_movie/stage_2.json) and [joint seed/meridian with its inward collar](../02_standard_sphere_recognition/numerics/codex/row1_75/replay.json) specify the disk realization used by both searches on 30 November. The archived recipient PD matches the marked friend refill by $-I$ and the [independent recipient redraw](../01_obstruction_search/numerics/codex/obs_e05_75/independent/results.json) by $+I$. The new [#862 joint diagram](../02_standard_sphere_recognition/numerics/codex/attaching_control/case_862.json) is a separate signed control using its own one-band disk.
