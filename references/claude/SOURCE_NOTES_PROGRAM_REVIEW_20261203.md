# Source receipt · Program review of 3 December 2026

3 December 2026 (America/New_York). Prepared for Edward B. Baker III by Claude (Anthropic, `claude-fable-5-2`, Cowork session, effort max as configured), under the [reference workflow](../../REFERENCE_WORKFLOW.md). It records how each source of the [program review](../../papers/master-2/reviews/claude/PROGRAM_REVIEW_20261203.md) was reached and at what level it was read. Four records were added to [references.bib](../references.bib) under the comment dated 3 December 2026 that names this receipt. No existing record was changed.

## How the sources were reached

By web search and by a web reader that answers a question about a page with a model's summary of it. A statement "returned by the reader" is therefore not a page reading: theorem numbers and wording are as the reader gave them. No file was stored, so there are no sizes or hashes. All retrievals were made on 3 December 2026 between 22:00 and midnight, New York time. The session's context was compacted once after the retrievals; the levels below are taken from the session's notes file and from the summary carried across the compaction.

## 1. New records

| Key | Source and version | Level and passage | Used for |
| --- | --- | --- | --- |
| `NaylorSchwartz2022GluckRollSpun` | P. Naylor and H. R. Schwartz, *Gluck twisting roll spun knots*, Algebr. Geom. Topol. 22 (2022), 973–990, arXiv:2009.05703. The reader was given the PDF; the version was not visible in what it returned. | Statements returned by the reader: Definition 1.2 (logarithmic transformation, multiplicity and direction), Theorem 1.8 (attributed there to Montesinos and to Larson), Theorem 1.9 (attributed there to Iwase), Theorems 2.1 and 2.4, and an outline of the proof of Theorem 1.9. | The quotation of Iwase's theorem after Lemma A.1 of the review. Theorems 1.8, 2.1 and 2.4 are not used. |
| `Iwase1988DehnSurgery` | Z. Iwase, *Dehn-surgery along a torus \(T^2\)-knot*, Pacific J. Math. 133 (1988), 289–299. The spelling of the given name was not recorded. | Abstract only, on the publisher's page, and a search snippet. The proposition that Naylor and Schwartz cite (3.5 in their attribution, as returned) was not read. | Named as the origin of the theorem. Lemma A.1 has its own proof and does not depend on it. |
| `Larson2018SurgeryTori` | K. Larson, *Surgery on tori in the 4-sphere*, Math. Proc. Cambridge Philos. Soc. 164 (2018), 109–124, arXiv:1502.06834 (the listing showed v2). | Abstract only. | Attribution of Theorem 1.8 above. Not used in the review's argument. |
| `Montesinos1983TwinsI` | J. M. Montesinos, *On twins in the four-sphere I*, Quart. J. Math. Oxford (2) 34 (1983), 171–199. | Inherited pointer, through the attribution in Naylor and Schwartz. Journal data from memory. | Appendix B, item 2, as a pointer for the quadratic form of the standard torus. The review gives its own short argument there. |

## 2. Existing records used

- `Jablonowski2026Prism`, arXiv:2609.29839 (the record is for v2 of 8 October 2026). Statements returned by the reader on this date: Proposition 8.4, Lemma 8.6, Propositions 8.7 and 8.8, Theorems 8.1 and 8.10, Corollaries 9.17 and 10.1, and the bibliography. Used: Proposition 8.8, as a statement, in A.3 of the review. The review's recognition step rests on the proof in E76 of the tube child, which records that the repository's earlier access to this preprint was an indexed rewritten rendering.
- `GalazGarciaSearle2014`, `Fintushel1976Circle`, `Pao1978Nonlinear`. Not opened. They enter through E76.
- `Fukuda2018Gluck`. Not opened. It enters through B04 and route note 06.
- `DunfieldLipshitzSchuetz2023Local` and the records for Shehper et al. and for Carreras. Not opened. They enter through the signed #75 handoff, the E17 audit and note 06.
- `PlotnickSuciu1987`, `Teragaito1989Twisting`, `Gordon1976Knots`. Not opened. Met as names in the search; not used.
- `HughesKimMiller2024BranchedCovers`. A search snippet that quotes Litherland's description of the fibre of a twist-roll spin. Not used in the review.

## 3. Pointers met in the search, no record written

None of these is used in the review's argument. Their data are as written in the session's notes and were not verified.

- Z. Iwase, a second paper on surgery along torus knots, Japan. J. Math. 16 (1990), 171–196. Not opened.
- Joseph, Klug, Ruppik and Schwartz, arXiv:2007.13244, on stabilization of two-spheres in the four-sphere. Abstract only.
- arXiv:2206.02265, noted as Gay and Hartman, on twists along Montesinos twins. Search snippet only.
- arXiv:1305.4001, noted as Goto and Hayano, Remark 4.6, which restates the relation between Gluck twists and torus surgery. Search snippet only.
- J. A. Hillman, arXiv:2305.00443. A search snippet saying that the prism manifolds of this family have no self-homeomorphism of order six with a fixed point.
- T. Kanenobu, Proc. Japan Acad. Ser. A 64 (1988), 98–101, and M. Teragaito, Proc. Japan Acad. Ser. A 66 (1990), 179–183: constructions in \(S^4\) of fibred two-knots with punctured prism fibres for some orders. The orders the session noted were 5, 11, 13, 19 and then 3, 21, 27, from a search snippet and from Jabłonowski's bibliography as the reader returned it. The publisher's server refused the download of the second paper. This is the basis of the sentence in Section 10 of the review that the search met order seventeen in none of the lists it saw.
- Names from Jabłonowski's bibliography, with no data recorded: Plotnick (1984, 1986), Yoshikawa (1980), Chen (2015), Fintushel (1977, 1978).

## 4. Statements used without a record

- That a homotopy four-sphere becomes standard after stabilization, and that its product with a line is standard (Section 3 of the review). From memory.
- That the Akbulut–Kirby sphere and many Cappell–Shaneson spheres were shown to be standard (Section 3). From memory.
- That a completed coset enumeration determines the order of a finitely presented group (Appendix A.5). Standard.

## 5. Flags

- Before any formal use, read Section 8 of Jabłonowski's preprint and Iwase's proposition in the primary texts. The review's argument was arranged so that neither is needed: Lemma A.1 is proved there, and the recognition step is E76's.
- Novelty of the statement about order seventeen was not established.

## 6. Addendum, 4 December 2026

For the addendum of the review, written in the same session in answer to a question about opening a third series. Reached by two web searches on 4 December 2026 at about 00:30, New York time. Level for all four records: the abstract and the excerpts that the search returned. No page was opened. Four records follow a second comment, dated 4 December 2026, in [references.bib](../references.bib).

| Key | Source and version | Passage as returned | Used for |
| --- | --- | --- | --- |
| `Gompf2010MoreCappellShaneson` | R. E. Gompf, *More Cappell-Shaneson spheres are standard*, arXiv:0908.1914 (v2 of 20 November 2013); Algebr. Geom. Topol. 10 (2010), no. 3. Pages not recorded. | The abstract; the introduction's account of fishtail neighbourhoods and of logarithmic transformations giving diffeomorphisms between examples with different matrices; the remark that Section 4 undoes a Gluck twist; the sentence that the examples are exactly the homotopy spheres with two-knots fibred by punctured three-tori. | The third item of "What the object covers" in the review's addendum. |
| `KimYamada2018IdealClasses` | M. H. Kim and S. Yamada, *Ideal classes and Cappell-Shaneson homotopy 4-spheres*, arXiv:1707.03860 (v2 of 13 April 2018). A journal version dated 30 September 2023 is listed at koreascience.kr; its journal data were not recorded. | The abstract, with Gompf's conjecture confirmed for traces from \(-64\) to \(69\); Conjecture 1 and its description as open. | Status of the family. |
| `ChaKim2024CalegariSpheres` | J. C. Cha and M. H. Kim, *Calegari's homotopy 4-spheres from fibered knots are standard*, arXiv:2411.10051. | The opening of the abstract and the paragraph comparing with the Cappell–Shaneson spheres, which calls their question still open. | Status in 2024. |
| `Iwaki2024CappellShaneson` | K. Iwaki, *Infinite families of standard Cappell-Shaneson spheres*, arXiv:2404.05096v1 (7 April 2024). | The abstract: 145 new infinite families. | Recorded as found; not used in the addendum's argument. |

Pointer without a record: S. Akbulut, *Cappell-Shaneson homotopy spheres are standard*, arXiv:0907.0136, seen as an excerpt.

Flag. "Open" is the state these sources describe in 2018 and 2024. The search showed nothing later that settles the family, and it was not a literature review. The comparison of Lemma A.1 with Gompf's fishtail symmetries rests on excerpts; read Sections 2 and 4 of his paper before stating how the two are related.

## 7. Second addendum, 4 December 2026

For the second addendum of the review, on finiteness. Reached by one web search on 4 December 2026 at about 00:50, New York time. Level: the abstract and the excerpts that the search returned. No page was opened. One record follows a third comment, dated 4 December 2026, in [references.bib](../references.bib).

| Key | Source and version | Passage as returned | Used for |
| --- | --- | --- | --- |
| `BurkeBurtonSpreer2024Census` | R. A. Burke, B. A. Burton and J. Spreer, *Small triangulations of 4-manifolds and the 4-manifold census*. arXiv:2412.04768, dated 9 December 2024 in the excerpt and titled there "Small Triangulations of 4-Manifolds: Introducing the 4-Manifold Census"; SoCG 2025, LIPIcs 332, article 28; Discrete Comput. Geom., doi 10.1007/s00454-026-00818-w. | The abstract: PL types classified for all triangulated four-manifolds with up to six pentachora, except for triangulations homeomorphic to the four-sphere, to the complex projective plane and to one rational homology sphere, with at most four, three and two PL types; conjectured standard. Census sizes 8, 784 and 440,495, in total 441,287. | Item 2 of the second addendum. |

Existing record used: `FaberMurphy2026CensusSphere` (arXiv:2610.27283v1, 19 October 2026). In this session it was seen as search excerpts only: Section 1 with Corollary 1.2, and the passage identifying the fillings with a Cappell–Shaneson pair. The [reference index of 09/02](../../papers/investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/references/README.md) records a fuller reading by that branch's owner, and it is the source of the description of the method in the second addendum.

Pointer met in the search, no record written: arXiv:1712.04915, on trisection genus through triangulations, which repeats the census sizes. Its authors were not shown in the excerpt.

Used without a record, from memory: that the PL and smooth categories agree in dimension four; that the number of smooth structures on the four-sphere is unknown; that no algorithm is known for recognizing the four-sphere. The first master's conditional finiteness statement is taken from the assessment of 27 November in `papers/master/brainstorm/notes/claude/`, not from a new reading of the manuscript.
