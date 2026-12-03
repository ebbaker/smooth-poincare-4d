# A test independent of the marking of the partially attached boundary

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra; actual runtime identifies Codex/GPT-6, served lead variant/effort/tier unreported. Bounded executors configured gpt-6.2-sol/ultra. Source checkout cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus the preceding signed-bridge returns.

For each realized common \(H\), fix the oriented partial-piece identification and write \(Q=F_2/\langle\!\langle H\rangle\!\rangle\) for the group of its outgoing boundary. Write \(U,V\) for the *actual other circles* of the two mounted decompositions in this marking. If a different partial-piece diffeomorphism matches the remaining circles, its composition with the inverse fixed comparison induces an abstract automorphism \(\gamma\in{\rm Aut}(Q)\) carrying \(U\) to a conjugate of \(V\) or \(V^{-1}\). No condition on the image of the mounted belt is required for this implication. The converse would need realizability by a smooth map, the actual attaching framings and the protected data of the requested claim. [Partial piece](B15_COMMON_PARTIAL_HANDLE_20261202.md) · [Non-author geometric review](../reviews/E16_PARTIAL_HANDLE_REPLAY_20261202.md)

Let \(G\) be a finite group and \(f:G\to S\) any conjugacy-invariant function with \(f(g)=f(g^{-1})\). Define
\[
 n_{Q,w}(s)=\#\{\rho\in\mathrm{Hom}(Q,G):f(\rho(w))=s\}.
\]
Precomposition with \(\gamma\) is a bijection of the entire finite set of homomorphisms. The two signed conjugate classes would therefore have equal histograms at every \(s\). The discrepancy at one \(s\) excludes *every* such abstract automorphism. A single representation with different images only tests its own marking; E51 and E53 supply those witnesses.

For \(G={\rm SL}_2(\mathbb F_p)\) take \(f=\mathrm{tr}\). E55/E56 counted one representative of each \({\rm GL}_2\)-conjugacy class of the first generator, all determinant-one second generators and the full conjugacy-orbit weight of the first, retaining precisely \(H(X,Y)=I\). This gives the literal number of homomorphisms, with the scalar and nonscalar repeated-root cases counted separately. Direct small-field pair checks validate the weights. A comparison of the selected generator pairs alone would have used the wrong multiplicities.

| Mount | First separating field | Homomorphisms with partner trace zero, \(U\) versus \(V\) | All homomorphisms |
| --- | --- | --- | ---: |
| Native 168 | \(\mathbb F_{11}\) | 1,430 versus 4,070 | 5,280 |
| Native 219 | \(\mathbb F_{11}\) | 110 versus 2,750 | 6,600 |
| E31 local 34 | \(\mathbb F_7\) | 1,722 versus 378 | 2,016 |
| E31 global 876 | \(\mathbb F_7\) | 1,050 versus 378 | 1,344 |
| E31 global 972 | \(\mathbb F_7\) | 1,050 versus 378 | 1,344 |
| E31 global 1567 | \(\mathbb F_7\) | 1,050 versus 378 | 3,360 |

Native 182 and E31 local 81 gave equal histograms across the seven fields \(p=2,3,5,7,11,13,17\). For native 182 the fixed-basis traces already differ, but their full field-count distributions agree. For E31 81 the known elementary arms reduce its remaining signed conjugacy question to whether \(\mathtt{xYYXyyy}\) and \(\mathtt{yyyyXYYYx}\) are conjugate in the *same actual* \(Q_H\). In this mounting the leftover native partner is conjugate to the inverse of the aligned original second relator, while the leftover control partner is the displayed control word times \(H\) on the right. Degree fixes the remaining orientation. The exact 108-letter \(H\) and its two expanded intermediate states are in E53/E54. [Exact E31 mounts](../../../../05_certificates/research-progress/handoffs/RETURN_CERT_E53_PREFIX_MOUNTS_20261202.md) · [Independent E54](../../../../05_certificates/reviews/E54_PREFIX_MOUNT_REPLAY_20261202.md) · [Entire finite-field histograms](../../../../05_certificates/numerics/e55_partial_group_spectra_receipt.json)

For each unequal histogram the two partial handlebodies themselves are still diffeomorphic: it is the *additional requirement of matching the remaining attaching circle* that is impossible. This excludes recognition through those particular one-attached decompositions even by a diffeomorphism that moves the intermediate belt. It neither distinguishes the two completed fillings up to diffeomorphism nor tests all rank-two presentations of the native sphere. The fixed SHC \(B'_y\)-to-\(C_3\) comparison is a different geometric requirement. No statement about other homotopy four-spheres follows.

### The seven-sheeted action at E31 local tag 81

The two trace-compatible words at tag 81 have different cycle types in a finite permutation action. E57/E58 checked every homomorphism to \(S_d\) for \(2\le d\le7\), enumerating one first-generator representative per partition and all second permutations weighted by the first conjugacy class's size. In degrees two through six all bins agree. In degree seven there are 30,240 homomorphisms. At type \((2,5)\) the counts are 5,544 for \(U\) and 504 for \(V\). At type \((1,1,1,4)\) the counts are 10,290 and 15,330. All other bins agree. One explicit assignment, given by the image arrays of the points \(0,\ldots,6\), is
\[
 x=(0,1,3,2,5,6,4),\qquad y=(2,4,6,5,3,1,0).
\]
It sends the raw 108-letter \(H\) to the identity and the two raw partners to permutations of those two distinct types. The exact deletion of a conjugate of \(H\) on the native side and \(V=vH\) on the control side verifies the comparison with the short words. As signed conjugacy preserves cycle type, the histogram discrepancy rules out an arbitrary automorphism of \(Q_H\) matching the actual remaining attaching circles in this split. This supplies a seventh obstruction even if the intermediate belt is moved. [Complete degree-by-degree evidence](../../../../05_certificates/numerics/e57_residual_permutations_receipt.json)

**Subsequent result, 2 December 2026.** The equality of the tested distributions for native 182 stands. The ascending structure of its actual group excludes all automorphisms matching the remaining partners. This completes the eighth case by a different argument. [All-lag proof](B22_ALL_LAG_RIGIDITY_20261202.md) · [Independent review](../reviews/E20_ASCENDING_GEOMETRY_20261202.md)
