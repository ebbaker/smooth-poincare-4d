# Unregistered partial public record

30 November 2026. Continue embedded-surface investigation. Thread `01a22cef-cbed-7d93-8ff8-1cac726c338a`, turn `01a22cef-ccba-7473-ada2-d267523ed5aa`. Selected public messages read from the native Codex app. The canonical repository exporter declined the structured question content. The answer to the question is shown as its public choice label. This partial record ends during work and excludes the eventual final reply. Individual message timestamps were unavailable from this reader.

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
