# Source notes for the reviews of 08 and 09

29 November 2026 (America/New_York). Prepared for Edward B. Baker III by Claude (Anthropic), model Claude Fable 5.2 (`claude-fable-5-2`), in one Claude Cowork session, following [REFERENCE_WORKFLOW.md](../../REFERENCE_WORKFLOW.md). No human has checked it.

This receipt records the sources of four documents written today: the [review of 08 and its child](../../papers/investigations-2/08_last_circle_proof/reviews/claude/REVIEW_08_LAST_CIRCLE_PROOF_20261129.md), its [companion note](../../papers/investigations-2/08_last_circle_proof/brainstorm/notes/claude/RIGID_ENCLOSING_SPHERES_AND_DEGREE_ONE_LINES_20261129.md), the [review of 09](../../papers/investigations-2/09_embedded_surface_disproof/reviews/claude/REVIEW_09_EMBEDDED_SURFACE_DISPROOF_20261129.md) and its [companion note](../../papers/investigations-2/09_embedded_surface_disproof/brainstorm/notes/claude/DISK_SEARCH_AND_DEFINITE_RESULTS_20261129.md). The bibliography entries are in [references.bib](../references.bib) under the comment dated 29 November 2026.

How sources were reached. All inspection was on 29 November 2026, by web search and by a text reader that converts a page or PDF to text and answers questions about it. The reader stops after roughly 80 to 90 thousand characters, so the later parts of long papers were out of reach; where that happened it is said. No file was downloaded or stored. Inspection levels use the workflow's terms: inherited pointer, discovered, abstract only, checked passage, full reading. Nothing below is a full reading.

## 1. New records, inspected

| Key | Source and version | Level and passage | Used for |
| --- | --- | --- | --- |
| `DunfieldGong2025Ribbon` | N. M. Dunfield and S. Gong, *Ribbon concordances and slice obstructions: experiments and examples*, [arXiv:2512.21825v1](https://arxiv.org/abs/2512.21825v1), 26 December 2025 | Abstract; checked passage for the introduction, including Theorem 1.12, and the text up to about Section 5.3. Section 5.13, Theorem 5.14 and Table 11 were beyond the reader's limit and are known to me only through the repository's own record (09 reference index, first row) and through the two sources below. | Census numbers in the review of 09 (352.2 million knots, about 11,400 undecided smoothly, about 1.6 million slice and all ribbon); the implication from sliceness of `16n68278` |
| `Manolescu2026KnotsFourManifolds` | C. Manolescu, *From knots to four-manifolds*, [arXiv:2601.05425v2](https://arxiv.org/abs/2601.05425v2); v1 8 January 2026, v2 29 March 2026 | Checked passage: Section 7.3 of the PDF, which lists `16n68278` as of unknown sliceness with a zero-surgery friend that is not slice | Published status of the knot |
| `OliveiraSmith2026DunfieldGongSphere` | T. Oliveira-Smith, *A Dunfield–Gong 4-sphere is standard*, [arXiv:2603.23717v1](https://arxiv.org/abs/2603.23717v1), 24 March 2026 | Abstract only: a homotopy sphere constructed by Dunfield and Gong is standard, hence `18nh_00000601` is slice in the standard ball | One of the two resolved instances of the strategy |
| `Nakamura2023TraceEmbeddings` | K. Nakamura, *Trace embeddings from zero surgery homeomorphisms*, J. Topol. 16 (2023), no. 4, 1641–1664, [doi:10.1112/topo.12319](https://doi.org/10.1112/topo.12319); read as [arXiv:2203.14270v1](https://arxiv.org/abs/2203.14270v1), 27 March 2022 | Abstract; checked passage, once: Lemma 2.2, Lemma 3.1, Corollary 3.2, Theorem 3.3, Lemma 3.5, Theorem 3.9, Theorem 3.13, Theorem 4.3, Corollary 4.4. Hypotheses as I read them: an RBG link whose component $R$ is an unknot with framing $\pm1$; conclusion that sliceness of one knot gives a null-homologous disk for the other in a punctured $\mathbb{CP}^2$ of the corresponding orientation. Signs and orientations not checked. Journal data from a search result, not from the publisher's page. | Review of 09, Section 4; companion note, Section 3 |
| `KegelSpreer2026ExoticTraces` | M. Kegel and J. Spreer, *The search for exotic knot traces*, [arXiv:2603.22438v2](https://arxiv.org/abs/2603.22438v2); v1 23 March 2026, v2 25 March 2026 | Abstract; checked passage: Algorithms 1 and 3 to 6 and Sections 6.3 and 6.4. As read: seed family of the Conway knot and three Dunfield–Gong knots; 17 knots in the second family; 5,196 diagrams of 1,950 knots in the third; 201 friends; 184 diagrams tested with 30,000 bands each without a ribbon certificate; later families of 1,414 and 78 knots; 3,643 diagrams in all. Section 6.3 calls the Dunfield–Gong knots "not smoothly slice" where Section 6.4 says they admit a friend that is not smoothly slice; the second is the accurate statement. | Review of 09, Section 4; companion note, Section 2 |
| `DunfieldLipshitzSchuetz2023Local` | N. M. Dunfield, R. Lipshitz and D. Schütz, *Local equivalence and refinements of Rasmussen's s-invariant*, [arXiv:2312.09114v3](https://arxiv.org/abs/2312.09114v3); v1 14 December 2023, v3 13 November 2025 | Abstract only. Proposition 6.28 is the branch's reading, not mine. | Companion note for 09, Section 3 |
| `Agol2022RibbonOrder` | I. Agol, *Ribbon concordance of knots is a partial ordering*, Commun. Amer. Math. Soc. 2 (2022), 374–379, [doi:10.1090/cams/15](https://doi.org/10.1090/cams/15), arXiv:2201.03626 | Discovered; data from a search result; not read | Reference for the successor relation in the review of 09, Section 3 |
| `Zarco2026MS14` | GitHub repository [`alejandrozarco/andrews-curtis-ms14`](https://github.com/alejandrozarco/andrews-curtis-ms14), first published 30 September 2026 according to its README | Checked passage: the README. As read: the three presentations MS$(2,x^{-2}y^{-1}x^2y)$ = `(XyyxYYY, XXXYxxy)` with identifier ac-02089, MS$(2,x^{-2}y^{-1}x^2y^{-1})$ = `(XyyxYYY, XXXYxxY)` with ac-08126, and AK(3) = `(xxxYYYY, xyxYXY)` with ac-00399; exhaustive enumeration under caps 29 to 32 on total length with 2,267,706 / 5,349,664 / 15,165,074 / 32,699,098 states from the first and 6,331,998 / 11,889,832 / 39,047,968 / 71,499,215 from the second, containing neither AK(3), nor the trivial pair, nor the other start; a certificate of 1,066 moves with peak length 41 from the first to `(xxyxxYY, xyXYYXy)`. Unreviewed; produced with AI assistance, as I read its own description; I ran none of it and did not verify its move model. Whether it is the artifact behind the post recorded in E17 I could not establish; the date, the cap and the identifier agree. | Review of 08, Section 4 |
| `Peteracs2026MillerSchupp` | GitHub repository [`peteracs/ac-miller-schupp`](https://github.com/peteracs/ac-miller-schupp), undated, copyright 2026 | Checked passage: the README. As read: 78 new trivialisations and 27 new links to AK(3) for $n=3$; no new result for $n=2$, 32 presentations open. Unreviewed; not run. | Review of 08, Section 4 |

The zarco README names a further repository, `nahomar/andrews-curtis-solver`, which I did not open; it has no record.

## 2. New pointers, from memory

The following entries were added with the bibliographic data I remember. None was opened in this session, and each carries a note saying so in the bibliography. They should be verified before any of them is cited in a manuscript.

| Key | Source as remembered | Used for |
| --- | --- | --- |
| `Hom2017Survey` | J. Hom, *A survey on Heegaard Floer homology and concordance*, J. Knot Theory Ramifications 26 (2017), no. 2, 1740015 | $\epsilon=0$ exactly when $\nu^+$ vanishes for the knot and its mirror (review of 09, Section 2) |
| `ManolescuMarengonSarkarWillis2023` | C. Manolescu, M. Marengon, S. Sarkar and M. Willis, *A generalization of Rasmussen's invariant, with applications to surfaces in some four-manifolds*, Duke Math. J. 172 (2023), 231–311 | The inequality for null-homologous disks in $\mathbb{CP}^2$ (note for 09, Section 3) |
| `Gompf1998Handlebody` | R. E. Gompf, *Handlebody construction of Stein surfaces*, Ann. of Math. 148 (1998), 619–693 | Stein form of a two-handlebody (note for 09, Section 4) |
| `Eliashberg1990Filling` | Y. Eliashberg, *Filling by holomorphic discs and its applications*, LMS Lecture Note Ser. 151 (1990), 45–67 | Stein fillings of the three-sphere (note for 09, Section 4) |
| `HoferLizanSikorav1997Genericity` | H. Hofer, V. Lizan and J.-C. Sikorav, *On genericity for holomorphic curves in four-dimensional almost-complex manifolds*, J. Geom. Anal. 7 (1997), 149–159 | Automatic regularity of closed lines (note for 08, Section 2) |
| `Siefring2011Intersection` | R. Siefring, *Intersection theory of punctured pseudoholomorphic curves*, Geom. Topol. 15 (2011), 2351–2457 | Tools named in the note for 08, Section 4 |
| `Wendl2010Automatic` | C. Wendl, *Automatic transversality and orbifolds of punctured holomorphic curves in dimension four*, Comment. Math. Helv. 85 (2010), 347–407 | same |
| `Wendl2010StronglyFillable` | C. Wendl, *Strongly fillable contact manifolds and J-holomorphic foliations*, Duke Math. J. 151 (2010), 337–384 | same |
| `Hutchings2014ECHNotes` | M. Hutchings, *Lecture notes on embedded contact homology*, Bolyai Soc. Math. Stud. 26 (2014), 389–484 | same |
| `Honda2004LocalProperties` | K. Honda, *Local properties of self-dual harmonic 2-forms on a 4-manifold*, J. reine angew. Math. 577 (2004), 105–116 | Idea set aside in the note for 08, Section 5 |
| `GayKirby2004VanishOnCircles` | D. T. Gay and R. Kirby, *Constructing symplectic forms on 4-manifolds which vanish on circles*, Geom. Topol. 8 (2004), 743–777 | same |
| `Bridson2015Complexity` | M. R. Bridson, *The complexity of balanced presentations and the Andrews–Curtis conjecture*, arXiv:1504.04187 | Bounded searches are not evidence (review of 08, Section 4) |
| `HavasRamsay2003BreadthFirst` | G. Havas and C. Ramsay, *Breadth-first search and the Andrews–Curtis conjecture*, Internat. J. Algebra Comput. 13 (2003), 61–68 | Classical bounded search; context for the same passage |

## 3. Existing records used

| Key | What I relied on, and at what level in this session |
| --- | --- |
| `Gerig2021Homotopy` | arXiv:1905.10938v3 through the reader, checked passages: Theorem 1.6 (attributed there to Taubes, with a sketch in Appendix A by weighted Hodge theory and Honda's perturbation); Question 1, whose parts include uniqueness of the disc for a single twisted circle; Example 1.7 with its holomorphic disc; the second main result, stated for forms with no twisted circles (curves with intersection number one with every linking sphere, components embedded or covers of embedded planes, index zero); the statement that the cobordism maps are the identity. |
| `Echeverria2020Naturality` | Abstract on the arXiv listing (1808.06564). Theorem 1 and its corollaries as cited by the manuscript were not read. |
| `McDuff1987Convex`, `Eliashberg1992Contact`, `KronheimerMrowka2007Monopoles`, `Gromov1985PseudoHolomorphic`, `Taubes1999SelfDualHarmonic`, `Perutz2006ZeroSets` | Not opened. Statements about them are from memory and from the repository's records in 03 and master-2. For Gromov's theorem I use the form in which a symplectic four-manifold that is standard at infinity and on which the form is exact is symplectomorphic to $\mathbb R^4$ by a map that is the given one near infinity. For Taubes I rely on 03's reading for existence of the degree-zero and degree-one currents; the version with two prescribed points was not checked by me. |
| `Palais1960Extending`, `Cerf1968Gamma4` | Not opened. Used for the disc theorem and for the gluing of two balls in Proposition A of the review of 08. |
| `ShehperEtAl2025AC`, `Carreras2026Length14`, `FaganEtAl2026TwoHump` | As recorded in the master-2 audit E17, which I read. Carreras's abstract was seen in a search result. |
| `ManolescuPiccirillo2021ZeroSurgeries`, `RenWillis2024Khovanov`, `Gordon1981RibbonConcordance` | Not opened in this session. |
| `Lee2026LinkingFormSplittings` | Listing of arXiv:2610.40183v2 confirmed (v1 30 October 2026, v2 5 November 2026 as I read the listing). Lemma 3.1 and Proposition 3.8 are the branch's reading. The 09 manuscript links this preprint through `borowiecki.dev`, not through arXiv. |
| `NiWu2013Cosmetic` | Surgery formula for correction terms, from memory, used in a check script. |

## 4. Statements without a record

The 09 manuscript's imports on ribbon concordance and torsion (Zemke; Levine–Zemke; Juhász–Miller–Zemke) and on tangle sums (Eudave-Muñoz and others) are cited in its own bibliography; I did not read them and added no record. The genus-one classification of broken fibrations (Hayano; Baykur–Kamada) is used as recorded in 03. The post of 30 September 2026 and its November follow-up are known to me only through E17.

## 5. Corrections and open metadata

The link to Lee's preprint in the 09 manuscript should point to arXiv. Nakamura's journal pages and Agol's journal data should be confirmed on the publishers' pages. The account names of the two GitHub repositories are recorded as authors because the READMEs, as read, give no other name that I could tie to them with confidence.

## 6. Changes made with this receipt

Twenty-two entries were appended to `references.bib` under one dated comment: nine for Section 1 and thirteen for Section 2. One paragraph pointing here was added to the [root index](../README.md), to the [08 index](../../papers/investigations-2/08_last_circle_proof/references/README.md) and to the [09 index](../../papers/investigations-2/09_embedded_surface_disproof/references/README.md). No existing record was altered.
