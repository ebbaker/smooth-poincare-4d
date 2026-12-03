# M2C-E56 · Replay of the moving split handle

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E replay under the requested gpt-6.2-sol/ultra dispatch. Independent serving variant, performed effort and tier are unavailable. Checkout `b707ea99dfa8`, issued request SHA-256 prefix `0aa5b55fd60d`, producer JSON prefix `0fb5da6ebdfa0`, and producer script prefix `b7489ee5d158`. The input is the actual smooth outward-oriented upper exterior diagram from E54. Keep both front components and both local reverse meridians fixed and move only the split zero-framed component. [Request](REQUEST_M2C_E56_SPLIT_HANDLE_20261203.md) · [Producer ledger](../../numerics/m2c_b42_split_handle.json) · [Producer script](../../numerics/m2c_b42_split_handle.py)

**Result.** The three \(r_1\) slides and twenty-six \(r_2\) slides take the initial null attaching word to the literal word \(y\) in \(F(x,y)\). Three is the minimum number of \(r_1\) slides when \(r_2\) slides are unrestricted. The ledger is realizable by individual framed slides with the four stationary components unchanged. The realized word has one *algebraic* passage over the \(y\)-handle. A geometric singleton and the ensuing 1/2 cancellation remain open.

## Independent literal free-group replay

The seven signed slots in the CERT JSON give \(r_1=\mathtt{XyyxYYY}\) and \(r_2=\mathtt{XyxxYXX}\), with capitals denoting inverses. For \({}^{p}r=prp^{-1}\), the first three factors from the master derivation give
\[
W={}^{x^{-24}y^2}r_1^{-1}\;{}^{x^{-24}y^2x^{-9}}r_1\;{}^{x^{-24}}r_1^{-1}.
\]
This is \(y\) in the quotient setting \(r_2=1\). In the free group the reduced discrepancy \(W^{-1}y\) has 86 letters. [CERT slots](../../../investigations-2/05_certificates/numerics/e06_handles.json) · [Master derivation](../../manuscript/carves_and_relative_cancellation.tex)

For an independent check of the lift, write \(G=yx^2y^{-1},b=x^3\) for a positive-stable-letter pinch, and \(G=y^{-1}x^3y,b=x^2\) for a negative-stable-letter pinch. The literal signed identities are
\[
  G b^{-1}=x r_2 x^{-1}\quad\text{and}\quad
  G b^{-1}=(y^{-1}x) r_2^{-1}(y^{-1}x)^{-1},
\]
respectively. For \(q>0\), \(G^qb^{-q}\) is the ordered product of \(b^k(Gb^{-1})b^{-k}\) for \(k=0,\ldots,q-1\). For \(q<0\), use \(b^k(Gb^{-1})^{-1}b^{-k}\) for \(k=-1,\ldots,q\) in decreasing order. In a pinch occurring after a prefix \(p\) of the current discrepancy, conjugate this product by \(p\). The resulting product times the new discrepancy equals the old discrepancy in the free group.

I replayed the disclosed list without importing the producer code. The reducer repeatedly removed the four adjacent inverse pairs by regular-expression substitution until the whole word stopped changing. It independently compared the complete free product, the product of only the twenty-six \(r_2\) terms with \(W^{-1}y\), and every group of terms against its listed pinch. Offsets below are zero-based in the current reduced discrepancy. A signed exponent \(q\) gives the input word \(y x^{2q}y^{-1}\) in a \(y\) row and \(y^{-1}x^{3q}y\) in a \(y^{-1}\) row.

| Pinch | \(q\) | Offset | Reduced lengths before and after |
| --- | ---: | ---: | ---: |
| \(y^{-1}\) | \(-3\) | 28 | 86 → 79 |
| \(y^{-1}\) | \(3\) | 36 | 79 → 74 |
| \(y^{-1}\) | \(2\) | 35 | 74 → 68 |
| \(y\) | \(2\) | 33 | 68 → 68 |
| \(y\) | \(3\) | 32 | 68 → 59 |
| \(y\) | \(2\) | 26 | 59 → 59 |
| \(y\) | \(3\) | 25 | 59 → 42 |
| \(y^{-1}\) | \(8\) | 16 | 42 → 0 |

All 1,687 raw letters in the twenty-nine based factors reduce to the single \(y\). Twenty-six is the number of \(r_2\) terms witnessed by this lift. Its optimality was outside the packet.

## The lower bound and its geometric scope

Pass to \(Q=F/\langle\!\langle r_2\rangle\!\rangle=\langle x,y\mid yx^2y^{-1}=x^3\rangle\). For any slide ledger in the prescribed family, the initial split word and all conjugates of \(r_2^{\pm1}\) disappear there. Slides over either unchanged reverse meridian would also contribute the identity. Since the signed \(y\)-height of \(r_1\) is \(-1\) and that of \(y\) is \(+1\), the number of \(r_1\) factors for the endpoint \(y\) is odd. One term would make \(y\) conjugate to \(r_1^{-1}\). With \(t=y^{-1}\) and \(a=x\), one has \(ta^3t^{-1}=a^2\) and \(r_1=a^{-1}t^{-2}at^3\). The two opposite turns carry exponents \(1,-1\), indivisible by \(2,3\) respectively, giving cyclic stable-letter length five. The word \(y=t^{-1}\) has length one. Therefore at least three \(r_1\) factors are needed, and the ledger attains three. The lower bound also applies to any target free primitive of height \(\pm1\), by the length-one calculation in E55. [E55, held \(r_2\) quotient and primitive length](RETURN_M2C_E55_FIRST_CANCELLATION_20261203.md#both-held-quotients) · [Clay–Forester–Louwsma, Remark 2.6](https://math.ou.edu/~forester/papers/sclbs.pdf#page=7)

Use the three-manifold \(\partial U=\#^2(S^1\times S^2)\) of the 0/1 stage. A slide over front component \(i\) uses a framing-parallel of that component and a band from the current moving circle to the parallel. Given any designated whisker, the two endpoint basings determine the ambient relative path class of the joining arc. Fix short clean germs at the chosen points. General position for a 1-dimensional path in a 3-manifold lets its interior avoid every circle of the finite link, including the chosen parallel, and removes its self-intersections. The arc has a thin strip with the specified end attachments, by choosing a transverse line along the interval with the chosen endpoints. Use the indicated sign to select the orientation of the parallel and the band sum. The usual framed handle slide uses the induced framing from the two circles and band, and leaves the four stationary attaching maps fixed. Repeat in the current link at each step. This gives existence of the slides with the indicated *ambient* basing classes. It leaves their relative positions in the drilled link exterior and the final attaching-circle framing dependent on the chosen bands. [Kirby, *A Calculus for Framed Links in* \(S^3\), move 2 and local band construction](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kirbycal.pdf#page=2) · [Gompf–Stipsicz, *4-Manifolds and Kirby Calculus*, §5.1 and §5.7](https://doi.org/10.1090/gsm/020)

The word replay discards adjacent inverse letters in the free group. It does not give supported isotopies removing the corresponding pairs of crossings of the actual belt sphere in this three-dimensional level. The algebraic endpoint is a possible pivot in the split component, outside E55's stationary split component families. A geometric cancellation still needs an embedded band sequence or subsequent framed isotopy with a single transverse belt crossing, plus the carried higher-handle attachments for any further simplification. The existence argument for the individual bands supplies neither that singleton nor an identification of the exterior with the sparse 0/2 diagram. No Lean verification is claimed.
