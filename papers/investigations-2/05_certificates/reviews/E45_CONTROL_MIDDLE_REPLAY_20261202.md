# CERT E45 · Independent two-ended middle comparison

3 December 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen E packet designates a gpt-6.2-astra/ultra lead and a gpt-6.2-sol/ultra executor. Codex/GPT-6 identifies the session. Actual serving variant, effort and tier are unavailable. Computation uses free words in rank two on checkout cf64966eb4d2a835fc98a1dacf6ff0387a61a717 plus the pinned working inputs. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E45_CONTROL_MIDDLE_REPLAY_20261202.md) · [Script](../numerics/e45_control_middle_replay.py) · [Locked receipt](../numerics/e45_control_middle_replay_receipt.json)

All 354 prescribed tags are excluded. For the literal P1 source, the run excludes 128 tags in each of the orders 0110 and 0101. For the exact E31 endpoint, the run excludes all 98 residual alternating tags, including the former E40 partial. E40 and E45 together exclude every alternating four-product tag from E31 to P4. That E31 result concerns the alternating orders. The original P1 involution and the B06 block exclusion cover the other native four-product orders. [Native block exclusion](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/notes/B06_TERMINAL_QUOTIENT_PROOF_20261202.md) · [E40 receipt](../numerics/e40_marked_letter_receipt.json)

## Signed equations at the common middle

Let $A,B$ be the common-basis lifts of the source words in first-update order, and $C,D$ the signed, ordered literal target in the same order. Write $a,b,c,d$ for the four multiplier signs. A product of oriented conjugacy classes is a set of group elements. Adjacent factors may be interchanged as sets because $uv=v(v^{-1}uv)$, while inversion of a product reverses factor order and replaces each sign by its negative. To reverse a based update append the same whiskered factor with the opposite sign. Applying these rules to the first two forward steps and the last two backward steps gives the following necessary memberships for the two middle relators. The entries are lists of oriented classes, with brackets omitted. Their order may be restored by adjacent interchanges.

| Shape and slot | From aligned source | From signed target |
| --- | --- | --- |
| 0110, 0 | $A,B^a$ | $C,D^{-d}$ |
| 0110, 1 | $B,A^b,B^{ab}$ | $D,C^{-c},D^{dc}$ |
| 0101, 0 | $A,B^a$ | $C,D^{-c},C^{dc}$ |
| 0101, 1 | $B,A^b,B^{ab}$ | $D,C^{-d}$ |

For 0110, undo step four on slot 0 to get $C,D^{-d}$, then append the inverse signed copy of that expression to slot 1. For 0101, undo step four on slot 1 to get $D,C^{-d}$, then append the inverse signed copy to slot 0. The code performs those exact list operations, keeping the original slot labels when the first update is in slot 1. Comparing two lists amounts to appending the inverse of the second, in reversed order, and testing a genus-zero surface with those oriented boundaries. The two equations have four and six boundaries for 0110 and five each for 0101. A failed row excludes its tagged chain with any relative whiskers. Individual solutions provide matching classes in one middle slot. A chain needs both slot classes with compatible choices along all four updates.

Each matrix lift is computed from the signed exponent addition schedule and terminal exponent rows. Both compositions of the lift and its proposed inverse are checked on the free generators. The literal source is recovered by the inverse, and the aligned source exponent schedule equals the signed terminal exponent matrix. The rank-two kernel statement permits a common inner difference between lifts of the same exponent matrix. The generator swap on the literal P1 pair exchanges its two words. Combining this with slot relabelling puts the first native update in slot 0 and permutes the terminal signs with those slots. [Basis-lift ingredients](E39_FIVE_BOUNDARY_REPLAY_20261202.md#reproducible-scope-and-controls) · [Native symmetry packet](../research-progress/handoffs/REQUEST_CERT_E43_NATIVE_SYMMETRY_REPLAY_20261202.md)

## Whole-row changes of coordinates and pullback

The literal target basis supplies the initial candidate. On the first round the inverse source lift is also a candidate. At each round try eight shears by appending or prepending either sign of one generator to the other generator. The script accepts only a strict decrease in the sum of cyclic boundary lengths, taking the best score and preserving the listed order at ties. It composes the selected coordinate map $\phi$ and its inverse in opposite orders. For every prepared row it checks both inverse compositions on $x,y$, the exact oriented canonical tuple of $\phi$ applied to the literal row, and round-trip recovery of the original oriented tuple. All rows reach a shear minimum within the 48-step ceiling. This substitution acts on every boundary and every possible whisker of the row. The surface equation is therefore equivalent before and after shortening.

The marked-arc decision and its self-cut partition proof are reused from E41. To pull a witness back, record the conjugator between each linear word and its oriented canonical representative. For an intercircle cut undo the cancellation by inserting the two rotated factors in place of the merged factor, conjugated by the recorded rotation and cyclic-tightening whiskers. For a self-cut the two side relations can be written $UL=1$ and $VR=1$ after conjugating each product to put its distinguished boundary first with trivial whisker. The merged relation is $sUs^{-1}V R\,sLs^{-1}=1$, with the original self-cut circle restored. Pull all whiskers back by $\phi^{-1}$ and undo the canonical basis-point shifts. Adjacent Hurwitz interchanges put the resulting factors in literal input order. The stored literal products of conjugates freely reduce to the empty word. [E41 marked-arc proof](E41_MARKED_ARC_REPLAY_20261202.md#orientations-and-reduction)

Both positive controls start at the literal oriented P1 and perform the respective four updates with signs $(+,-,+,-)$ and whiskers $(x,Y,X,yx)$ to constructed terminal pairs. Their forward and inverse moves and all four literal surface identities pass. The negative control with words $(xxyXXY,xyXY,yxYX)$ still fails after the shared change $(x,y)\mapsto(yx,y)$, whose inverse is $(Yx,y)$. The direct central-coordinate obstruction for the original tuple is the one checked in E41. The three actual passing rows are native 0101 tags 168 and 219 in slot 1, and tag 182 in slot 0. They have nonidentity preconditioners and literal based products after pullback. The other row rejects in all three cases. [Orientation control](E41_MARKED_ARC_REPLAY_20261202.md#controls-and-literal-witnesses)

## Execution and independent comparison

Within each class, tags are sorted by the total lengths of their two shortened cyclic equations, then by the shorter row length and the tag index. A tag checks the shorter row first, then the number of nonempty boundary components and the slot index to break row ties. Tag 48 starts the computation. Its $0110$ slot 0 row has oriented cyclic tuple $(XXXyxxY,XYYYxyyyy,XYYxyyy,XYxxY)$. The first recorded failed descendant joins rotations $Yx$ and $XXXyxxY$, tightening to $XXyxxYY$. The remaining boundary $XYYYxyyyy$ has length nine, while the merged one has length seven, so that annulus fails. The root also rejects after all its marked-arc branches are exhausted.

| Quantity | E45 |
| --- | ---: |
| P1 exclusions, 0110 / 0101 | 128 / 128 |
| E31 exclusions out of 98 residual tags | 98 |
| Surface rows rejected / passed | 354 / 3 |
| Partial tags / unstarted tags / pending states | 0 / 0 / 0 |
| Nontrivial states including controls | 27,829 |
| Endpoint / subset attempts including controls | 393,721 / 358,724 |
| Candidate coordinate substitutions including controls | 17,970 |
| Chosen shortening steps over all prepared rows and controls | 1,446 |
| Largest expanded alignment / Nielsen candidate / merge | 583 / 10,417 / 115 |
| Optional quotient placements | 0 |
| Wall time in Python 3.10.0 | 4.110 s |

E45 was locked before reading E44's outcomes. On the 264 common started tags, all raw schedules, matrix fits, lifts and literal aligned pairs agree. For 267 common visited row plans, the oriented canonical input before shortening agrees. Exact composition of one row preconditioner with the other's inverse carries each first shortened tuple to the second, including the 57 cases using different preconditioners. The 266 common decided surface rows agree on 263 rejections and the same three acceptances. The 263 common decided tags are excluded in both runs. E44 reaches the attempt cap in slot 1 of E31 tag 230. E45 closes it and all 90 E44-unstarted E31 tags. A separate literal evaluation rechecked the seven stored passing products from the independent run. [E44 locked receipt](../numerics/e44_native_control_middle_receipt.json)

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e45_control_middle_replay.py
~~~

| Pinned item | SHA-256 |
| --- | --- |
| Frozen request | 44536455f03a75d02ac74a3237a94a7925d2dd95f3c45b0f2128e40beb7650d2 |
| E45 executable | ccae0ae69b5911a22d4b35fe0e173d79774d117ff23e6c0af890985c1dc4fdbe |
| E45 locked receipt | 3ef9fee712a9e6437fd42f6c05ed7b35a468061b8493568966b39b6df4f11931 |
| E44 receipt read after lock | b11bb7324d015f78310fdde0dd32690e09bb3a71190d01486369b0917f4c7b39 |
| E40 residual-tag receipt | 42f1ee18e1234d30ade0c449eed6db2ee9e552fe271ef5cecedca2b962f15e1b |
