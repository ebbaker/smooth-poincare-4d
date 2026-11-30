# Two signed seed-and-attaching-curve diagrams

30 November 2026, prepared for Edward B. Baker III with OpenAI Codex assistance on `4ff25d1426b5`; precise serving variant and effort unavailable. The [frozen packet](../../../research-progress/handoffs/REQUEST_862_JOINT_CONTROL.md) checks the three-dimensional input to disk-exterior gluing. Each record gives the full ordered link in $S^3$ with the seed first. The archived decorated two-cusp manifolds and ordinary-precision SnapPy 3.1.1 comparisons are shared premises.

| Seed and recipient | Joint crossings (seed alone, lift alone) | Archived lift longitude | Recipient meridian | Attaching framing |
| --- | --- | --- | --- | ---: |
| $10_{87}$, #862 | 27 (12, 3) | $(2,1)$ | $(-1,1)$ | $-3$ |
| K13n3162, #75 | 31 (14, 3) | $(-3,1)$ | $(0,1)$ | $+3$ |

The last column is the meridian coefficient in $\mu_J=\lambda_m+k\mu_m$ in the lift's preferred basis, with $\mu_m=(1,0)$. The program independently reloaded each complete planar diagram, checked ordered cusps and found a single returned orientation- and meridian-preserving map, with $+I$ on both rebased boundary tori. The #862 diagram was newly extracted from the pilot exterior; #75 was checked on the geometry reader's first joint diagram. Read the knot invariants on their own recipient diagrams. The 3-crossing subdiagram here is the attaching trefoil in each case. The #862 disk is the pilot's one-band disk and #75 uses the two row-1 bands. The signed joint input by itself supplies no handle cancellation in either disk exterior. [#862 receipt](case_862.json) · [#75 receipt](case_75.json) · [Seed-disk comparisons](../../../../examples/10_87/signed_seed_transport.json) · [#75 collar](../row1_75/replay.json)

Run [check.py](check.py) with case number (75 or 862) and a fresh output path using the recorded SnapPy/Spherogram versions. The output contains the serialized zero-based PD, signed cusp maps, framings, component order, runtime and memory bound.
