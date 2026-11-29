# NSV-E05 · Rigidity of successive conjugate-power pivots

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The issued packet records `gpt-6.2-sol` with ultra effort. Actual serving metadata are unavailable. Input `fe5ddadc280501b96af2b4d930a818c9c1528fdf` and R01's exact ordered pairs. This is a rank-two algebraic derivation and endpoint calculation awaiting non-author replay. [E05 freeze](../research-progress/handoffs/REQUEST_E05_PIVOT_20261129.md) · [R01 freeze](../research-progress/handoffs/REQUEST_R01_R02_20261129.md)

Starting at the symmetric native pair, every switch to a conjugate-power relator has index 2, uniformly over the finite number and lengths of the blocks and all simultaneous changes of free basis. Neither exact AK(3) nor exact $K_3$ contains an eligible terminal held class. A further endpoint test also excludes an itinerary consisting of any such switches followed by at most one final switch to an arbitrary endpoint relator.

## Words, signs and the comparison at a switch

Write $F=F(x,y)$, with capital letters denoting inverses, and put
$$
R_{m,n}(U,V)=U^{-1}V^{m}UV^{-n},\qquad W_j(U,V)=R_{j,j+1}(U,V),\quad j\ge0.
$$
Each displayed pair $(U,V)$ is an ordered free basis. A signed class consists of all conjugates of a word and its inverse. For a held class represented by $h$, take the quotient $Q_h=F/\langle\!\langle h\rangle\!\rangle$. Changing the partner by products with conjugates of $h^{\pm1}$, inversion or conjugation preserves the partner's signed class in $Q_h$. A simultaneous basis change induces an isomorphism of the held quotients carrying both classes. Thus at a switch one may first transport the partner at the start of the block into its terminal basis and then compare the two partner images in a single $Q_h$.

The symmetric native pair is $P_1=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})=(W_2(x,y),W_2(y,x))$. From the actual native pair $(\mathtt{XyyxYYY},\mathtt{XyxxYXX})$, the common change $y\mapsto y^{-1}$ gives $(\mathtt{XYYxyyy},\mathtt{XYxxyXX})$. The first is a rotation of the inverse of $W_2(x,y)$ and the second rotates to $W_2(y,x)$. The initial relator exponent vectors form a basis of $\mathbb Z^2$, a property preserved by the permitted relator and basis moves. [Native sign and exact endpoint replay](../../../05_certificates/reviews/E15_N2_ENDPOINT_AND_HEIGHT_REPLAY_20261129.md) · [Shehper et al., v2, §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3) · [Carreras, v1, Theorem 1 and Corollary 5](https://arxiv.org/html/2607.23611v1#S4)

If the held class has been normalized to $W_i(x,y)$, its exponent vector is $(0,-1)$. The candidate $R_{m,n}(U,V)$ has vector $(m-n)\bar V$. The seam determinant of absolute value 1 therefore implies both $|m-n|=1$ and $\exp_x V=\delta\in\{1,-1\}$. In particular, equal powers or powers differing by more than 1 cannot appear at a seam. For adjacent integral powers, apply the exact identities
$$
R_{-m,-n}(U,V^{-1})=R_{m,n}(U,V),\qquad
R_{n,m}(U^{-1},V)=U R_{m,n}(U,V)^{-1} U^{-1}.
$$
The first identity makes both powers nonnegative when they are nonpositive. Adjacent integers have no other sign case apart from a zero entry, which is included. The second identity puts the smaller power first if needed. The result is the signed class of $W_j$ in a free basis, with $j=\min(|m|,|n|)$. At $j=0$ the word is $V^{-1}$, a primitive class. Inverting the relator or swapping slots preserves the absolute determinant, and swapping or signing generators is included in the arbitrary common basis changes.

## The HNN length in the held quotient

For $i=2,3$ the quotient by $W_i(x,y)$ is
$$
G_i=\langle x,y\mid x^{-1}y^i x=y^{i+1}\rangle.
$$
It is the HNN extension of the infinite cyclic base $\langle y\rangle$ by stable letter $x$, identifying $\langle y^i\rangle$ with $\langle y^{i+1}\rangle$ by the indicated isomorphism. Britton's Lemmas 3 and 4 give the base embedding and the pinch criterion. The possible opposite-sign pinches are $x^{-1}y^s x$ with $i\mid s$ and $x y^s x^{-1}$ with $i+1\mid s$. [Britton, *The Word Problem*, 1963, pp. 20–21](https://lib.ysu.am/articles_art/ff248019fda39fba752a57bb459f99cd.pdf)

Write $\bar U=(a,b)$ and $\bar V=(\delta,k)$ and set $q=\delta a$, $\eta=b-qk$. Then $\eta=\pm1$ by unimodularity of $(U,V)$. The words
$$
V_0=x^\delta y^k,\qquad U_0=y^\eta V_0^q
$$
form a basis by inversions, a swap and twists, and give the original two exponent vectors. Nielsen's rank-two theorem says that bases with equal exponent matrices differ by a simultaneous inner conjugation, since the abelianization map $\operatorname{Aut}(F)\to\mathrm{GL}_2(\mathbb Z)$ has kernel $\operatorname{Inn}(F)$. Hence we can use $(U_0,V_0)$ for the signed-class comparison. The resulting word $W_j(U_0,V_0)$ is conjugate to $y^{-\eta} V_0^j y^\eta V_0^{-(j+1)}$, absorbing all dependence on $q$. [Nielsen, *Mathematische Annalen* 78, 385–397](https://link.springer.com/article/10.1007/BF01457113) · [Checked statement in Kassel–Reutenauer, §3 and Proposition 1.12 proof](https://arxiv.org/pdf/math/0507219#page=15)

Conjugating by a power of $y$ fixes $y^\eta$. For $\delta=+1$, the equation $y^{i\ell}x=xy^{(i+1)\ell}$ shows that conjugating $x y^k$ by $y^{i\ell}$ adds $\ell$ to $k$. Take $\ell=-k$. For $\delta=-1$, the equation $y^{(i+1)\ell}x^{-1}=x^{-1}y^{i\ell}$ shows that conjugating $x^{-1}y^k$ by $y^{(i+1)\ell}$ subtracts $\ell$ from $k$. Take $\ell=k$. The remaining representative in $G_i$ is
$$
y^{-\eta}x^{\delta j}y^\eta x^{-\delta(j+1)}.
$$
For $j\ge1$ the opposite-sign transitions, including the cyclic join, have intervening exponents $\pm1$. These belong to neither associated subgroup, so the word is cyclically HNN-reduced. For $j=0$ the word reduces to $x^{-\delta}$. In both cases its cyclically reduced stable-letter length is $2j+1$.

For an explicit invariance argument, let $\ell(g)$ be the least count of $x^{\pm1}$ in a representative of $g$. Every Britton-reduced representative realizes this count. Indeed, when multiplying one reduced representative by the inverse of another, pinches can only proceed from their join, removing one stable letter on each side. If the counts differed, a reduced word with stable letters would remain and could not be the identity by Britton's lemma. For the cyclically reduced representative above, every positive power stays reduced with linearly increasing count. Its cyclic count is therefore the limit of $\ell(g^N)/N$. Conjugation changes the length of each power by at most twice the length of the conjugator, and inversion leaves the length unchanged. This gives the invariance under signed conjugation needed at the seam.

## Induction and controls

At the start of the first block, both relators have index 2. At the start of each later block within this family, the held class and its partner are the two classes at the preceding switch. Normalize the current held class in the common basis used at the new switch. The transported old partner is still of index 2 in some free basis. Its length in $G_2$ is 5. If the proposed new held class is of index $j$, its image must have that same length in $G_2$, so $2j+1=5$. Induction proves the result for any finite number of switches. The condition applies at switches. Partners can pass through other word types while the block still holds its designated class.

| Control | Comparison in $G_2$ | Outcome |
| --- | --- | --- |
| $2\to2$, $T=W_2(y,xy)$ | In $G_2$, $xy=y^2xy^{-2}$, so $T=y^2W_2(y,x)y^{-2}$. Both lengths are 5. | The common Nielsen twist $x\mapsto xy$, $y\mapsto y$ sends $P_1$ to $(y^{-1}W_2(x,y)y,T)$. Whiskering the first relator by $y$ gives $(W_2(x,y),T)$, an exact same-index seam. |
| $2\to3$, $T=W_3(y,x)$ | The old partner has length 5, and the new candidate has length 7. | The switch fails even if the candidate is allowed in any free basis at a unimodular seam. |

Indices 0 and 1 have lengths 1 and 3 and are also excluded. For the negative control there is no height or block-length restriction.

## Exact terminal pairs with a conjugate-power word held last

If there are only the above switches, some last held class belongs to the signed free-basis orbit of $W_2$. This includes a single block with no switches. No slot of either frozen endpoint belongs to that orbit.

* The center of $G_2$ is trivial. If a Britton-reduced $g$ has a stable letter, the middle of $g^{-1}yg$ contains $x^{\pm1}y x^{\mp1}$ and cannot pinch. Its two arms are reduced, so $g^{-1}yg$ cannot equal $y$. A central element is therefore $y^s$. Commutation with $x$ requires $2\mid s$ and $3s/2=s$, hence $s=0$.
* For $\mathrm{AK}(3)=(\mathtt{xyxYXY},\mathtt{xxxYYYY})$, the braid quotient contains the central element $(xy)^3=(xyx)^2$. Conjugation by $xyx=yxy$ interchanges $x$ and $y$, and $(xy)^3$ maps to 6 under $x,y\mapsto1$ in $\mathbb{Z}$. The power quotient has the central element $x^3=y^4$, with nonzero image under $x\mapsto4$, $y\mapsto3$. Both quotients differ from $G_2$ since group isomorphisms preserve centers.
* For $K_3=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})$, the second word is $x^{-2}b^2x^{-1}$ in the basis $(x,b)$ with $b=xy^{-1}x$. Its quotient has a central element $x^3=b^2$ with nonzero image under $x\mapsto2$, $b\mapsto3$.
* The first $K_3$ word is $W_3(x,y)$. If it were in the signed free-basis orbit of $W_2(x,y)$, there would be a free basis $(U,V)$ with $W_3(U,V)$ in the signed conjugacy class of $W_2(x,y)$. Its exponent vector requires $\bar V=(0,\delta)$ and $\bar U=(\epsilon,b)$ with $\epsilon,\delta=\pm1$. By Nielsen's theorem one may use $(x^\epsilon y^b,y^\delta)$. Up to conjugating by $y^b$, the word is $x^{-\epsilon}y^{3\delta}x^\epsilon y^{-4\delta}$. In $G_2$ there is no pinch for $\epsilon=+1$ since $2\nmid3\delta$. For $\epsilon=-1$ the pinch leaves $y^{-2\delta}\ne1$. Both cases contradict the required trivial image.

The $K_3$ suffix to AK(3) is a separately replayed sequence of 47 elementary moves. The excluded connection is the approach to its exact entry pair. [Independent suffix replay](../../../05_certificates/reviews/E24_SEED_REPLAY_20261129.md)

## One additional final switch to an endpoint word

Allow one final block which holds either endpoint word even if it is outside the conjugate-power family. Its incoming partner is the preceding held class, hence a signed free-basis image of $W_2$. In the exact terminal basis, this image must be signed-conjugate to the other endpoint word in the quotient by the final held word. Apply the following necessary comparisons to that one block.

| Endpoint and final held word | Obstruction for the partner |
| --- | --- |
| AK(3), braid $\mathtt{xyxYXY}$ | E01a's integral $\mathrm{SL}_2$ representation gives commutator trace 3. Every basis image of $W_2$ has cube trace and the remaining power word has trace 14. |
| AK(3), power $\mathtt{xxxYYYY}$ | E01a's $\mathrm{SL}_2(\mathbb{F}_7)$ representation gives commutator trace 3. The remaining braid has trace 4 outside the cubes $\{0,1,6\}$. |
| $K_3$, first word $W_3(x,y)$ | In $G_3$, the transported $W_2$ has length 5 by the calculation for $i=3$. The endpoint partner $x^{-1}y^{-1}x^2y^{-1}$ has length 3, since both cyclic opposite-sign transitions have intervening $y$-exponent $-1$. |
| $K_3$, second word $\mathtt{XYxxY}$ | E01b's $\mathrm{SL}_2(\mathbb{F}_{17})$ witness gives commutator trace 15 and remaining partner trace 10 outside the native trace polynomial's image. The integral witness below gives a second comparison. |

For the last row, send $x$ and $y$ to the determinant-one matrices
$$
A=\begin{pmatrix}0&1\\-1&1\end{pmatrix},\qquad
B=\begin{pmatrix}0&1\\-1&2\end{pmatrix}.
$$
Direct multiplication gives $A^{-1}B^{-1}A^2B^{-1}=I$, $[A,B]=\left(\begin{smallmatrix}3&-1\\1&0\end{smallmatrix}\right)$ for $[A,B]=ABA^{-1}B^{-1}$, and $A^{-1}B^3AB^{-4}=\left(\begin{smallmatrix}5&-4\\-11&9\end{smallmatrix}\right)$. E01a's trace identity with commutator trace 3 gives $\operatorname{tr}W_2(U,V)=(\operatorname{tr}V)^3$ in any simultaneous free basis. The partner trace 14 is outside the cubes over $\mathbb Z$ and modulo 19, where the cubes are $\{0,1,7,8,11,12,18\}$. [AK witnesses and free-basis trace identity](E01_AK_TRACE.md) · [E01b finite-field witness and limit of its trace test for the other row](E01_K3_TRACE.md)

The final-block comparison uses the index 2 of every earlier held word. A route with a held class outside this family followed by another switch has an additional seam whose incoming partner could have a different type. The argument excludes the stated rank-two word itineraries without stabilization. A separate path to AK(3) would support unmarked recognition of the oriented native boundary through its five-dimensional handle model. Transport of the original framing, belts and coordinate end requires a marked comparison. The smooth identification, direct handle route and approaches through other target representatives remain open. [Native handle model](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Gabai, v2, Remark 13.5(ii)](https://arxiv.org/pdf/2212.02004v2#page=62)
