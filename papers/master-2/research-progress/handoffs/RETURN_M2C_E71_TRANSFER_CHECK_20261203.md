# M2C-E71 · Independent audit of the unrestricted root transfer

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E71 dispatched on gpt-6.2-sol/ultra. Independent serving and realized-effort telemetry is unavailable. Checkout 67d962dafe80. The input is the smooth oriented frozen outgoing knot and its two product fillings. Request SHA-256 begins 01102c1124703d90, material SHA-256 begins 124f44695686b8b9, and the marked export SHA-256 begins dddc5892c991181a. [E71 request](REQUEST_M2C_E71_TRANSFER_CHECK_20261203.md) · [E70 fixed equations and seeds](REQUEST_M2C_E70_UNRESTRICTED_ROOTS_20261203.md) · [E63 exact movie](RETURN_M2C_E63_RAIL_MOVIE_20261203.md)

The unrestricted transfer agrees with the full marked presentation. The station comparison uses five independent group letters. The late block comparison gives identical conjugator words on all 31 strands. The two guessed factors are uniquely determined by the late endpoint equality for any literal solution.

## Early station factors and the seam

At station \(i\), put \(h^{-1},q,p,q^{-1}\) on \(L,R,A,B\), where \(h\) is the original positive root, \(p\) is the preceding positive root interval, and \(q\) is the next one. Treat \(h,p,q\) and the two current hole labels \(x,y\) as independent free inputs. In a separate replay of the frozen crossings, no donor is read as a low track and neither \(L\) nor \(R\) changes label. Index each possible low label by its track and the number of prior changes on that track. Record the sign and indexed low label at each donor underpass. Every earlier donor has the same resulting chronological list, and every later donor has the same list on its own side of the target. This is equality of the lists before assigning values or reducing words. Reading them as left multipliers in reverse chronological order gives respectively \(c_i^-\) and \(c_i^+\) in any target. The normalized list of the 29 station calculations has SHA-256 27962bafc85cddce426b9aa9f913f8487031bb4368cb198af455af021f4fbcf8. [Independent replay](../../numerics/m2c_e71_transfer_check.py)

Let \(u_i\) be the accumulated left multiplier of the target during its own station, and let \(z_i\) be its incoming rail partner's final label. The cap sets \(u_i a_i u_i^{-1}=z_i^{-1}\), so the required entering donor color is \(a_i=u_i^{-1}z_i^{-1}u_i\). The retained rail label \(b_i\) becomes the outgoing donor label. This uses \(B\) as cap partner for a positive station and \(A\) for a negative one. The last \((L,R)\) cap requires \(q_{29}=h\). The positive root colors of any literal representation are conjugate in its image because the oriented intervals lie on the same component. Restricting an \(A_5\) search to that conjugacy class therefore preserves all literal solutions. [E63 foot signs](RETURN_M2C_E63_RAIL_MOVIE_20261203.md#the-two-feet) · [E64 marked peripheral presentation](RETURN_M2C_E64_PERIPHERAL_20261203.md)

Set \(P_0=M_0=1,\ P_i=c_i^+P_{i-1}\), and \(M_i=c_i^-M_{i-1}\). Section \(i\) is a later donor for stations \(1,\ldots,i-1\), so its seam entry color is \(P_{i-1}^{-1}a_iP_{i-1}\). It is an earlier donor for stations \(i+1,\ldots,29\), so it enters the late braid with label
\[
  (M_{29}M_i^{-1})\,b_i\,(M_{29}M_i^{-1})^{-1}.
\]
If the late family multiplier is \(T_f\), closure of this section is therefore exactly
\[
  P_{i-1}^{-1}a_iP_{i-1}
  =(D_f M_i^{-1})b_i(D_f M_i^{-1})^{-1},
  \qquad D_f=T_fM_{29}.
\]
The two hole colors evolve throughout the early stations. Their early longitude factors are the left products of the station hole factors in reverse chronological order. For each hole the late multiplier multiplies its early product on the left. Both final hole colors must agree with the initial ones and both total longitude products must be identities.

## Late action and the guessed factors

Within each family, take the product in reverse physical abscissa order at a slot end. Each slot returns the abscissas to their starting order. The family label is thus the reverse-order product of the \(M_i^{-1}b_iM_i\), conjugated once by \(M_{29}\). Restricting the literal late tape to the two holes and one representative from each donor family gives the seven block lengths \(4,4,6,4,4,6,6\). Starting each slot afresh with 31 independent free meridians, I compared the entire accumulated left conjugator of every strand on the literal side with the conjugator of its corresponding block. Every freely reduced word agrees, including both hole longitudes. This check uses the conjugating words themselves, which determines the endpoint equality even when a different conjugator could have the same action on an individual color. [Literal late geometry](RETURN_M2C_E63_RAIL_MOVIE_20261203.md#exact-crossing-order) · [Independent replay](../../numerics/m2c_e71_transfer_check.py)

For fixed initial holes and root sequence, the early movie and the cap equations uniquely determine all initial donor colors and the state at entry to the late braid. The late braid then determines both \(T_f\). Any literal solution supplies one guessed pair by taking \(D_f=T_fM_{29}\) and satisfies the donor transfer equations with that pair. Conversely, for a guessed pair satisfying those equations and the literal endpoint equalities, substitution gives the literal donor closures. With the root cap, hole seams and longitude tests, all movie relations and both fillings hold. Consequently every fixed pair tests exactly the literal solutions with that endpoint pair, and enumerating all pairs neither loses solutions nor counts the same root data twice.

## Finite implementation spot checks

For each of the three specified \(A_5\) seeds I chose three fixed root paths, using strides \(0,1,7\) in the lexicographically ordered conjugacy class and forcing the last root to return to \(h\). For these nine states, the independent station calculations match the six outputs of the E70 compiler at each of 29 stations. Starting with the cap-imposed initial donors, I ran the literal crossings and compared all 31 seam results and both longitude products against direct evaluation of the indexed relators. All nine comparisons agree. These are spot checks of the transfer and implementation. They do not extend E70's bounded search. [E70 compiler](../../numerics/m2c_e70_compile.py) · [E70 search](../../numerics/m2c_e70_search.cpp)

The three saved pilot controls from the receipt with SHA-256 c10904d2e1ce4b676179f95bcbb899b3a537a1b5c2947c094054a2f27c4108df also agree against the literal indexed relators and the independently calculated late block action. In their saved order, the closure-failure counts are \(30,4,27\), the two inverse-longitude labels are \((59,40),(21,30),(11,58)\), and the actual endpoint factor pairs are \((5,29),(50,23),(0,53)\), in the E70 lexicographic palette. An independent 26-station prefix replay gives
\[
(M_{26},P_{26},x_{26},y_{26},\ell_{x,26},\ell_{y,26},
    \mathrm{product}_1,\mathrm{product}_2)=(26,57,0,38,42,44,2,30).
\]
Every donor transfer test already passed on this prefix. The unexamined next candidate is at station 27 with \(D_1=0,D_2=40,q=1\). E70 reached its transition limit on the first seed, leaving that seed incomplete and the later seeds outside the search. [E70 recorded frontier and controls](RETURN_M2C_E70_UNRESTRICTED_ROOTS_20261203.md#counts-and-exact-frontier)
