# M2F-05-E06 · Branched rank and relative move counts

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet at input `6f2dc19bfafd8acd4351a652b9194feb419c966d`. Selected lead Astra/ultra, with Sol 6.2/ultra configured for the helper. Actual serving model and effort unavailable. [Request](REQUEST_M2F_05_RELATIVE_RANK_COUNT_20261130.md) · [B03 relative branched trace](../../brainstorm/notes/B03_RELATIVE_BRANCHED_TRACE_20261130.md)

## Proved from the supplied mod-three homology maps

Write $h(F)=\dim_{\mathbb F_3}H_1(\Sigma_2(B^4,F);\mathbb F_3)$ for the prescribed ordinary-ball cover. A tube's incoming first homology surjects onto its outgoing first homology under B03, with kernel of dimension at most one. Rank-nullity over `ZMod 3` gives

$$
h(F_+)\le h(F_-)\le h(F_+)+1.
$$

For a compression the surjection goes from the outgoing group onto the incoming group. The inequality is $h(F_-)\le h(F_+)\le h(F_-)+1$. In both theorems, finite-dimensionality of the source is sufficient, since the map is surjective. [Scientific trace, handle indices and pair maps](../../../../../papers/investigations-2/09_embedded_surface_disproof/notes/E75_ORDINARY_SOURCE_DISTANCE.md)

The inductive `BranchedRankPath g r q s a c` records a finite path from genus and rank $(g,r)$ to $(q,s)$ with $a$ tube additions and $c$ compressions. Its constructors are the empty path, a tube with genus change $+1$, a compression with genus change $-1$, and an isotopy preserving both genus and rank. The other rank hypotheses are exactly the two one-move inequalities above. Induction gives

$$
q+c=g+a,\qquad r\le s+a,\qquad s\le r+c.
$$

Equal endpoint genus gives $a=c$ and both are at least `Nat.dist r s`, the absolute difference. For two addition-only paths from $(g,r)$ and $(g,s)$ to the same $(q,t)$, both have $q-g$ additions, and $t\le\min(r,s)$. The inequalities bound $\max(r,s)-\min(r,s)$ by $q-g$. Thus the common stabilization has genus at least $g+|r-s|$. The count applies with arbitrary interleaving. [Master manuscript, prop:move-distance](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [Blueprint](../../../../blueprint-2/src/signed_surfaces.tex)

| Public declaration under `SmoothPoincare.MasterTwo` | Result |
| --- | --- |
| `branchedRank_tube_of_surjective`, `branchedRank_compression_of_surjective` | The two rank inequalities with the respective surjection direction. |
| `BranchedRankPath.balance` | Exact genus balance and two one-sided bounds for all finite paths. |
| `branchedRank_moveDistance` | Equal-genus count equality and both absolute rank-difference bounds. |
| `branchedRank_commonStabilization` | Genus floor from two addition-only paths to the same endpoint genus and rank. |

## Pinned replay

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.BranchedMoveRanks` passed cleanly with 1,684 jobs. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a` are unchanged. A separate `lake env lean` file importing the module checked nine public types and ran `#print axioms` on the five theorem declarations. The only reported axioms were `propext`, `Classical.choice` and `Quot.sound`. Additional executable checks used the first projection $\mathbb F_3^2\to\mathbb F_3$ with one-dimensional kernel, the two equal-genus paths changing rank $1\to2$ and $2\to1$, an isotopy-only path with equal rank, and two additions giving a common stabilization that attains the genus floor. [Lean module](../../../../SmoothPoincare/MasterTwo/BranchedMoveRanks.lean) · [Package pins](../../../../lake-manifest.json)

The geometric application still needs the supplied compact signed collar, embedded moves and their relative double branched traces, the pair maps on actual homology, and the same terminal cover for a common stabilization. The numerical path predicate certifies the inequalities for the furnished data. B03 retains the geometric construction and any placement obligation.
