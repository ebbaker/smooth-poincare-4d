# SP4-SPB-E06 · Independent replay of the first-product obstruction

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The review packet specifies gpt-6.2-sol/ultra. The session identifies Codex/GPT-6. The reviewer variant, execution effort and service tier are unavailable. Activation checkout cf64966eb4d2a835fc98a1dacf6ff0387a61a717, setup baseline 094e9818e098f44378a5c95bf6376a1caa0e4bf8. The [main request](../research-progress/handoffs/REQUEST_E06_BASS_SERRE_REPLAY_20261202.md) and [addendum](../research-progress/handoffs/REQUEST_E06_ADDENDUM_N3_20261202.md) have SHA-256 1716e648c96a59b58486be8c0702c6a49d429b137350f25120affb0e092589a3 and 1efdeeb810312ceed456241fb9a7aa6d66dac0b7b2b674ffe84ca9897915f9f2 respectively. The replay uses algebra and tree paths.

## Result and exact scope

Let $F=F(x,y)$, $r=XyyxYYY$, $s=YxxyXXX$, and $b=xyxYXY$. For arbitrary $u,v\in F$ and $\epsilon,\delta\in\{1,-1\}$, put $g=ur^\epsilon u^{-1}$ and $h=vs^\delta v^{-1}$. Neither $gh$ nor $hg$ is a signed conjugate of an automorphic image of $b$ or of any of the three individual relators in the addendum. The proof gives a lower bound of six stable letters for equal signs and eight for opposite signs, in the respective trees below. The targets with the required abelianization have at most four. This addresses the first mixed relator multiplication at the literal symmetric $P_1$, with arbitrary preceding signed rebasings and common free-basis changes. [Input words](../research-overview/OVERVIEW.md) · [Move convention](../research-plan/PLAN.md)

## Abelianization and the target length

In the ordered basis $([x],[y])$ of $F^{\rm ab}$, $[r]=(0,-1)$, $[s]=(-1,0)$, and $[b]=(1,-1)$. Thus $[gh]=(-\delta,-\epsilon)$. Take $t=y$ and $a=xY$ for opposite signs or $a=xy$ for equal signs. In each case $(a,t)$ is a free basis and $[gh]=\pm[a]$. Write $A=a^{-1}$ and $T=t^{-1}$.

Suppose $w$ has abelianization $\pm[a_0]$ in a free basis $(a_0,t_0)$ and $\phi(w)$ is a candidate with abelianization $\pm[a]$. The first column of $\phi^{\rm ab}$, measured in the two indicated bases, is $(\lambda,0)$ with $\lambda=\pm1$. Unimodularity gives the second column $(m,\nu)$, where $m\in\mathbb Z$ and $\nu=\pm1$. This has the lift $\psi(a_0)=a^\lambda,\ \psi(t_0)=a^m t^\nu$. The lift is invertible by solving for $a,t$ from these two images. Nielsen's rank-two kernel theorem gives $\phi\psi^{-1}\in\operatorname{Inn}(F)$, so $\phi(w)$ is conjugate to $\psi(w)$. Each occurrence of $t_0^{\pm1}$ contributes one occurrence of $t^{\pm1}$ and reduction can only decrease their number. Inverting the target word preserves this cyclic length bound. The imported result is the kernel statement for a free group of rank two. [Nielsen, *Math. Ann.* 78 (1917), 385–397](https://doi.org/10.1007/BF01457113) · [Theorem 2.2(a), statement checked](https://arxiv.org/pdf/1812.04237#page=7)

For $b$ use $a_0=xY$, $t_0=y$, $A_0=a_0^{-1}$, and $T_0=t_0^{-1}$. Then $b=a_0t_0^2a_0T_0A_0T_0$. Under the lift the four cyclic stable letters have signs $(\nu,\nu,-\nu,-\nu)$, and the intervening powers of $a$ have exponents $(m,\lambda,-m-\lambda,\lambda)$ in that order. Both turns at sign changes have exponent $\lambda\ne0$, so the length is exactly four after cyclic reduction, including when a like-sign turn has exponent zero.

## Axes and turns of the two factors

Collapse the $a$-lines of the Cayley tree for $(a,t)$. The resulting tree has vertices $f\langle a\rangle$, with oriented unit edge $e_f$ from $f\langle a\rangle$ to $ft\langle a\rangle$. The left action preserves this orientation convention and edge stabilizers are trivial. A vertex stabilizer is a conjugate of $\langle a\rangle$. A lifted edge path backtracks exactly at two opposite stable letters with no intervening $a$-power. Hence repeating a cyclically reduced stable-letter word with positive stable-letter count traces an axis and gives its translation length $\ell$ by that count.

On an oriented path the sign of an edge is its traversal direction relative to the chosen orientation. After traversing $e_f$ positively the arrival lift is $ft$, and after a negative traversal it is $f$. The departure lift of the next edge is defined by the same endpoint rule. At the common vertex the departure lift is the arrival lift multiplied on the right by a unique $a^k$. The integer $k$ is the intervening turn exponent. Coincident oriented paths have the same signs and turn exponents. Reversal reverses their order and negates both kinds of data. Left translation preserves these data. Conjugation translates the axis and rebasing cyclically changes the starting point of its periodic data. A nontrivial vertex-group element fixes a vertex and can change its neighboring edges, which is why coincidence of turns requires agreement of the two traversed edges.

The words in the table are cyclically reduced for the tree. Exponents are measured after successive stable letters and include the wrap-around turn.

| Choice of $a$ | Relator | Cyclic representative | Stable signs | Turn exponents |
| --- | --- | --- | --- | --- |
| Either | $r$ | $A t^2 a T^3$ | $+,+,-,-,-$ | $0,1,0,0,-1$ |
| $xY$ | $s$ | $T a t a t A T A T A$ | $-,+,+,-,-$ | $1,1,-1,-1,-1$ |
| $xy$ | $s$ | $T a T a t A t A t A$ | $-,-,+,+,+$ | $1,1,-1,-1,-1$ |

For example, write $x=a t^\eta$ with $\eta=1$ for $a=xY$ and $\eta=-1$ for $a=xy$. Then $r=t^{-\eta}A t^2 a t^{\eta-3}$, whose cyclic combination of the outside powers gives the listed representative. Substitution in $T x x t X X X$ gives the corresponding $s$ row. Every consecutive pair of turns of $r$ includes a zero, and every turn of $s$ is nonzero. These properties survive reversal and cyclic rotation, so for all $u,v,\epsilon,\delta$ the two axes intersect in at most two edges. Three coincident edges would force two coincident intervening turns.

## Product length and overlap endpoints

For a tree isometry $k$ and vertex $p$, suppose $[p,kp]$ and $[p,k^{-1}p]$ share an initial segment of length $d<d(p,kp)/2$. If $z$ is its other endpoint, $kz$ is on $[p,kp]$ at distance $d$ from $kp$, and $k^{-1}z$ is on $[p,k^{-1}p]$ at distance $d$ from $k^{-1}p$. The segments from $z$ to $kz$ and $k^{-1}z$ depart along distinct edges. Their translates give the axis of $k$ with translation length $d(p,kp)-2d$. Apply this with $k=gh$ and $\ell(g)=\ell(h)=5$.

- If the axes are disjoint, let $p,q$ be the ends of their shortest connecting segment, on the axes of $g,h$ respectively. The path $[p,hp]$ concatenates the segments via $q,hq$, and $[p,ghp]$ concatenates $[p,gp]$ with $g[p,hp]$ without backtracking. Its initial direction at $p$ is along the axis of $g$, while $[p,(gh)^{-1}p]$ starts toward $q$. The product translates by $10+2d(p,q)$.
- If the axes intersect and the orientations agree on their common edges, take $p$ in the intersection. At the junction of $[p,gp]$ with $g[p,hp]$, the test after applying $g^{-1}$ is between the distinct directions toward $g^{-1}p$ and $hp$. The concatenation is geodesic, as is the inverse concatenation by the same check with $h^{-1},g^{-1}$. Their initial directions at $p$ are those toward $gp$ and $h^{-1}p$, also distinct, giving length ten. A single shared vertex satisfies the same direction checks, since sharing a direction there would give a common edge.
- If the common segment is oppositely directed and has length $d>0$, take its endpoint $p$ at which $g$ points into it. The directions toward $g^{-1}p$ and $hp$ leave the segment on distinct edges. The forward and inverse concatenations are then geodesics of length ten. They begin along $[p,gp]$ and $[p,h^{-1}p]$ respectively, which coincide for exactly $d$ edges since $d\le2<5$. The product translates by $10-2d\ge6$.

This computes the cyclic translation length and includes loss of length at either product junction. The endpoint argument uses the actual outgoing edges, so residual vertex-group elements and unequal choices of whiskers are covered. Reversing the order gives a conjugate element. Inverting the product preserves translation length. A common free-basis change before multiplication can be undone on the two factors and the candidate target together, since it acts multiplicatively and takes conjugates to conjugates. The target after undoing it still belongs to the allowed automorphic orbit.

For opposite signs, normalize to $g$ from $r$ and $h$ from $s^{-1}$ by inverting the whole product and reversing order if needed. An oppositely directed overlap compares the forward axes of $r$ and $s$ in the $xY$ row. Their triples (incoming sign, turn, outgoing sign) at sign changes are $(+,1,-),(-,-1,+)$ for $r$ and $(+,-1,-),(-,1,+)$ for $s$. All like-sign turns of $r$ have exponent zero. Thus no two-edge oriented path can agree, giving $d\le1$ and the bound eight. This bound is attained by rotating $r$ and $s$ to start with $t$, so both forward axes traverse $e_1$, and multiplying the resulting $r$ representative by the inverse of the $s$ representative. For equal signs, in the $xy$ basis choose $g=t a T^3 A t$ and $h^{-1}=t a T a T a T A t A$, cyclic representatives of $r$ and $s^{-1}$. Their forward paths share the two edges spelled $t a T$. The upper bound of two on the overlap gives product length six.

## Positive braid control

In the $a=xY,t=y$ basis, let $g_0=T^2 A t^2 aT$ be a cyclic representative of $r$, and let $B_0=T^2 a t A t a$ be a cyclic representative of the image of $b$ by $a\mapsto a,\ t\mapsto T$. Then

$$
h_0=g_0^{-1}B_0=t A T^2 a^2 t A t a,
\qquad g_0h_0=B_0.
$$

Both factors translate by five, and $[h_0]=[a]+[t]=[s^{-1}]$. The product translates by four. The paths for $g_0^{-1}=t A T^2 a t^2$ and $h_0$ share the first three edges spelled $t A T^2$ and depart on distinct fourth edges because the next powers are $a$ and $a^2$. Their other rays start along distinct edges, since $g_0$ starts with $T$ and $h_0^{-1}$ with $A T$. Thus the opposite overlap is exactly three. The control uses a different second conjugacy class, as $h_0$ has a zero turn between its two $T$ letters and $s^{\pm1}$ has none.

## Addendum: the two literal \(n=3\) endpoints

Use the same triangular lift for each choice of $(a_0,t_0)$. In the two second-slot words take $e=1$ for $P_3$ and $e=-1$ for $P_4$. The signs in the abelianization column are relative to the listed source basis.

| Relator | $(a_0,t_0)$ | Abelianization | Cyclic representative | Stable-letter count |
| --- | --- | --- | --- | --- |
| $X y^3 x y^{-4}$, shared first slot | $(y,x)$ | $-[a_0]$ | $T_0 a_0^3 t_0 A_0^4$ | 2 |
| $X y^e x x y^e$, second slot | $(x y^{2e},y)$ | $[a_0]$ | $A_0 t_0^e a_0 t_0^{-2e} a_0 t_0^e$ | 4 |

For the second row, substitute $x=a_0 t_0^{-2e}$. The resulting word is $t_0^{2e} A_0 t_0^e a_0 t_0^{-2e} a_0 t_0^{-e}$, which cyclically combines the outside powers to give the listed word. Both source bases are free. Each image with abelianization $\pm[a]$ has stable-letter length bounded by its row, so all three relators are excluded for the same first product.

Later multiplications, products using already changed conjugacy classes, identification of both slots under one basis change, and smooth realization of a chain require separate checks.
