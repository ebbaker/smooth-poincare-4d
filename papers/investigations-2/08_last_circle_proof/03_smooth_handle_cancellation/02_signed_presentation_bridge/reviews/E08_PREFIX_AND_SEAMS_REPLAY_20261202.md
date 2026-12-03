# SP4-SPB-E08 · Independent replay of the changed endpoint and failed splice

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The packet specifies gpt-6.2-sol/ultra. The session identifies Codex/GPT-6. Reviewer variant, execution effort and service tier are unavailable. Activation checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717`, setup baseline `094e9818e098f44378a5c95bf6376a1caa0e4bf8`. The scope is ordinary rank two and ordered relators in $F(x,y)$. The calculation uses the literal certificate words, cyclic free reduction and tree paths. [Frozen request](../research-progress/handoffs/REQUEST_E08_PREFIX_AND_SEAMS_REPLAY_20261202.md) · [Two-product addendum](../research-progress/handoffs/REQUEST_E08_ADDENDUM_TWO_PRODUCTS_20261202.md)

The E31 endpoint does not match the E23 suffix input. One mixed product at E31 cannot produce either individual AK relator or either relator of $P_3$ or $P_4$ up to signed free-basis equivalence. Both $P_1$ and E31 require at least three mixed products to reach either joint $n=3$ control.

## The suffix breaks at its input and at its first product

Write $X=x^{-1}$, $Y=y^{-1}$. CERT E31 ends after step 66 at the ordered pair
`(XXXXXyxxxYxYXYXYxyy,XXXYxxy)`. Write its slots as $u,v$.
The 47-step CERT E23 suffix begins on the literal pair $P_4$ given by `(XyyyxYYYY,XYxxY)`.
In its first operation, inversion of slot 1 sends $P_4$ to
`(yyyyXYYYx,XYxxY)` and sends the E31 endpoint to
`(YYXyxyxyXyXXXYxxxxx,XXXYxxy)`. The mismatch is already present before this inversion. The three subsequent conjugations by $Y$ in slot 1 are then applied to the two different pairs. The first mixed operation, suffix step 5, appends live slot 1 to slot 2. Its two actual ordered results are

| Input to the suffix | Ordered pair after suffix step 5 |
| --- | --- |
| $P_4$ | `(yXYYYxyyy,XYxYYYxyyy)` |
| E31 endpoint | `(YYYYYXyxyxyXyXXXYxxxxxyyy,XXXYxxYYYYXyxyxyXyXXXYxxxxxyyy)` |

For $P_4$, `XYxxY · yXYYYxyyy` cancels `Yy` then `xX`. For E31, `XXXYxxy · YYYYYXyxyxyXyXXXYxxxxxyyy` cancels the single pair `yY`. Step numbers here are one-based. The suffix has no certified splice to this endpoint. [CERT E31 ordered terminal pair](../../../../05_certificates/numerics/e31_ordered_classical_ledger.json) · [CERT E23 ordered suffix](../../../../05_certificates/numerics/e23_k3_control_receipt.json)

The literal order of $P_3$ is `(XyyyxYYYY,Xyxxy)`, and that of $P_4$ is `(XyyyxYYYY,XYxxY)`. The common $y\mapsto Y$ sends their common first slot to `XYYYxyyyy`. Inversion gives `YYYYXyyyx` and a four-place left rotation restores the first slot. The same basis map exchanges the second slots literally. For the native $P_6$ given by `(XyyxYYY,XyxxYXX)`, the common $y\mapsto Y$ gives `(XYYxyyy,XYxxyXX)`. Invert slot 1 and rotate it three places left, then rotate slot 2 one place left, to obtain the pair $P_1$ given by `(XyyxYYY,YxxyXXX)`. The reported raw final-`y` pair `(XyyxYYY,XXXYxxy)` reaches $P_1$ by rotating slot 2 three places left. The common swap $x\leftrightarrow y$ exchanges the two entries of $P_1$ literally, so restoring its raw order after that swap requires a slot exchange. [Ordered inputs](../research-overview/OVERVIEW.md)

## Adapted stable-letter lengths

The exponent vectors of $u,v$ are $(-2,-1),(-1,0)$. For products of conjugates of $u^\epsilon,v^\delta$, cyclic conjugation handles the reverse order, and inversion of the whole product exchanges simultaneous signs up to conjugation. Take $a=x^k y, t=x$, with $k=3$ for $uv$ and $k=1$ for $uv^{-1}$, so the product abelianizes to $-[a]$. Use $A=a^{-1}$, $T=t^{-1}$. Direct substitution of $y=T^k a$ and $Y=A t^k$ gives

$$
u=T^{5+k}a t^3 A t^{k+1}A t^{k-1}A t^{k-1}A t a T^k a,
\qquad v=T^3 A t^2 a.
$$

The stable-letter count in the reduced cyclic word is the translation length in the tree obtained by collapsing the $a$-lines. At $k=3$ the counts of $u,v$ are $23,5$. At $k=1$, the three consecutive copies of $A$ after $t^2$ combine to $A^3$, so the counts are $13,5$.

The length comparison is invariant under all compatible changes of basis. In source and comparison bases $(a_0,t_0)$, $(a,t)$, an automorphism carrying a word abelianizing to $\pm[a_0]$ to one abelianizing to $\pm[a]$ has a triangular abelianization matrix with columns $(\lambda,0),(m,\nu)$, with $\lambda,\nu\in\{1,-1\}$. The lift $a_0\mapsto a^\lambda, t_0\mapsto a^m t^\nu$ is invertible, and the rank-two Nielsen kernel theorem used in E06 identifies the given lift up to inner automorphism. The lift replaces each $t_0^{\pm1}$ by a word with one stable letter, hence cyclic stable length can only decrease. Its inverse gives the reverse inequality in the relevant bases. Conjugation and relator inversion preserve length. Common basis lifts before multiplication may be undone on the entire product, with arbitrary rebasings still covered. [E06, Nielsen statement and aligned lift](E06_ONE_PRODUCT_REPLAY_20261202.md#abelianization-and-the-target-length)

## The equality case of five overlapping edges

The sign of a stable letter labels the traversal of the corresponding edge. Between adjacent edges, the $a$-exponent records the relative position of their lifts at the intervening vertex. Both data must agree for two oriented edge paths to coincide. Edge stabilizers are trivial. For opposite directions on the axes of two factors, compare the directed letters of the first factor and the inverse of the second. If their common segment has length $d<5$, the product length is the sum of the factor lengths less $2d$. In detail, start at the endpoint of the common segment where the first factor points in. The geodesics from that endpoint to its forward and inverse product translates both have the sum length, since at the product junction the outgoing directions are distinct. These segments share exactly the $d$ initial edges. Removing this common part at both ends gives the stated translation length. Disjoint axes add twice their distance, and concordant axes give the sum. [E06 tree path conventions](E06_ONE_PRODUCT_REPLAY_20261202.md#axes-and-turns-of-the-two-factors)

At $k=3$, the periodic signs of $u$ have a positive run of length 12 and a negative run of length 11. The signs of $v^{-1}$ are `--+++` up to cyclic rotation. Only `--+++` and `+++--` can occur as full five-edge matches, since the other rotations have two sign changes. The `+++--` attempt fails because the last three positive edges in $u$ include the nonzero internal turn in $t^2 A t$, whereas the three positive edges in $v^{-1}$ are consecutive in $t^3$. The `--+++` match is exactly the segment spelled $P=T^2 a t^3$, taken across $u$'s negative-to-positive boundary. The next and preceding stable edges have different signs on the two axes, so the overlap has exactly five edges.

To compute the resulting product, choose the cyclic representatives

$$
u=P R,qquad R=A t^4 A t^2 A t^2 A t a T^3 a T^6,
\qquad v^{-1}=P A.
$$

Once the compared edge positions have been fixed, the trivial edge stabilizer fixes the relative rebasing. Thus all such equalities reduce to this configuration up to common conjugation. The product becomes $P R a P^{-1}$. Cyclic free reduction in $R a$ cancels the outer $A,a$, then $t^4,T^4$, giving $A t^2 A t^2 A t a T^3 a T^2$. Its length is $10$. Every strict opposite overlap gives at least $23+5-2\cdot4=20$. The disjoint and concordant cases give at least $28$.

At $k=1$ compare $u$ with $v$, since the multiplier is $v^{-1}$. The runs of $u$ have lengths six positive and seven negative. Both its sign changes have turn exponent $+1$. The negative-to-positive turn in $v$ has exponent $-1$, so it cannot be shared. The positive-to-negative turn in $v$ has exponent $+1$. It can share two edges with $u$, but the neighboring internal turns of $u$ are $-3$ on the positive side, through $t A^3 t$, and $+1$ on the negative side, through $T a T$. Both corresponding turns in $v$ are zero. Thus a common segment with a sign change has at most two edges. The only three-edge matches use $T^3$ of $v$ inside the uninterrupted $T^6$ of $u$. This is a strict overlap, and the sharp product minimum is $13+5-2\cdot3=12$. The cyclic forms and the sharp overlap cases agree with E07, read after the independent reconstruction. [E07 calculation](../notes/E07_PREFIX_SEAM_20261202.md)

## All individual target orbits

In the following table, use $A_0=a_0^{-1}, T_0=t_0^{-1}$. Each basis is free and aligns the indicated word's primitive exponent direction with $a_0$.

| Target slot | $(a_0,t_0)$ | Cyclic representative | Stable length |
| --- | --- | --- | --- |
| AK braid $xyxYXY$ | $(xY,y)$ | $a_0t_0^2 a_0T_0A_0T_0$ | 4 |
| Shared $P_3,P_4$ first slot $X y^3xY^4$ | $(y,x)$ | $T_0a_0^3t_0A_0^4$ | 2 |
| Second slot $X y^e x^2 y^e$, $e=1$ for $P_3$, $e=-1$ for $P_4$ | $(xy^{2e},y)$ | $A_0t_0^e a_0t_0^{-2e}a_0t_0^e$ | 4 |
| AK power $x^3Y^4$ | $((xY)^3Y,xY)$ | $t_0 A_0 t_0^4 A_0 t_0 a_0 T_0^3 a_0 T_0^3 a_0$ | 12 |

For the third row substitute $x=a_0t_0^{-2e}$ and combine the outer stable powers cyclically. For the fourth row $x=t_0 A_0t_0^3, Y=T_0^3a_0$ explicitly give the inverse substitution. All displayed representatives are cyclically reduced in stable letters. The lengths $2,4$ are excluded for both relative signs, even when the target relator may use an arbitrary free-basis lift. In particular, a simultaneous lift of both slots cannot circumvent an individual-slot exclusion. Length $12$ is excluded for equal signs because the only possible lengths are $10$ or at least $20$.

## Opposite-sign power comparison at length twelve

For a length-twelve product the overlap must be $T^3$ inside the $T^6$ run. Number the preceding letters of that run by $i\in\{0,1,2,3\}$. Rotate $u$ to $P R_i$ and align $v=P A t^2 a$, where

$$
P=T^3,\qquad R_i=T^{3-i} a t^3 A t^2 A^3 t a T a T^i .
$$

The product of $u$ and the aligned $v^{-1}$ is conjugate to $R_i A T^2 a$. For $i=0$ the $aA$ at the junction cancels and joins the two negative powers there. For $i=3$ cyclically collecting the initial and terminal $a$ gives $a^2$ at the negative-to-positive turn. For $i=1,2$ both junctions are already reduced. In all four configurations the entire six-letter positive run remains $t^3 A t^2 A^3 t$, with internal turns $(0,0,-1,0,-3)$ taking three distinct values.

For the AK power word the two six-letter runs have internal turns $(-1,0,0,0,-1)$ and $(0,0,1,0,0)$. Under the triangular lift, internal positive turns transform by $q\mapsto\lambda q+m$, and internal negative turns by $q\mapsto\lambda q-m$. At a change of direction the inserted powers cancel one another, so the original nonzero turn becomes $\lambda q$ and remains nonzero. Thus the two six-letter runs persist, possibly exchanged in sign, and each retains two distinct internal turn values. Cyclic rebasing preserves the cyclic data, while inversion reverses the order and negates the turns. The three distinct turns in the surviving positive run therefore exclude the entire signed free-basis orbit of the power slot also for opposite signs. [Power-turn addendum](../research-progress/handoffs/REQUEST_E08_ADDENDUM_POWER_TURNS_20261202.md) · [Lead's proposed invariant](../notes/B02_AK_POWER_AT_E31_20261202.md)

## Corollary for two mixed products to either ordered control

The first slot of $P_1$ is $W_2=X y^2xY^3$, and its second slot is obtained by the common generator swap. Slot $v$ of E31 is a cyclic rotation of the swapped $W_2$. In the adapted basis $(a,t)=(y,x)$, the word $W_m=X y^m xY^{m+1}$ has stable length $2$. In the abelianization of the kernel of the $t$-exponent map, use $[t^i a t^{-i}]=z^i$ as the Laurent module basis convention. The word has polynomial $m z^{-1}-(m+1)$. A compatible automorphism, inner conjugation, or relator sign changes this polynomial only by a signed unit and $z\mapsto z^{-1}$. Indeed, the triangular lift sends $a$ to $a^{\pm1}$ and $t$ to a word of $t$-exponent $\pm 1$, so the module basis maps to $\pm z^{\pm i}$, and conjugation by an element of exponent $j$ shifts by $z^j$. The absolute coefficient pairs $\{2,3\}$ and $\{3,4\}$ distinguish $W_2$ from $W_3$. Stable length $2$ distinguishes $W_2$ from either control's second slot. For E31's $u$, use $a=x^2y, t=x$ in the general form above. Its own adapted cyclic stable length is $7+3+3+1+1+1+2=18$, distinguishing it from all control slots.

Consequently neither input has an initial slot in the signed automorphic orbit of a control relator. E06 excludes all control relators as a first product at $P_1$, and the calculation above excludes them at E31. Any common basis changes before a product can be pulled through that product, since an automorphism preserves multiplication and sends independently conjugated factors to independently conjugated factors. Between products, rebasing, inversion, a common basis change and optional slot exchange preserve the multiset of individual signed automorphic orbits. Immediately before a second product neither slot belongs to a target orbit. That product preserves one live relator, and its orbit would have to match one slot of the final pair. Thus neither start can reach either joint $n=3$ control with at most two mixed relator multiplications, with arbitrary intervening rebasings and common free-basis lifts. The result leaves unrestricted joins and smooth realization open. [E06 first-product result at $P_1$](E06_ONE_PRODUCT_REPLAY_20261202.md#addendum-the-two-literal-n3-endpoints)

## Input hashes

```
6423dbf82e12ddd19e338211f95332da531eb030130d07e6f89ae0b2452dd63f  CERT e31_ordered_classical_ledger.json
a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41  CERT e23_k3_control_receipt.json
c5f26d8c408ed8c61cea4af66770e5d5699c0a09948e1ceae5d69ede4df5a794  SPB E06_ONE_PRODUCT_REPLAY_20261202.md
7c96718bcc1e05b02ff04340c699ab59d410e51bc7868d17e86134069d77fd84  SPB E07_PREFIX_SEAM_20261202.md
d772df57d3d2746b5d17879fb36ee3e4c456ef4adea64d7a789fe703e4883303  SPB REQUEST_E08_PREFIX_AND_SEAMS_REPLAY_20261202.md
9b6d18848437ea1d7d71711a11f5e0a6591a6edec45cd3520944be5c7097bf70  SPB REQUEST_E08_ADDENDUM_TWO_PRODUCTS_20261202.md
aed48c87f566d63c23465a37301f2d739361004cd1e57380472bafd160556989  SPB REQUEST_E08_ADDENDUM_POWER_TURNS_20261202.md
0ddf91afaf318ff95af01ff1598b93f036fa2123c4228aaf3db8864b4a37d167  SPB B02_AK_POWER_AT_E31_20261202.md
```
