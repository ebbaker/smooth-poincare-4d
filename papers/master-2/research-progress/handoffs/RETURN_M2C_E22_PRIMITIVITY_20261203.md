# SP4-M2C E22 · Whitehead minimization of the two full-dot slide words

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E22 routing was GPT-6.2 Sol/ultra. Independently verified serving variant and realized effort are unavailable. The setting is the smooth oriented regular three-sphere of the signed positive #75 row-1 chart. The frozen inputs are the two specified oriented band itineraries with all three dotted circles retained. The signed exterior identification retains its inherited ordinary-precision qualification. [R22 and E22 freeze](../02_PROGRESS.md#r22--one-band-tested-with-all-three-dotted-circles-retained--before-testing)

**Both words are nonprimitive.** Their minimum cyclic lengths under automorphisms of the full dotted unlink group are 35 and 28. Both separate two-dot projections cyclically reduce to the positive \(U_1\)-meridian. For either specified itinerary, every smooth transverse spanning disk of \(U_1\) disjoint from \(U_0\) and \(R\) must meet the slid knot at least three times. This exclusion concerns the two oriented based words on the original attachments.

## Marked inputs and criterion

E21 supplies the marked \(r=x_{38}\) in the free basis \((u,a,q)=(x_{19},x_{29},x_4)\). In this basis
\[
 r=q a q a^{-1}q^{-1}.
\]
The third integer in E22 encodes \(q\). It encodes the marked \(r\) only in the nominal itinerary field, which is expanded before word reduction. For \(b_1=u^{-1}a^2r^{-1}\) and \(b_2=u^{-1}r^{-1}a^2\) the computation substitutes this marked \(r\) and checks the based word \(M b_i L b_i^{-1}\) against E21. It verifies exponent vector \((1,0,0)\) and cyclic projections \(u\) upon filling either \(U_0\) or \(R\). Each target is a single oriented cyclic conjugacy class. Reduction deletes inverse pairs within the word and across its wraparound; normalization rotates the remaining word without inverting it. [E21 exact full words and marked basis](../../numerics/m2c_rim/three_dots.json)

For a free cyclic word, Whitehead's length-reduction theorem gives a strictly decreasing Whitehead move whenever the cyclic length exceeds the orbit minimum. A primitive cyclic word has orbit minimum one, and a cyclic word that reaches length one is primitive. The proof used for completeness is the cyclic-word theorem of Higgins and Lyndon, p. 254, which gives a strictly decreasing sequence up to the minimum. The single primitive-word implication is also Theorem A of Ascari. [Whitehead, Ann. Math. 37 (1936), 782–800](https://www.jstor.org/stable/1968618) · [Higgins–Lyndon, theorem and algebraic proof](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/135230/jlms0254.pdf?sequence=1#page=1) · [Ascari, Theorem A](https://ems.press/content/serial-article-files/42594?nt=1#page=1)

There are 48 signed basis permutations and 96 pairs \((S,\alpha)\) with \(\alpha\) any signed letter, \(\alpha\in S\) and \(\alpha^{-1}\notin S\). The latter fix the multiplier and send every other basis letter \(z\) to
\[
 \alpha^{-{\bf1}_{z^{-1}\in S}}\;z\;\alpha^{{\bf1}_{z\in S}}.
\]
This enumerates the four independent possibilities on each of the other two basis generators. The script checks each inverse on the basis and evaluates every move by direct substitution followed by cyclic reduction. It checks those lengths independently by the Whitehead graph formula, with an edge \((w_i,w_{i+1}^{-1})\) at each cyclic adjacency and change equal to the number of cut edges minus the degree of \(\alpha\). Signed permutations have constant length. [Higgins–Lyndon, length-change formula (iv)](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/135230/jlms0254.pdf?sequence=1#page=2) · [Replay code](../../numerics/m2c_rim/whitehead.py)

## Reduction and terminal certificates

Each row lists a single automorphism. Basis generators omitted from the map are fixed. Apply entries in the order shown, cyclically reducing after each step.

| Trial | Cyclic lengths | Maps that give the successive lengths |
| --- | --- | --- |
| \(b_1\) | \(69\to53\to43\to36\to35\) | \(a\mapsto q^{-1}a q\), \(q\mapsto q a\), \(u\mapsto q^{-1}u\), \(q\mapsto a^{-1}q\) |
| \(b_2\) | \(65\to49\to39\to30\to29\to28\) | \(a\mapsto q^{-1}a q\), \(q\mapsto q a\), \(u\mapsto q^{-1}u\), \(q\mapsto q u\), \(q\mapsto a^{-1}q\) |

With uppercase denoting inverse letters, the terminal cyclic representatives are

- \(b_1\), length 35. QAAqaQaaUqUAuuuQaUAqAQaaqaQAUauQuqA.
- \(b_2\), length 28. QAAquaaaUqAuuQaUAAUQaaqaQuAU.

For each terminal word, exactly 12 of the 96 type-II moves preserve its length and the other 84 increase it. The highest lengths among the 96 are 53 and 40 respectively. All 48 signed permutations preserve length in each run. The JSON records all 96 output lengths for every stage, ordered by multiplier and subset mask, and records the full images of the chosen maps. Since no shortening move exists at either terminal and neither has length one, the two nonprimitivity conclusions follow by the theorem. [Exact run receipt](../../numerics/m2c_rim/whitehead.json)

The generator \(u\) stops at length one. The disguised primitive comes from applying \(u\mapsto ua\), then \(a\mapsto aq\), then \(q\mapsto qu\) to the generator \(u\) and conjugating the result by \(q^{-1}a\). It reduces in lengths \(4,3,2,1\). The coprime-exponent nonprimitive control \(u^2a^3\) stops at length five. As an independent calibration of that control, \(\langle u,a\mid u^2a^3\rangle\) is nonabelian by its \(C_2*C_3\) quotient, but has the nontrivial central element \(u^2=a^{-3}\). The map to \(\mathbb Z\) with \(u\mapsto3\), \(a\mapsto-2\) detects it. The group thus embeds as a nonfree subgroup of \(F_3/\langle\!\langle u^2a^3\rangle\!\rangle\), by the free product presentation. If the control word were primitive that quotient would be a free group of rank two, contrary to Nielsen–Schreier. [Control substitutions and terminal lengths](../../numerics/m2c_rim/whitehead.json)

## From the group test to the scoped exclusion

A smooth \(U_1\) spanning disk missing \(U_0,R\) gives a properly embedded disk in the full dotted exterior after truncation. Cutting along it yields a connected exterior, as the short \(U_1\)-meridian meets the disk once and gives a path between the two sides after cutting. Gluing back adds a free positive meridian letter \(u_D\), with a rank-two complementary factor, as is seen by killing \(u_D\). A knot meeting the disk once with linking \(+1\) reads \(g u_D\) up to conjugation with \(g\) in that complementary factor. This is primitive by the automorphism \(u_D\mapsto g u_D\) fixing the complementary factor. The argument allows any such disk and any intersections with the stationary framed curves. [Single-disk comparison with a cut exterior](RETURN_M2C_E19_CYCLIC_COVER_20261203.md#reverse-conjugacy-and-the-choice-of-disk)

The computed nonprimitivity excludes one hit for any geometric realization of either marked itinerary giving the recorded conjugacy class. Linking \(+1\) makes the transverse hit count odd, so a disk clearing both dots has at least three hits. This gives no geometric upper bound, four-dimensional handle move, or exclusion of a different band word.

## Receipts

Working HEAD 40e0744a5bc6. SHA-256 prefixes are E21 input 35c2c0e3a0d2, E22 code e7b7aa926e95, and the E22 result b08b59deab1d. A second run of the script produced the identical result byte for byte.
