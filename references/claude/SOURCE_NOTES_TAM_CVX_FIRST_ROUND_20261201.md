# Source receipt for the first rounds of SP4-TAM and SP4-CVX

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic, `claude-fable-5-2`, Cowork session). It records how each source of round R01 of [sub-investigation 10](../../papers/investigations-2/10_tame_structures_and_punctures/README.md) and of [sub-investigation 11](../../papers/investigations-2/11_contact_convexity_and_open_books/README.md) was read, and of the theorem added to the [master manuscript](../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex). No reading copy was stored. Keys refer to [references.bib](../references.bib), where the entries of this round follow the comment dated 1 December 2026 (second group).

## 1. How the sources were read

The session used a web search and a web reader. The reader fetches a page, here the arXiv listing or the arXiv file of a paper, and returns a summary written by a small model in answer to a question. So the level **summary** below means: the statement was reported by that reader in answer to a question about it; the text itself was not read, and no proof was followed. A summary can lose a hypothesis. The level **search result** means that only a snippet shown by the search was read. **Memory** means that nothing was consulted.

## 2. Sources of sub-investigation 10 and of the master theorem

| Key | Source | Level | What was taken |
| --- | --- | --- | --- |
| `AngellaOtiman2023Compatibility` | D. Angella, A. Otiman, *A note on compatibility of special Hermitian structures*, [arXiv:2306.02981](https://arxiv.org/abs/2306.02981) | Summary of the arXiv file | Proposition 4.7: a complex manifold of dimension at least two has a Hermitian-symplectic structure if its blow-up at a point has one. Proof as summarized: the \((1,1)\) part is extended by Fino and Tomassini's Theorem 4.3, and the class of its \(\partial\) vanishes because the blow-down is an isomorphism on \(H^{2,1}_{\bar\partial}\). Used only for comparison |
| `FinoTomassini2009Blowups` | A. Fino, A. Tomassini, *Blow-ups and resolutions of strong Kähler with torsion metrics*, Adv. Math. 221 (2009), 914–935, [arXiv:0804.0397](https://arxiv.org/abs/0804.0397) | Summary of the arXiv file; journal data from a search result | Theorem 4.3: if the complement of a point carries a strong KT metric, so does the manifold, \(n\ge2\). Proposition 4.4 as summarized: on a punctured ball the metric can be replaced by one on the ball that agrees with it near the boundary. Theorem 4.5 (attributed to Bassanelli, after Siu): local potentials for pluriharmonic currents. Used only for comparison. **Flag:** for \(n=2\) the form \(\lvert z\rvert^{-2}i\partial\bar\partial\lvert z\rvert^2\) has a nonzero residue and admits no such replacement (manuscript of 10, Example 4.3), so the summarized statement cannot hold as stated in that dimension. To be checked in the text |
| `Miyaoka1974Extension` | Y. Miyaoka, *Extension theorems for Kähler metrics*, Proc. Japan Acad. 50 (1974) | Not opened; data as cited by Angella and Otiman | Named as the Kähler case |
| `AlessandriniBassanelli1993Extension` | L. Alessandrini, G. Bassanelli, *Plurisubharmonic currents and their extension across analytic subsets*, Forum Math. 5 (1993), 577–602 | Search result | Named as the source of Fino and Tomassini's extension step |
| `StreetsTian2010Pluriclosed` | J. Streets, G. Tian, *A parabolic flow of pluriclosed metrics* | Memory; journal data not checked | The term Hermitian-symplectic |
| `Hormander1990Several` | L. Hörmander, *An Introduction to Complex Analysis in Several Variables* | Memory | Dolbeault's lemma on a ball and Hartogs' theorem. These are the only imports of the removal theorem, and they are classical; a formal use needs the exact statements |
| `Baker2026QuaternionicAnnularFillings`, `Baker2026RemovalOfAPuncture` | Project manuscripts of 08/02 and of 10 | Project sources | Records added so that manuscripts can cite one another |

The removal theorem itself (manuscript of 10, Theorem 1.1) is a project theorem, working. The search did not find the local statement with agreement outside a small ball in the literature; the search was short, and this is not a claim of novelty.

## 3. Sources of sub-investigation 11

| Key | Source | Level | What was taken |
| --- | --- | --- | --- |
| `HondaHuang2019Convex` | K. Honda, Y. Huang, *Convex hypersurface theory in contact topology*, [arXiv:1907.06025](https://arxiv.org/abs/1907.06025), version 4 of 28 April 2026 | Summary of the arXiv file (introduction) | Definitions 1.1 to 1.3; Theorem 1.4; Theorem 1.6 (a contact structure on \(\Sigma\times[0,1]\) with Weinstein convex ends); Theorem 1.7; Corollaries 1.9 to 1.11; Remark 1.5. Raised from *abstract only* |
| `BreenHondaHuang2023Giroux` | J. Breen, K. Honda, Y. Huang, *The Giroux correspondence in arbitrary dimensions*, [arXiv:2307.02317](https://arxiv.org/abs/2307.02317), version 2 | Summary of the arXiv file (introduction) | Definition 1.1.5; Theorems 1.1.8 and 1.1.9; Corollaries 1.3.1 and 1.3.3. Raised from *abstract only* |
| `CieliebakEliashberg2014Flexible` | K. Cieliebak, Y. Eliashberg, *Flexible Weinstein manifolds*, MSRI Publ. 62 (2014), [arXiv:1305.1635](https://arxiv.org/abs/1305.1635) | Summary of the arXiv file; publication data from a search result | Section 2 (subcritical implies flexible above dimension four); Proposition 4.4; Theorems 5.4 to 5.6. This is the import under Proposition 2.2 of the manuscript of 11 |
| `BreenChristian2024Bypass` | J. Breen, A. Christian, *Bypass moves in convex hypersurface theory*, [arXiv:2410.04564](https://arxiv.org/abs/2410.04564), version 1 | Summary of the arXiv HTML (introduction, parts of Sections 2, 3 and 5; the text available to the reader stopped inside Section 5) | Theorems 1.1, 1.6, 1.8; Corollaries 1.3, 1.10; Example 1.7; Propositions 3.1, 3.3, 3.5; Remarks 3.4 and 3.6; Definition 2.10 and Theorem 2.11. **Flag:** Theorem 1.8 and Corollary 1.3 are not imported in dimension four; see the manuscript of 11, Remark 3.3 |
| `HondaHuang2018Bypass` | K. Honda, Y. Huang, *Bypass attachments in higher-dimensional contact topology*, [arXiv:1803.09142](https://arxiv.org/abs/1803.09142) | Located by search; not opened | Pointer for the definition of a bypass |
| `Cieliebak2002Split` | K. Cieliebak, *Subcritical Stein manifolds are split* | Memory, and as cited by Breen and Christian; not opened | Pointer |
| `Wall1964SimplyConnected` | C. T. C. Wall, *On simply-connected 4-manifolds* | Memory; data not checked | Stable diffeomorphism after connected sums with \(S^2\times S^2\) |

## 4. Bibliography changes

Thirteen entries were appended to `references.bib` under a second comment dated 1 December 2026. One earlier entry of the same day, `AkbulutMatveyev1998Convex`, gained the field `volume = {1998}`, which the bibliography style asked for.

## 5. What a later reader should do first

Read in the primary texts: Proposition 4.4 of Fino and Tomassini for \(n=2\) (task TAM-E09), and Theorem 1.8, Corollary 1.3 and Section 5 of Breen and Christian (task CVX-E08). The two flags of this receipt are statements about summaries and not about the papers.

## 6. Round R02 of sub-investigation 10 and Theorem 1.6 of the master manuscript

Added later on 1 December 2026 by the same session. Round R02 answered a question of the author about a hypercomplex form of the filling test.

| Key | Source | Level | What was taken |
| --- | --- | --- | --- |
| `SalamonViaclovsky2009Orthogonal` | S. Salamon, J. Viaclovsky, *Orthogonal complex structures on domains in* \(\mathbb R^4\), Math. Ann. 343 (2009), 853–899, [arXiv:0704.3422](https://arxiv.org/abs/0704.3422), version 2 of 8 April 2008 | Summary of a web rendering of the arXiv file that contained the introduction and lacked parts of Section 2; journal data from memory | Theorem 1.3: an orthogonal complex structure of class \(C^1\) on the complement in \(\mathbb R^4\) of a closed set of zero one-dimensional Hausdorff measure is the image of the standard one under a conformal map, and is either constant or extends maximally to the complement of one point. The remark that Shiffman's theorem is the tool. Section 2.6, on complex hypersurfaces and orthogonal complex structures, is cited from a cross-reference and was not read |
| `Shiffman1968Removal` | B. Shiffman, *On the removal of singularities of analytic sets*, Michigan Math. J. 15 (1968), 111–120 | Search results: the bibliographic record in two reference lists, and the statement as quoted in a search snippet of E. M. Chirka's note arXiv:1701.02170 | A closed set of zero Hausdorff measure of dimension \(2p-1\) is removable for analytic sets of pure dimension \(p\). The paper was not opened |
| `Hormander1990Several` | As above | Memory | Also cited for the Newlander–Nirenberg theorem and for Dolbeault's lemma for \((0,1)\)-forms on a ball |
| `Donaldson2006TwoForms`, `DonaldsonKronheimer1990` | Existing records of the catalog | Memory; not opened | A rank-three bundle of two-forms on which the wedge product is positive definite is the bundle of self-dual forms of one conformal class; the term hypersymplectic |
| `AHS1978`, `McDuff1991ContactBoundaries`, `GeigesZehmisch2013Ball`, `Widdows2000QuaternionAlgebraicGeometry` | Existing records of the catalog | Not opened in this round | The twistor space; the theorem behind Proposition 8.2 of the 08/02 manuscript, at the level recorded in the receipt of the review; the hypercomplex formalism as used in the 08 manuscript |

Two entries were appended to `references.bib` under a third comment dated 1 December 2026, and the note of `Hormander1990Several` was extended.

The same session read the arXiv listing of Breen and Christian again and then version 2 of the file, dated 18 March 2026, through the web reader. As reported, Theorem 1.8 is still stated for Weinstein domains of dimension \(2n\ge4\) with no further hypothesis, its second condition names the clasping and stabilizing moves of Theorem 1.1, and Remark 3.4(4) says that the assumption \(2n\ge6\) in the last statement of Theorem 1.1 is necessary because in dimension four the hypersurfaces before and after a stabilization move are in general not diffeomorphic. So the flag for task CVX-E08 stands at the level of a summary.

A later reader should add to the list of Section 5: the primary texts of Shiffman and of Salamon and Viaclovsky, and McDuff's theorem with its version by Geiges and Zehmisch (task TAM-E11).
