# Signed #75 joint link and ribbon-disk collar

30 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The lead dispatched this packet to gpt-6.2-sol with ultra effort. Actual server telemetry was unavailable. Baseline `4ff25d1426b5`, frozen E packet `OBS-E01 / SSR-E02`, revision 1. The [replay receipt](replay.json) records the source hashes, tool versions, signed cusp actions and all exterior and diagram checks.

## Joint link and the selected gluing

The [primary ordered planar diagram](joint_pd.json) is a 31-crossing diagram of the seed and the transported friend meridian, with linking number $+1$. Its second component is the positive trefoil, with $+3$ framing relative to its Seifert longitude. The first component has Seifert framing zero when used to present the common surgery three-manifold. The [alternate ordered diagram](joint_pd_alternate.json) also has 31 crossings and came from an independent extraction on the fresh marked drilling. Each joint exterior has a unique order-preserving combinatorial comparison with the same rebased drilled exterior, with the identity on both meridian–longitude bases.

Write $Y$ for the archived two-cusp exterior with cusp order $(K,m)$, where $K$ uses the first PD in RibbonLinks row 1 and $m$ is the drilled curve. Coordinates below are columns in the original $Y$ bases. Matrices act on columns. The common zero-surgery identification $\phi\colon S^3_0(J)\to S^3_0(K)$ comes from identifying both sides with the same double filling of $Y$.

| Mark | Cusp 0 | Cusp 1 |
| --- | --- | --- |
| Seed-side meridian | $(1,0)$ | $(1,0)$ |
| Seed-side Seifert longitude | $(0,1)$ | $(-3,1)$ |
| Filling giving $S^3_0(K)=S^3_0(J)$ | $(0,1)$ | $(1,0)$ |
| Filling giving the seed's $S^3$ | $(1,0)$ | $(1,0)$ |
| Filling giving the friend's $S^3$ | $(0,1)$ | $(0,1)$ |

On the friend side, $Y$ filled on cusp 0 by $(0,1)$ is the exterior of $J$. In the surviving $Y$ coordinates its chosen meridian–longitude pair is $((0,1),(-1,0))$. The archived friend PD exterior maps to this rebase by $-I$. Both peripheral orientations reverse together, so the ambient orientation and surgery slopes are preserved. The differently signed appearance of the meridian is immaterial for the integer framing. On the seed side the same slope $(0,1)=3(1,0)+(-3,1)$ describes the $+3$ framed push-off of $m$. The seed certificate PD maps to the cusp-1 meridian refill by $+I$. The two claimed $S^3$ fillings simplify to trivial groups, and the common zero surgery has integral first homology ℤ. The longitude $(-3,1)$ gives ℤ in the exterior of $m$ and the framing slope gives ℤ/3. [Dunfield–Gong, §5.1](https://arxiv.org/pdf/2512.21825v1#page=36) · [Manolescu–Piccirillo, §3](https://arxiv.org/html/2102.04391#S3)

The seeded diagram construction replayed `FdHaGfEHeFgA`, with homology image $+1$ and measured complex length $3.33751724238405 + 0.6956826533702993i$. The fresh two-cusp exterior has the same canonical decorated signature as $Y$ and the comparison has cusp action $(+I,+I)$. Using a reloaded text copy of the same seed triangulation changed SnapPy's unsimplified group generators and gave a different word length. The literal ribbon diagram and seeded preparation are needed to attach this word to the intended geodesic. The preexisting link comparison with the RibbonLinks table has determinant $-1$. Both extractions and the fresh drilling use the certificate PD's orientation. The measurements use ordinary-precision hyperbolic geometry to choose canonical triangulations and compute the drilling. On the resulting triangulations the returned isomorphisms and cusp actions are combinatorial. [Original seed archive](../../../../numerics/codex/census/seed_1.json) · [Original signed friend PD](../../../../numerics/codex/census/gap_1_75_pd.json) · [Dunfield, Obeidin and Rudd, §§3–8](https://arxiv.org/html/2112.03251#S3)

## Placement on the row-1 disk

The primary diagram gives an explicit outer-level attachment on the seed surgery boundary. Its seed component alone reaches the literal 13-crossing row-1 PD by seven Reidemeister III moves and one Reidemeister I removal. `seed_collar` in [replay.json](replay.json) lists all nine states with PD tuples, retained crossing labels and signs. The oriented endpoint planar map is unique among root-dart maps and preserves the cyclic slot at every crossing. The pure seed exterior also has a unique $+I$ marked comparison with the literal certificate exterior.

This provides a level-separated input for the specified disk exterior. In an outer collar of the ball put the seed-only isotopy below the level bearing the $+3$ component. Apply the row-1 saddles further inward. The inward movie uses the band `23160407_2_1`, the recorded 10-crossing two-component stage and the band `0a05_0_1`. Three unlink caps follow at the inner end. Isotopy extension in the product collar identifies that disk with the literal row-1 ribbon disk after transporting the exterior boundary. The framed component remains at the outer level. The reverse trace contributes its 2-handle there along the framed image of the friend's meridian and contributes the final 4-handle. The upstream RibbonLinks verifier accepted the two-band disk certificate. The selected intermediate saddle-isotopy and cap comparisons belong to the lead's branch integration. [Ribbon certificate format](https://arxiv.org/pdf/2512.21825v1#page=23) · [Recorded certificate](../../../../numerics/codex/census/seed_1.json)

The first move of the pure collar is already absent as a triangular face of the whole link. One full-link search found eight valid Reidemeister III moves that reached a state three moves from the target on forgetting $m$. At this state the next pure triangle has ordered darts `[(3,2),(26,0),(0,3)]`. The side from `(3,2)` to `(0,0)` runs through `(23,1)` then `(2,0)` in the whole link. The seed is over the core at crossing 23 and under at crossing 2, so the actual state lacks the pure triangular move. The sequence, endpoint and mixed crossings replay under `joint_near_state` in the receipt. This is the first missing local move on the saved near path. A whole-link isotopy to a single projection with the literal disk seed remains open within this packet.

## Controls and execution bounds

Replayed the [#862 and #1159 control script](../../../../examples/10_87/signed_seed_transport.py) and obtained a byte-identical [receipt](../../../../examples/10_87/signed_seed_transport.json). It checks the one-band movie and signed seed and friend exterior comparisons. #862 has a single $+I$ seed comparison and framing $-3$. #1159 has two $+I$ seed comparisons and framing $+4$. Those controls establish which slope and orientation to track through each filling. The two-component PD, joint cusp match and seed collar above supply the additional placement for #75.

| Recorded run | Terminal result | Wall time and sampled peak RSS |
| --- | --- | --- |
| Archived $Y$, extraction seed `75` | 239 simple Pachner moves, 55 transported PL segments, 94 crossings after projection and 31 after simplification | 2.828 s, 187,940,864 bytes |
| Primary drawing, RIII and reducing RI/RII only | Queue exhausted at 2,560 expanded states under the retained pure-orbit filter, rank 3 | 23.477 s, 155,910,144 bytes |
| Primary drawing, additionally admitting a mixed inverse RII at 31 crossings, rank at most 3 and depth at most 11 | Timed search stopped at rank 3, 3,847 expanded states, 19,754 pending | 76.632 s, 1,508,687,872 bytes |
| Fresh drilling, extraction seed `1130` | 163 simple Pachner moves, 52 transported PL segments, 173 crossings after projection and 31 after simplification | 2.801 s, 192,970,752 bytes |
| Alternate drawing, RIII and reducing RI/RII only | Literal projection absent from the 15-state retained pure orbit | Under 1 s, 111,591,424 bytes in the initial probe |

The extraction and placement work on each drawing remained under 120 s and 2 GiB. The Darwin supervisor sampled the resident set and observed a process-exit race on two invocations after completion. The child status was zero and the saved diagram and near-path data subsequently replayed. [Placement search](placement_search.py) reproduces the pruning and policies, with timing-dependent counts in the mixed search. The finite search is a record for these diagrams and move families. It leaves longer or different whole-link transports possible. The packet stops at the marked input for a later Kirby calculation.

From this directory, use Python 3.10.0 in an environment with SnapPy 3.1.1, snappy_manifolds 1.4 and Spherogram 2.4.1.

```sh
python -B replay.py | cmp - replay.json
```

The optional `--extract 75` and `--extract 1130` reconstruct the respective joint diagrams, with progress on stderr. They require the same package versions and are separate from the lightweight recorded-diagram replay.
