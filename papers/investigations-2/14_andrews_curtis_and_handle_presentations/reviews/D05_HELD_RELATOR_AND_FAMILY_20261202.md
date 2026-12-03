# SP4-ACP-D05 · Fixed-held-relator area and exact family

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Non-author E replay of the frozen D05 fixed-held-relator proof and family, with repository base `cf64966eb4d2a835fc98a1dacf6ff0387a61a717`. The reviewer used the GPT-6 family in Codex. Actual serving variant, reasoning effort, and tier were unavailable. The packet supplied the two statements and the finite quotient. The calculations below reconstruct the proofs by hand. The reviewed version of [the manuscript section](../manuscript/area.tex) had SHA-256 `f4b3ac25ad9ebda97f262ed380b1b073af9b0fd1eb7a067c01dd22d8f40f8a56`.

Both claims replay at the fixed-marking scope. The area formula is exact, and the finite-quotient test gives a necessary condition. The family attains the resulting lower bound for every integer parameter. In the family the upper bound uses the positive target orientation for both signs of the integer parameter. The negative target orientation passes the first test in the finite quotient, while its fixed-source area term is infinite by abelianization.

The contextual sources checked on this date were Andrews and Curtis, *Free groups and handlebodies*, original 1965 printing, §1, pp. 192–193, for the underlying relator operations, and Gillis and Riley, *Distinguishing filling invariants associated to conjugacy in groups*, publisher First View, 30 November 2026, §§2.2–2.3, for the disc and annular area conventions. The exact move count and gradient calculation below follow directly from the frozen algebraic definitions. [Source inspection record](../references/README.md) · [Andrews–Curtis scan](https://scispace.com/pdf/free-groups-and-handlebodies-1ftppv9dqq.pdf#page=1) · [Gillis–Riley publisher text](https://doi.org/10.1017/S1446788726101724)

## The exact cost formula

Let $F=F(\mathcal X)$ have a fixed finite basis. Fix $H\in F$ throughout and allow $W\mapsto Wt$ at cost one for each $t=cH^\delta c^{-1}$, where $c\in F$ and $\delta\in\{1,-1\}$. Conjugation and inversion of the moving word have cost zero. Let $\operatorname{Area}_H(z)$ be the minimum number of such factors in a product equal to $z$ in $F$, with value $\infty$ outside the normal closure of $H$. The empty product has length zero. Then

$$
d_H(U,V)=\min_{a\in F,\ \epsilon\in\{1,-1\}}
\operatorname{Area}_H(U^{-1}aV^\epsilon a^{-1}).
$$

A factorization on the right gives a charged path from $U$ to $aV^\epsilon a^{-1}$, followed by free operations. Conversely, after $m$ charged moves the current word has the form $c(UP)^\sigma c^{-1}$, where $P$ is a product of at most $m$ signed $H$-conjugates and $\sigma\in\{1,-1\}$. This holds initially and survives the free moves. For a new right multiplier $t$, put $t'=c^{-1}tc$. If $\sigma=1$, append $t'$ to $P$. If $\sigma=-1$, use

$$
(UP)^{-1}t'=\bigl(t'^{-1}UP\bigr)^{-1}
=\bigl(U(U^{-1}t'^{-1}U)P\bigr)^{-1}.
$$

The new factor remains a signed $H$-conjugate. Applying this invariant at $V$ displays $UP$ as some $aV^\epsilon a^{-1}$. The minimum, when finite, is attained because the area values are nonnegative integers. A left product $W\mapsto tW$ gives the same cost calculation since $tW=W(W^{-1}tW)$.

The manuscript permits a fixed ordered list of held slots, each with free sign and basing. The proof works with the union of the sets of signed conjugates. To lift a factor to elementary moves, temporarily choose its sign and conjugator on the relevant held slot, multiply, and restore that slot. The block-distance corollary follows by contracting same-slot runs and by expanding finite-weight edges, with zero-cost sign and basing changes to match their shared representatives. A simultaneous basis change or relabeling transports moves with their costs, allowing those free actions to be collected at an endpoint.

## The finite-quotient bound

Let $\rho:F\twoheadrightarrow G$ be a finite quotient with $\rho(H)=1$, and put $u=\rho(U)$. Give $\mathbb Z[G]^{\mathcal X}$ the left multiplication action. The gradient $D(w)$ counts positive basis letters at their starting prefixes and subtracts negative basis letters at their ending prefixes, with prefixes read in $G$. Each cancelling adjacent pair has opposite contributions to the same coordinate. Thus the gradient is defined on $F$, with

$$
D(ww')=D(w)+\rho(w)D(w'),\qquad D(w^{-1})=-\rho(w)^{-1}D(w).
$$

Let $\pi$ denote the coordinatewise projection $g\mapsto\langle u\rangle g$ to the free abelian group on the orbits for left multiplication by $\langle u\rangle$. For $b=\rho(a)$, a finite area term requires $b\rho(V)^\epsilon b^{-1}=u$. At such a pair put $z=U^{-1}aV^\epsilon a^{-1}$. Expanding the gradient gives

$$
D(z)=u^{-1}\bigl(bD(V^\epsilon)-D(U)\bigr)+(u^{-1}-1)D(a),
\qquad
\pi D(z)=\Delta_{b,\epsilon}:=\pi\bigl(bD(V^\epsilon)-D(U)\bigr).
$$

For a factor $cH^\delta c^{-1}$, the gradient is $\delta\rho(c)D(H)$. Since the image of each factor is the identity, the gradients add over a factorization. Consequently $\Delta_{b,\epsilon}$ must be a sum of $m$ signed vectors of the form $\pi(gD(H))$ if $m$ factors suffice. For any real linear functional $\ell$ on the projected space, take $M=\max_{g\in G}|\ell(\pi(gD(H)))|$. For $M>0$, a lower bound on $d_H(U,V)$ is the minimum over the admissible pairs of $\lceil|\ell(\Delta_{b,\epsilon})|/M\rceil$. An empty admissible set means infinite distance. When $M=0$, the functional excludes pairs with nonzero value of $\ell(\Delta)$.

The projected sum can hold without an actual factorization of that length. For example, take $H=y$, $U=x$, $V=x[x^2,y]$ and map $x$ to the nonidentity element of $C_2$ and $y$ to the identity. Both entries of the commutator are in the kernel, where $D$ is additive. Thus $\Delta_{1,+1}=0$, even though the cyclically reduced lengths $1$ and $7$ preclude cost zero. The two-factor product $(x^2 yx^{-2})y^{-1}$ gives the upper bound. One factor would have $y$-exponent $\pm1$, whereas either target sign gives a difference with $y$-exponent zero. Thus the true cost is two. The manuscript also gives the inequality for arbitrary quotient groups, where every edge chain in the derivation has finite support.

## The family and all signed quotient choices

Take $F=F(x,y)$ and use $X=x^{-1}$ and $Y=y^{-1}$ in the displayed words. Set

$$
H=xyxYXY=(xyx)(yxy)^{-1},\quad W=HyH^{-1}y^{-1},\quad
U=x,\quad V_k=xW^k,\qquad k\in\mathbb Z.
$$

In $F/\langle\!\langle H\rangle\!\rangle$ every $V_k$ equals $x$. Adding $x=1$ to the equation $xyx=yxy$ gives $y=y^2$, hence $y=1$. Thus every $\langle x,y\mid H,V_k\rangle$ presents the trivial group. In row order $(H,V_k)$ the exponent vectors are $(1,-1)$ and $(1,0)$, giving determinant $1$ for every $k$.

Map $x\mapsto s=(12)$ and $y\mapsto t=(23)$ in $S_3$, with permutations composed from right to left. Since $sts=tst$, this kills $H$. The three orbit basis vectors of the projection for $u=s$ are $A=\langle s\rangle$, $B=\langle s\rangle t$, and $C=\langle s\rangle ts$. The positive $y$ in $H$ contributes $s$, the first negative $y$ contributes $-stst=-ts$, and the last contributes $-1$. Thus $D_y(H)=s-ts-1$. Right multiplication by $s$ fixes $A$ and interchanges $B,C$. Right multiplication by $ts$ cycles $A\mapsto C\mapsto B\mapsto A$. The table uses $\ell$ to extract the $C$ coefficient in the $y$ component.

| Orbit of $g$ | Orbit of $gs$ | Orbit of $gts$ | $\ell(\pi(gD(H)))$ |
| --- | --- | --- | ---: |
| $A$ | $A$ | $C$ | $-1$ |
| $B$ | $C$ | $A$ | $+1$ |
| $C$ | $B$ | $B$ | $-1$ |

Writing $D_y(W)=(1-t)D_y(H)$ follows by expansion of the four factors, since the $D_y(y)$ and $tD_y(y^{-1})$ terms cancel. The identity $\rho(W)=1$ gives $D_y(W^k)=kD_y(W)$ for every integer $k$, and $D_y(x)=0$. Therefore

$$
\ell(\pi D(V_k))=k\ell(\pi s(1-t)D(H))=k(-1-1)=-2k.
$$

Here $\rho(V_k)=s=s^{-1}$, so the admissible values of $b$ for either orientation are exactly $C_{S_3}(s)=\langle s\rangle$. Multiplication on the left by such a $b$ preserves the projection. Inversion changes $\pi D(V_k)$ to its negative because $D(V_k^{-1})=-sD(V_k)$. Also $\ell(\pi D(U))=0$. Thus $\lvert\ell(\Delta_{b,\epsilon})\rvert=2\lvert k\rvert$ in each of the four finite-quotient cases. The uniform bound $M=1$ proves $d_H(U,V_k)\geq 2\lvert k\rvert$.

For the upper bound use $a=1$ and $\epsilon=1$. The difference $U^{-1}V_k=W^k$ uses the pair of factors $H,yH^{-1}y^{-1}$ for each positive copy of $W$, or $yHy^{-1},H^{-1}$ for each copy of $W^{-1}$. This gives $2|k|$ factors, with the empty product at $k=0$. The upper and lower bounds prove $d_H(U,V_k)=2|k|$. For any $a$, the negative target sign gives exponent vector $(-2,0)$ for $U^{-1}aV_k^{-1}a^{-1}$, outside $\mathbb Z(1,-1)$, the image of the normal closure of $H$ in abelianization. A path may end at the negative representative by one free final inversion, in agreement with the minimum over target signs in the formula.

## Marking and quantifiers

The same held word, fixed basis, finite quotient, and functional work for the entire family, including every admissible quotient conjugator and both signs. In particular the costs are unbounded even with those fixed exponent rows. Allowing free changes in the outer stabilizer of the signed conjugacy class of $H$ can lower costs. The swap $x\leftrightarrow y$ sends this $H$ to $H^{-1}$, so allowing the swap freely makes the cost between $x$ and $y$ zero. In the fixed basis their exponent vectors rule out signed conjugacy in $F$, and $(xy)x(xy)^{-1}=Hy$ gives a one-factor difference. Hence $d_H(x,y)=1$. The exact family count concerns the fixed-marking move set. Unrestricted Andrews–Curtis paths can change the held slot, and smooth equivalence of fillings is a separate geometric question.

## Supplement · Paths that can update either slot

2 December 2026, America/New_York. Non-author replay of the D05 supplement as supplied, using the same family and review metadata.

Let $d_{\mathrm{ord}}(k)$ count elementary products along paths from $(H,x)$ to $(H,V_k)$ with the basis and order fixed, either slot eligible for a product, and inversions and rebasing free. The exponent matrices at the endpoints coincide and are unimodular. Modulo two, each product left-multiplies the exponent matrix by $T_1=I+E_{12}$ or $T_2=I+E_{21}$ according to the updated slot. The sign of the multiplier disappears and the free operations act trivially on the matrix. On the three nonzero vectors of $\mathbb F_2^2$, $T_1$ fixes $e_1$ and swaps the other two, while $T_2$ fixes $e_2$ and swaps the other two. The product of all the transvections is the identity because the endpoint matrices agree and the initial matrix is invertible. The permutation sign therefore forces an even product count.

With exactly two products, using distinct slots composes distinct transpositions and yields a three-cycle. Using the moving slot twice invokes the fixed-held formula and requires $2\ge 2|k|$. Using the held slot twice keeps the moving word in the signed conjugacy class of $x$, which excludes $k\ne 0$ by the fixed-held distance. Zero products also keep that class. The explicit fixed-held path supplies $d_{\mathrm{ord}}(k)\le 2|k|$. Hence $d_{\mathrm{ord}}(k)$ equals $0$, $2$, and $4$ for $|k|=0$, $1$, and $2$, respectively. For every $|k|\ge 2$ it is even and at least $4$. The parity argument uses the same ordered exponent matrix in the fixed basis at both endpoints. Free generator changes or slot permutations transported to one endpoint can change its exponent matrix modulo two.
