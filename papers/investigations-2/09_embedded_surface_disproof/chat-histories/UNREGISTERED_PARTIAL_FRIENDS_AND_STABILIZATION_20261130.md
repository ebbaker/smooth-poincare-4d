# Unregistered partial public record

30 November 2026. Continue embedded-surface investigation. Thread `01a22cef-cbed-7d93-8ff8-1cac726c338a`, turn `01a22cef-ccba-7473-ada2-d267523ed5aa`. Selected public messages read from the native Codex app. The canonical repository exporter declined the structured question content. The answer to the question is shown as its public choice label. This partial record ends during work and excludes the eventual final reply. Individual message timestamps were unavailable from this reader.

Archive navigation, 4 December 2026. Rendered file links are relative to this record. Each link title retains the original desktop address.

## User

Continue investigation /smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof from \`continuation-notes/claude/CONTINUATION_20261130.md\`. Read \`notes/claude/02\`, \`04\`, \`05\` and the brainstorm note of 30 November. First tasks: (1) if KnotJob is authorised, compute the refined invariants on the trace friends of \`17nh_0010647\` and \`18nh_00098198\` and on friend b, using the PD codes in \`numerics/claude/esd_friends/out/\`; (2) a proof packet on Question Q for the native Miller–Schupp presentation; (3) scale the ribbon-knot census with the gap filter (start from \`lib/ribbon_pilot.py\`, seeds from \`snappy.RibbonLinks\`), recomputing first the gap cases recorded in note 05 on an independent diagram and with khoca. Keep Claude files in \`claude\` subfolders, do not edit the lead's register, do not commit.

## Assistant commentary

I’ll read the continuation and cited notes, check the KnotJob authorization, and identify the independent calculations needed before scaling the census. I’ll leave the lead’s register untouched and keep this work uncommitted.

## Assistant question

The continuation says downloading and running KnotJob requires your permission. May I download the author’s release and run it locally on the three supplied friend diagrams?
- Authorize KnotJob
- Leave KnotJob pending

## User response to the KnotJob authorization question

Authorize KnotJob

## Assistant commentary

KnotJob is authorized. I’ll verify its input convention against a small control before running the three friends. For Question Q, the Ren–Willis formulas do give the proposed genus bound if the definite stabilization is standard. The remaining proof obligation is the diffeomorphism for the specific native sphere.

## Assistant commentary

KnotJob reproduced the preprint’s even Sq¹ tuple `(2, 2, 0, 0)` on friend b. The signed trefoil controls passed, and a separate diagram comparison matched friend b to the preprint with both peripheral slopes preserved. Both pilot gap framings also replayed from fresh drillings. The field computations and the two trace-friend runs are still underway.

## Assistant commentary

The expanded census found a right-handed trefoil lift with framing +3 at geodesic length 3.3375, below the pilot’s observed 3.5 threshold. Both fasts and khoca give ordinary \(s=0\) over \(\mathbb F_2\) and \(\mathbb F_3\) on its 28-crossing friend. I’m checking whether another lift in the same marked knot class changes how that result should be interpreted.

## Assistant commentary

The signed diagram for the \(10_{35}\) pilot case changes to the unknot at one positive crossing. Blowing up that double point gives a disk with the required \(+4\) framing, so this lift has a definite-side disk after all. The \(10_{87}\) lift still has a genuine framing obstruction on the side tested.

## Assistant commentary

The sign check gives a conclusion about one trace friend already. Friend b has \(s_+^{Sq^1}=2\), while sliceness of `17nh_0010647` would force that coordinate to be at most zero. With the marked surgery identification, this reproduces the preprint’s nonsliceness obstruction. The verified zero-trace identification transfers nonsliceness to #20, even though its own refined tuple is still unknown.

## Assistant commentary

The cutoff-5 census finished on four new ribbon seeds. It produced 32 marked friend classes from 4,914 geodesics. For the new `K13n3162` friend at length 3.3375, the search found no second lift through length 5 that removes the framing obstruction. Its ordinary \(s\) is zero over all three fields. I’m extending the shorter cutoff across more seeds while the larger calculations run.

## Assistant commentary

Khoca has now returned \(s=0\) over \(\mathbb F_2\), \(\mathbb F_3\), and \(\mathbb Q\) on the independently redrawn \(10_{35}\) friend. The rational result also agrees with exact arithmetic on a second projection. The \(10_{87}\) computation remains open. One scan reached nearly 20 million differential entries before its cutoff, and a separate khoca gluing order ran for 20 minutes without reaching a terminal page.

## Assistant commentary

KnotJob also returned the **odd Sq¹ tuple \((0,0)\)** for friend b on the first published diagram. The same signed knot now has direct replays of both published Sq¹ values. I’m using that diagram for the remaining modes. The last \(10_{87}\) scan passed its widest stretch, then reached the 6 GiB memory limit at crossing 35 of 72.

## Assistant commentary

Friend b’s full KnotJob panel is complete. The sum Sq¹ tuple is \((2,2,0,0)\), odd BLS modulo \(32768\) is \((0,0)\), and complete reduced LS is \((0,2)\). Ordinary \(s\) is zero over all three fields. For the two trace friends, the last runs use orders selected by measuring the size of the intermediate complexes.

## Later read on 30 November 2026

The app now returned the preceding turn’s completed public reply, followed by the new public question and commentary. This file remains an unregistered partial record.

### Assistant final reply to the investigation request

### KnotJob

Friend b’s full panel is complete. Ordinary \(s\) is zero over \(\mathbb Q,\mathbb F_2,\mathbb F_3\). Even and sum Sq¹ both give \((2,2,0,0)\), odd Sq¹ and odd BLS modulo \(32768\) both give \((0,0)\), and complete reduced LS gives \((0,2)\). Two signed diagrams independently reproduced the even tuple. [KnotJob results and receipts](../numerics/codex/knotjob/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/knotjob/README.md")

The even coordinate \(s_+^{Sq^1}=2\) reproduces the obstruction to smooth sliceness of `17nh_0010647` on the checked surgery identification. Its verified zero-trace identification transfers nonsliceness to friend #20. **The refined tuples of #20 and `18nh_00098198` #11 remain unresolved** after reordered runs of up to 1,200 seconds each. [Marked surgery checks](../numerics/codex/friend_markings/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/friend_markings/README.md") · [Ren’s adjunction theorem](https://arxiv.org/html/2502.20728v1)

### Native Question Q

**Question Q remains open.** The proof packet establishes that a standard one-plane stabilization would force the native genus of \(D\#D\) to be exactly two. It also identifies a concrete sufficient condition for Q: a single embedded square-zero sphere meeting both the transported positive line and the standard line once each. Constructing that common sphere remains the geometric step. [Proof packet](../notes/codex/QUESTION_Q_20261130.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/notes/codex/QUESTION_Q_20261130.md")

### Ribbon census

The census completed four new seeds through length 5 and ten more through length 3.5, yielding **52 marked friend classes**. Twelve additional short searches remained incomplete. A `K13n3162` lift at length **3.33751724** falls below the pilot’s observed threshold. Its right-handed trefoil framing \(+3\) fails the definite-disk test, and its friend has ordinary \(s=0\) over all three fields. [Census and search bounds](../numerics/codex/census/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/census/README.md")

The \(10_{35}\) pilot lift **does** admit the required square-\(-4\) disk. Khoca independently returned zero in all three fields. For \(10_{87}\), two fresh diagrams confirmed the left-handed trefoil lift at framing \(-3\). All three field values remain unknown. The last \(\mathbb F_2\) run reached the 6 GiB limit at crossing 35 of 72. [Disk proof](../notes/codex/PILOT_DEFINITE_DISK_20261130.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/notes/codex/PILOT_DEFINITE_DISK_20261130.md") · [Independent replays](../numerics/codex/gap_replay/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/gap_replay/README.md")

The work is uncommitted, and the lead’s register retains its original hash. The transcript exporter rejected the structured authorization card, so the public capture is partial. [Continuation handoff](../continuation-notes/codex/CONTINUATION_20261130.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/continuation-notes/codex/CONTINUATION_20261130.md") · [Partial public record](UNREGISTERED_PARTIAL_FRIENDS_AND_STABILIZATION_20261130.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/chat-histories/UNREGISTERED_PARTIAL_FRIENDS_AND_STABILIZATION_20261130.md")

### User

Can you clarify what this means for SPC4

### Assistant commentary

I’ll check how the knot results and the conditional genus bound fit into the proposed construction of an exotic four-sphere.

## Later public messages on software provenance

### Previous completed assistant reply on SPC4

**SPC4 remains open.** It asks whether every smooth homotopy four-sphere is diffeomorphic to the standard \(S^4\). Our strongest result rules out two particular knots from serving as the slice knot in a proposed counterexample.

The knot construction needs two knots with the same zero surgery, meaning the same three-manifold results from surgery on either knot. One knot must be **slice**: it bounds a smooth disk in the standard four-ball. If the other knot is provably nonslice, the construction produces a homotopy four-sphere in whose puncture that second knot *does* bound a smooth disk. That difference would distinguish the sphere from standard \(S^4\) and disprove SPC4. [Manolescu–Piccirillo](https://arxiv.org/abs/2102.04391)

- **For `17nh_0010647`,** the hope was that it supplied the slice knot. Friend b’s measured invariant is \(+2\), while sliceness of `17nh_0010647` would force it to be at most zero. On the checked surgery identifications, this rules out `17nh_0010647` and its trace friend #20 as the slice knot. Another knot with the same zero surgery could still fill that role. [Obstruction and sign check](../numerics/codex/knotjob/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/knotjob/README.md")
- **For the ribbon knot \(10_{87}\),** the slice disk is already known. Here a verified **nonzero** Rasmussen invariant on friend #862 would supply the missing nonsliceness obstruction and, with the checked surgery relation, give a counterexample. Its value remains unknown. The zeros obtained on other ribbon-knot friends leave their sliceness undecided. [Independent replays](../numerics/codex/gap_replay/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/gap_replay/README.md")
- **For the Miller–Schupp sphere,** the proposed witness is a genus-one surface for a knot whose minimum genus in the standard four-ball is two. Constructing that surface in the punctured candidate sphere would disprove SPC4. We showed that a **yes** answer to Question Q would force the genus there to be two as well, closing this particular test. A **no** answer to Q would itself establish that the candidate sphere is exotic, since standard \(S^4\) automatically satisfies Q. Q remains unresolved. [Native proof packet](../notes/codex/QUESTION_Q_20261130.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/notes/codex/QUESTION_Q_20261130.md")

### User

Are the tools that we're using ones that were created in this repo or are they known?

### Assistant commentary

I’ll check the recorded software versions and source files so I can distinguish the published programs from the code written for this investigation.

## Later public messages on theoretical dependencies

### Previous completed assistant reply on software provenance

Both. **The result that matters most for SPC4 here, friend b’s even Sq¹ tuple \((2,2,0,0)\), came from Dirk Schütz’s official, unmodified KnotJob release.** We reproduced it on two diagrams of the same signed knot. That checks the diagram choice using the same software implementation. [KnotJob](https://www.maths.dur.ac.uk/users/dirk.schuetz/knotjob.html) · [Our run records](../numerics/codex/knotjob/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/knotjob/README.md")

| Tool | Origin | What it did here |
|---|---|---|
| **KnotJob** | Established external research software | Computed friend b’s ordinary and refined invariants. [Author’s site](https://www.maths.dur.ac.uk/users/dirk.schuetz/knotjob.html) |
| **SnapPy, Spherogram, and `RibbonLinks`** | External topology software and a distributed census | Supplied ribbon knots, manipulated diagrams, drilled geodesics, and compared knot exteriors and their surgery slopes. [SnapPy census documentation](https://snappy.computop.org/censuses.html#snappy.RibbonLinks) |
| **khoca** and **`knot_floer_homology`** | External research packages | Khoca provided independent ordinary Rasmussen \(s\) calculations. The Floer package computed invariants including \(\tau\). [Khoca](https://github.com/LLewark/khoca) · [Knot Floer package](https://github.com/3-manifolds/knot_floer_homology) |
| **`fasts`** | Written for this repo during the Claude investigation | Implements published algorithms of Bar-Natan and Schütz. The repo records agreement with khoca in **3,504 finite-field comparisons across 1,168 diagrams**. The exact-rational extension was also written here. [Implementation and validation](../numerics/claude/esd_friends/fasts/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/claude/esd_friends/fasts/README.md") |
| **Friend search and gap filter** | Written for this repo | Chose which geodesics and slopes to test, tracked the signed identifications, and applied the mathematical disk criteria. The reported **52 marked friend classes** are an output of this custom search using SnapPy. [Census method and checks](../numerics/codex/census/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/census/README.md") |

For the nonsliceness conclusion, there are two things to trust separately. **KnotJob supplies the numerical invariant.** Applying it to `17nh_0010647` also depends on identifying the correct knot, mirror, and surgery slopes. That part used project-written checks built on SnapPy, including a fresh drilling and a signed comparison to the published diagram. [Identification checks](../numerics/codex/friend_markings/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/friend_markings/README.md")

### User

But I mean do any of the tools come from some of the theoretical, not just coding, tools that we've developed, like the tools related to constructing a symplectic form on the punctured manifold, or is that only being used in 08_last_circle_proof

### Assistant commentary

I’ll trace the punctured-manifold symplectic construction through 08, 09, and their cited predecessors, and check which results in 09 actually depend on it.


### Assistant final reply

**Yes, 09 uses theoretical tools developed in this project. The punctured-manifold symplectic construction itself is used beyond 08, but the recent friend-b obstruction and ribbon census did not require it.**

**What 08 is trying to prove.** Investigation 01 constructs a family of closed self-dual two-forms on \(M\setminus\{p\}\) with prescribed behavior at infinity. If one member is nonzero everywhere, it gives a symplectic form with the end behavior needed to recognize \(M\) as the standard \(S^4\). Finding such a member on every smooth homotopy sphere is the open step. Investigations 02 and 03 study the zeros and the geometry around them. Investigation 07 also uses this theory to characterize the minimum number of zero circles. **08 focuses on eliminating the last circle.** [08 overview and division of work](../../08_last_circle_proof/research-overview/OVERVIEW.md#the-objects-and-the-implication-to-be-proved "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/08_last_circle_proof/research-overview/OVERVIEW.md:7") · [07 zero-circle theorem](../../07_counterexample_tests/02_invariants/manuscript/genus_pole_and_centered_twistor_tests.tex#L136 "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/07_counterexample_tests/02_invariants/manuscript/genus_pole_and_centered_twistor_tests.tex:136")

**What 09 actually imports.** On the Miller–Schupp sphere, 09 uses the explicit puncture and handle coordinates developed in 01 and 05, together with a surface theorem from 07. For example, a surface that saves one genus relative to the standard four-ball must intersect **each** of the two original belt spheres at least twice. That gives a concrete restriction on where a proposed genus-one surface can lie. In the knot-friend work, 09 instead uses a handle argument to identify equal zero traces, and the friend-b obstruction uses the measured invariant with Nakamura’s and Ren’s theorems. [09’s dependency map](../research-overview/OVERVIEW.md#a-strict-genus-saving-in-a-coordinate-puncture "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/research-overview/OVERVIEW.md:23") · [Friend-b argument](../numerics/codex/knotjob/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/numerics/codex/knotjob/README.md")

**There is a direct bridge.** On the *same* candidate sphere, a zero-free pole form of the prescribed kind would establish standardness and rule out 09’s proposed genus saving. Conversely, if 09 exhibited the genus-saving surface, it would establish exoticness and rule out **every** such zero-free choice on that sphere. The master manuscript makes this connection explicit. And 09 already uses symplectic filling theory in a narrower way: for its hypothetical ribbon-disk construction, a compatible Stein structure would force the resulting homotopy ball to be the standard ball, contradicting the companion knot’s nonsliceness. That is a restriction on a proposed construction; the existence of a global symplectic form on the candidate puncture remains open. [Master manuscript, surface-to-pole implication](../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex#L1389 "/Users/ebbaker/Documents/smooth-poincare-4d/papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex:477") · [09’s Stein argument](../manuscript/embedded_surfaces_and_exotic_spheres.tex#L337 "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/manuscript/embedded_surfaces_and_exotic_spheres.tex:245")

## Turn 01a22d5a-dc6b-75f3-97c4-bce5cd3f4945

Public text recovered from the native app for this turn. The repository exporter declined structured public content. The record ends before the final reply.

### User

So currently you have tried a few different knot choices for certain candidates such as `17nh_0010647`, but have not yet found the obstruction that you're looking for? Do you think this is the most efficient way to find an obstruction? Can you do a search through the repo, and literature, to make sure that you are using the most optimal strategy to find the obstruction? Also, we might want to do a simultaneous search to prove the lack of an obstruction for the same sphere, so that for any given candidate we are checking both possible cases. Please also research if there are more efficient ways to perform that search, also using the tools in our repo.&#x20;

Please create two new sub-investigations to find these optimal tools for obstruction searches or proving equivalence to S^4. Make these within 09_embedded_surface_disproof, following INVESTIGATION_SETUP_WORKFLOW, and write initial manuscripts describing the current workflow, and citing the relevant sources from the repo, literature sources, and code bases within the repo or external to it.


### Assistant commentary

I’ll check what the `17nh_0010647` result already settles, then review the repo and literature for ways to test both exoticness and standardness on the same candidate. I’ll use the investigation setup workflow to create the two branches and their initial manuscripts.

### User

We should probably also organize the searches within different candidates into subfolders. Could you make a folder called examples, with sub-folders for the different test cases that we've studied as well, and the results that have been obtained so far. I think organizing it better might help in the search


### Assistant commentary

I’ll add a shared `examples/` folder so both searches refer to the same test cases. Each case will record the object studied, the result obtained, the evidence files, and what remains open. I’ll also use the PDF skill to check the two manuscripts.

### Assistant commentary

I found the saved one-band ribbon disk for `10_87` in the validation data. That gives the recognition search a concrete disk to start from. The remaining step is to match its signed boundary to the surgery diagram and carry the actual gluing map through the proof.

### Assistant commentary

The signed framings rule out one recognition shortcut for two priority cases. For `10_87` #862 and `K13n3162` #75, the recorded gluing map cannot extend over the knot traces. Either closed sphere could still be standard. I’m recording that distinction in both manuscripts so the recognition search starts with handle cancellations on these cases.

### Assistant commentary

The examples directory now has 56 case folders and 26 individual friend records. Both manuscripts compile. I’ve checked the case links and rendered every manuscript page, including the tables, equations and references.

### Assistant final answer

**For `17nh_0010647`, we found a knot obstruction. The closed-sphere question remains open.** The refined invariant on friend b, together with the signed surgery data, rules out a smooth slice disk for `17nh_0010647` in the standard four-ball. Its trace friend #20 is nonslice as well. That rules out both as the slice input for this construction. A different knot with the same zero surgery could still supply the required disk. [Case record](../examples/17nh_0010647/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/examples/17nh_0010647/README.md") · [Giraudin’s preprint](https://hexagonmath.org/2611.00989v1)

I created the two sub-investigations and a shared [examples directory](../examples/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/examples/README.md"). It contains **56 case folders and 26 individual friend records**, with links to the diagrams, computations, proofs and unsuccessful runs. Both branches use the same disk, orientation and gluing data when drawing conclusions about a particular sphere.

### Where the search effort is best spent

| Case | Obstruction search | Recognition of the same sphere |
|---|---|---|
| [Native Miller–Schupp sphere](../examples/miller_schupp_native/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/examples/miller_schupp_native/README.md") | A genus-one surface for the prescribed knot would distinguish this sphere. The repo already rules out every single compression of the displayed genus-two surface. | The closed sphere is specified now. Use its framed handles for a cancellation proof, or the project’s punctured symplectic-form criterion if a global zero-free form with the required end can be constructed. |
| [`K13n3162` #75](../examples/K13n3162/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/examples/K13n3162/README.md") | Best first refinement test. The friend has 28 crossings and ordinary \(s=0\) over three fields. Two specific integral Khovanov groups can determine whether the even plus refinement has anything to add. [Schütz, Theorem 5.8](https://arxiv.org/pdf/2202.00445#page=15) | The recorded gluing has odd framing \(+3\), which rules out extension over the knot traces. Use the saved ribbon disk to build and simplify the closed handle diagram. |
| [`10_87` #862](../examples/10_87/README.md "/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/examples/10_87/README.md") | The ribbon disk and signed friend identification replayed. Ordinary \(s\) remains unknown. The last 6 GiB run stopped at crossing 35 of 72, so a better diagram is the next useful computational advance. | The recorded framing is \(-3\), also odd. Carry its framed attaching curve onto the ribbon-disk diagram and look for direct cancellations. |

The literature supports this ordering without establishing a universal optimum. Kegel–Spreer already tried a broader search on the three named knots and Conway. They recovered 184 diagrams at one stage, with median crossing number 268, and identified diagram extraction as the bottleneck. On the recognition side, Oliveira-Smith’s proof for `18nh_00000601` shows why direct cancellation is worth pursuing even when the gluing map cannot extend over the traces. That particular closed sphere is standard. [Kegel–Spreer, §6.4](https://arxiv.org/html/2603.22438v2#S6.SS4) · [Manolescu–Piccirillo, §3](https://arxiv.org/html/2102.04391) · [Oliveira-Smith, §2](https://arxiv.org/html/2603.23717v1#S2)

### Initial manuscripts

**Obstruction search** covers candidate selection, tests that can eliminate unnecessary invariant computations, and the evidence required for a closed counterexample.

:codex-file-citation{path="/Users/ebbaker/Documents/smooth-poincare-4d/output/pdf/09_embedded_surface_disproof/01_obstruction_search/obstruction_search.pdf" purpose="output"}

**Standard-sphere recognition** covers trace extension, direct handle cancellation, triangulations and the project’s punctured symplectic-form route.

:codex-file-citation{path="/Users/ebbaker/Documents/smooth-poincare-4d/output/pdf/09_embedded_surface_disproof/02_standard_sphere_recognition/standard_sphere_recognition.pdf" purpose="output"}

Both manuscripts compiled and passed visual review. The work is uncommitted, and I verified that the parent progress register matches its original contents. The chat exporter could not preserve a structured message, so the public capture remains partial.

## Turn `01a22d6d-6b6c-7382-ad18-c0afbc66c74f`

### User

Please review this work claiming to prove **`17nh_0010647` is not smoothly slice, include it and related references using REFERENCE_WORKFLOW if they are not already there, and determine whether that gives any useful tools or information for our search**

### Assistant commentary

I’ll check the preprint’s proof against its cited theorems and the repo’s signed diagram replays, then record which conclusions and search methods carry over to other candidates.

### User

[https://hexagonmath.org/2611.00989v1](https://hexagonmath.org/2611.00989v1)

### Assistant commentary

The paper’s contradiction checks out on the signed 45-crossing friend. I also found a way to reuse that single invariant value through two successive trace embeddings. I’m checking the reverse framings and independently rebuilding the surgery data before applying it to other members of the same class.

### Assistant commentary

The signed surgery calculations also rule out sliceness for friends #12, #1019 and #1127. That accounts for every friend in our recorded sample. I’m updating the case index and manuscripts so they point future searches toward the cases that remain open.

### Assistant final answer

````text
**The reviewed proof supports the claim that `17nh_0010647` is not smoothly slice.** If the knot bounded a smooth disk in the standard four-ball, Nakamura’s theorem and Ren’s inequality would force the positive even \(s^{\mathrm{Sq}^1}\) invariant of its signed friend **b** to be at most zero. We reproduced the value **2** on a second diagram of b and checked that the surgery identifies the correct mirror image. Ordinary Rasmussen \(s\) vanishes here, so the refinement detects something the earlier search missed. [Preprint](https://hexagonmath.org/2611.00989v1) · [Proof review and computational checks](/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/reviews/codex/GIRAUDIN_17NH0010647_20261130.md)

Two details in the preprint needed repair. The inequality uses the Euler characteristic of the punctured disk, an annulus. The author’s automated Hopf-link test is also insufficient on its own. We verified both Hopf sublinks directly on the published diagram. The numerical check still uses the same KnotJob implementation as the author.

**One computation also settled three more of our cases.** Friend #12 transfers directly to b. Friends #1019 and #1127 each transfer through `17nh_0010647` to b. In every case, a slice disk would contradict the same measured value of 2. Together with earlier results, this rules out the seed and **all six recorded friends** as ordinary slice knots. For a newly discovered friend, the efficient first test is now to check for a signed sequence of surgery maps to b before computing another Khovanov complex. [Maps, framings and replay scripts](/Users/ebbaker/Documents/smooth-poincare-4d/papers/investigations-2/09_embedded_surface_disproof/examples/17nh_0010647/negative_chain/README.md)

**For SPC4**, this closes the slice-disk route for those seven knots. The full zero-surgery class, the smooth type of a candidate sphere, and the separate seeds `16n68278` and `18nh_00098198` remain open.

I updated the [reference catalog](/Users/ebbaker/Documents/smooth-poincare-4d/references/README.md:265) to cover all nine references in the preprint, its software and the companion dataset. All three manuscripts compile. The lead’s register was untouched, no commit was made, and the public chat capture remains partial.
````

## Turn 01a22d80-4d86-7ae0-92b5-049ff068cef7

### User

Please make sure that all of these results are included in the appropriate manuscripts. Then please write a continuation note within 09_embedded_surface_disproof for the next session to keep working on these results. Also please consider whether ruling out these examples might strengthen the case that SPC4 might actually be true, and if so please consider whether there is any inspiration for a general proof that might come out of these examples. From this, please write a brainstorm note within 08_last_circle_proof, and a separate continuation note to look for this general proof, continuing the research there with the additional insight from this sibling investigation.

### Assistant commentary

I’ll check the three 09 manuscripts against the proof review and signed computations, then write a handoff for 09. For 08, I’ll trace which parts of the knot argument might help recognize a homotopy sphere and identify a first test for that idea.

### Assistant commentary

The seven exclusions share one zero-surgery class and one decisive invariant, so they carry less weight for SPC4 than seven independent sphere tests would. For 08, I found a way to turn the idea of following signed paths into a test of boundary action. It passes an exact example on the standard sphere, even though some individual trajectory segments have negative action. The open step is to find suitable geometry on an arbitrary homotopy sphere.

### Assistant commentary

The 09 manuscripts now include the signed paths, the limits of the census, and what a disk in a specified sphere would imply after negative stabilization. The 08 manuscript includes the boundary-action test and its exact Hopf example. I’m using the PDF skill to check the rebuilt manuscripts and the three handoff links.
