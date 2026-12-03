# SP4-M2C-E67 · The first changed root interval in \(A_5\)

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet at checkout `67d962dafe80`, dispatched at `gpt-6.2-sol` with `ultra` reasoning effort. Independent serving telemetry is unavailable. The input is the single frozen smooth oriented material knot in \(\partial(F\times D^2)\), with the marked B44 movie digest `dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82`. The movie and its indexed presentation were shared inputs. This replay derives its station comparisons directly from the ordered movie and uses its own alternating group enumeration. [Freeze](REQUEST_M2C_E66_E68_MARKED_TESTS_20261203.md) · [Marked exterior check](RETURN_M2C_E64_PERIPHERAL_20261203.md) · [Replay](../../numerics/m2c_e67_first_interval.py)

**Result.** The single changed interval between stations 1 and 2 gives no assignment with all 31 strand closures, even before the two filling relations are imposed. Both filling words vanish on 1,320 assignments across all four positive-meridian classes when closure is disregarded. The equal-root control recovers all four E62 closure counts. Every closed assignment in that control fills the \(x\)-hole and fails the \(y\)-hole.

## First changed interval

Index the positive \(R\) arcs by \(0,\ldots,29\) in increasing time and write their colors as \(r_i\). Test \(r_1=k\) and \(r_i=h\) at every other index, with \(h\ne 1\) and \(k\ne h\) conjugate to \(h\) in \(A_5\). These are the positive meridians of the same oriented knot and so conjugacy is necessary in this target. At the initial cup \(L\) carries \(h^{-1}\). At station \(j\), just before the crossing events, \((L,R,A,B)=(h^{-1},r_j,r_{j-1},r_j^{-1})\). In particular the new `cup R/B` generator takes the inverse of the new positive \(R\) label. The replay checks that both ends of the stationary root tracks keep the displayed labels over each station. The final cap pairs \(h^{-1}\) and \(h\).

For each chosen boundary carry all 31 independent page meridians symbolically as free words. Conjugate the high label at each crossing by the signed current low label and accumulate the factors on the left in chronological order. For every page track the exiting label is its entry label conjugated by a word in the entering hole meridians and \(h,k\), and both exiting rail words only have letters from those same four generators. This was checked by literal free reduction. For stations 1 and 2, the lengths of the words for the \(x,y\) and target conjugators, followed by the disappearing and continuing rail words, are \((94,286,657,799,797)\) and \((5422,294,10907,11495,11497)\). Thus evaluating the boundary crossing loop with identity placeholders for section labels computes the correct conjugators and rail outputs for every assignment. In particular both boundaries can act on spectator section labels and the hole tracks, so those actions are carried forward.

If the target section enters its current station with color \(m\) and leaves the crossings with \(C m C^{-1}\), its cap with disappearing rail of color \(d\) gives the unique solution \(m=C^{-1}d^{-1}C\). Undo the cumulative earlier conjugator of that track to assign its color at the initial cut. The continuing rail becomes the track's current color, which remains subject to later conjugations and the closure equation. The equal-root stations were derived by the same free-word replay. Their two hole increments and every nontarget transport are trivial, and the surviving rail equals the solved section entry color. This gives a unique full seed for each \((h,k,x,y)\). Propagate it through the late seven slots. The closure conditions are the 29 material-track equalities and the two hole equalities. The filling words are the two full accumulated inverse longitudes, including the two boundaries and the late slots.

Counts below hold for one fixed representative \(h\) of each indicated conjugacy class. Each permutation is given by its images of \(0,1,2,3,4\) in order. The hole closing columns count each equation separately. The \(K\) column requires all 29 material-track equalities.

| \(h\) | Class size | Tested | \(x\) closed | \(y\) closed | \(K\) closed | All closed |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `01342` | 20 | 68,400 | 6,810 | 6,120 | 6 | 0 |
| `02143` | 15 | 50,400 | 5,196 | 4,472 | 0 | 0 |
| `12340` | 12 | 39,600 | 3,615 | 3,565 | 0 | 0 |
| `12403` | 12 | 39,600 | 3,615 | 3,565 | 0 | 0 |

## Both filling words before closure

For fixed \(h\), enumerate all \((k,x,y)\) up to simultaneous conjugation by the centralizer \(C_{A_5}(h)\). An orbit of size \(w\) contributes \(w\) to the fixed-\(h\) counts. Its orbit size when \(h\) ranges through the whole class is \(w\) times the class size. Each row's input weight sum is \((|[h]|-1)60^2\). A weight of one means that the full centralizer fixes the representative.

| \(h\) | Tested representatives by fixed-\(h\) weight | \(x\) filled | \(y\) filled | Both filled | Both-filled representatives by fixed-\(h\) weight |
| --- | --- | ---: | ---: | ---: | --- |
| `01342` | 9 of weight 1, 22,797 of weight 3 | 1,884 | 1,176 | 18 | 6 of weight 3 |
| `02143` | 32 of weight 1, 12,592 of weight 4 | 1,380 | 720 | 32 | 8 of weight 4 |
| `12340` | 25 of weight 1, 7,915 of weight 5 | 830 | 880 | 20 | 4 of weight 5 |
| `12403` | 25 of weight 1, 7,915 of weight 5 | 830 | 880 | 20 | 4 of weight 5 |

All 22 representatives in the last column have whole-class weight 60, giving the 1,320 assignments. A vanishing hole longitude already implies the corresponding hole closes because its whole transport is conjugation by that longitude's inverse. Thus these 1,320 pass both hole closures and fail a material-track equality. Across the four classes there are 51,310 tested orbits and 3,074,400 assignments before imposing closure or filling.

## Equal-root control and literal relators

Set \(k=h\), keeping the same positive nonidentity representatives. The equal-root comparison leaves 3,600 input choices per fixed \(h\). The first class has 9 orbits of weight 1 and 1,197 of weight 3. The second has 16 of weight 1 and 896 of weight 4. Each order-five class has 25 of weight 1 and 715 of weight 5.

| \(h\) | All closed | Closed and \(x\) filled | Closed and \(y\) filled | Closed and both filled | Weights of the closed representatives |
| --- | ---: | ---: | ---: | ---: | --- |
| `01342` | 9 | 9 | 0 | 0 | 9 of weight 1 |
| `02143` | 20 | 20 | 0 | 0 | 16 of weight 1, 1 of weight 4 |
| `12340` | 25 | 25 | 0 | 0 | 25 of weight 1 |
| `12403` | 25 | 25 | 0 | 0 | 25 of weight 1 |

For each observed pattern of the closure and filling tests in each row, the replay also assigned the indexed generators and evaluated every literal exported relator on a representative with that pattern. It rechecked the cap relations, each individual seam equality and the two exact filling products. The equal-root closure and filling counts agree with the earlier independent E62 test. [E62 control](RETURN_M2C_E62_SADDLE_BRAID_20261203.md) · [Literal presentation](../../numerics/m2c_b44_exterior.py)

This census covers the first interval and the equal-root control for \(A_5\) on the frozen presentation. It supplies no obstruction to a meridian disk for the frozen knot. Assignments on other intervals and representations outside this family require separate checks.
