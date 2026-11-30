# NSV-E75 · Independent replay of the shift-three allocation

29 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. Fixed E replay at baseline `373588cbba38`
with the frozen B24 successor. Actual serving model and reasoning
effort are unavailable. Shared inputs are the signed source and target,
the E70/E71 outer conjugators, the E23 suffix, and the two proposed
matrix images. I independently rebuilt the word reduction, signed
stabilizer, matrix products, and both expanded outer paths before
comparing the producer's ledgers. The independent paths use rightmost
pinches. [E75 request](../research-progress/handoffs/REQUEST_E75_ALLOCATION_REPLAY_20261129.md) ·
[B24 successor](../notes/B24_EXCEPTIONAL_SHIFT_EQUATION.md) ·
[E71 signed input](E71_EXCEPTIONAL_PARTNER_REPLAY.md) ·
[E74 producer](../notes/E74_SHIFT_THREE.md)

Both based outer legs and the exact 47-move AK suffix pass. In the
middle quotient, the two partners have traces 4 and 9 modulo 11
under a representation that kills the literal held word. The full
signed relative stabilizer is inner. This excludes the proposed two
switches and their permitted signed basis returns on this word. The
class-two equation has an integral solution, so the old class-two
gap test would miss this obstruction.

## Literal word and indexed support

Use capitals for inverses. The ordered source is
$(r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})$, and the exact target
entry is $(h,t^{-1})=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})$.
With $u=y^6X$, I expanded
$$
 f_*=(x^2y^{-144}X^2)(Xy^{-36}x)(xy^{84}X)y^{99},
 \qquad z_*=f_*^{-1}uf_*,
 \qquad W_*=u^3z_*^{-2}.
$$
The reduced lengths of $f_*,z_*,W_*$ are 371, 747, and 775.
The last word is cyclically reduced, has exponent row $(-1,6)$,
and has SHA-256
`3ffe95136ab6d23c5126fab7270864eab114e690a9d852f314f8ee1742da9133`.

Replacing $x$ by $u^{-1}y^6$, I kept the running $y$-height as the
index of each successive $u$-letter. With $u_i=y^iuy^{-i}$, this
gives the indexed prefix of $f_*$:
$$
 u_0^{-1}u_6^{-1}u_{-138}u_{-144}u_{-150}u_{-186}^{-1}
 u_{-180}^{-1}u_{-96},
$$
followed by $y^3$. Set $a=u_{-189}$, $c=u_{-3}$, $k=u_0$,
$d=u_3$, and $v=u_{-141}u_{-147}u_{-153}a^{-1}u_{-183}^{-1}u_{-99}$.
The direct indexed reduction of $W_*$ is
$k^3v^{-1}dc^{-2}d^{-1}v$. It has zero trailing $y$-exponent
and 19 indexed letters. Its support is
$\{-189,-183,-153,-147,-141,-99,-3,0,3\}$ and its width is 192.

## Outer legs and expanded move counts

In $B_n=\langle x,y\mid Xy^nx=y^{n+1}\rangle$, the
$x(\,\cdot\,)X$ pinch acts on the exponent by $n/(n+1)$ and the
$X(\,\cdot\,)x$ pinch by $(n+1)/n$ when the required divisibility
holds. In particular the first factor has two integral pinches in
each quotient, giving the following projections.

| Quotient | Four factor exponents | Exponent of $f_*$ | Based comparison |
| --- | --- | ---: | --- |
| $B_2$ | $(-64,-54,56,99)$ | 37 | $a_sW_*a_s^{-1}=s$ with $a_s=y^{-28}(xy^{-6})^3$ |
| $B_3$ | $(-81,-48,63,99)$ | 33 | $a_tW_*a_t^{-1}=t$ with $a_t=y^{-93}$ |

I checked the based equalities directly with the literal defects
$s^{-1}a_sW_*a_s^{-1}$ and $W_*^{-1}a_t^{-1}ta_t$. Their initial
reduced lengths are 836 and 954. At the rightmost available pinch
write the live word as $LAR$ and replace $A=Ty^{qj}T^{-1}$ by
$B=y^{pj}$, where
$(p,q)=(n,n+1)$ for $T=x$ and $(n+1,n)$ for $T=X$.
The identity $AB^{-1}$ is the ordered product of copies of
$E(T,1)=Ty^qT^{-1}y^{-p}$ conjugated by $y^{pi}$,
for $i=0,\ldots,j-1$ if $j>0$. For $j<0$, use the inverses
with $i=-1,-2,\ldots,j$. The primitive factors are the held
relator $R_n$ when $T=X$ and $xR_n^{-1}X$ when $T=x$.
To enact a pinch, right-multiply by the inverse local product
conjugated by $R^{-1}A^{-1}$. I checked all such products against
free reduction before using the reversed signed products to
construct the outer paths.

| Held relator | Rightmost pinch sequence $(T,qj)$ |
| --- | --- |
| $r$ | $(x,84),(X,-36),(x,-144),(x,-96),(X,-6),(X,36),(X,54),(X,-126),(X,-192),(x,-117),(x,-72),(x,-42)$ |
| $h$ | $(x,88),(x,60),(X,99),(X,-36),(X,-48),(X,192),(X,6),(x,144),(x,108),(X,36),(x,-84)$ |

I streamed every signed single-letter conjugation, inversion and
right product, restoring the held slot at each factor. The final
moving-slot conjugations use $a_s^{-1}$ and $a_t$ respectively,
with inversion after the latter. The independent result is as follows.

| Path | Positive / negative factors | Conjugations | Inversions | Right products | Moves | Peak total / single | Max whisker |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| $(r,s)\longrightarrow(r,W_*)$ | 202 / 208 | 290,253 | 416 | 410 | 291,079 | 2,384 / 1,395 | 697 |
| $(h,W_*)\longrightarrow(h,t^{-1})$ | 132 / 128 | 154,337 | 257 | 260 | 154,854 | 2,133 / 1,087 | 539 |
| $(h,t^{-1})\longrightarrow(\mathtt{xyxYXY},\mathtt{xxxYYYY})$ | — | 37 | 5 | 5 | 47 | 23 / 14 | — |

Independent outer stream hashes are
`565d4a26145554420ffd3679d37696127732006ac934e86f6c209e67b0257c8a`
and `0aba5ed7f411d9a675bbb14d055994fe9b5a6f91634ca08dd2b6a5e2e815de46`.
Each hashes compact JSON rows `[move,held,moving]` followed by
a line feed. Moves are `["C",slot,letter]`, `["I",slot]`, or
`["R",moving_slot,held_slot]` with slots 0 and 1. The streams were
expanded in memory one move at a time. They are different paths
from the E74 leftmost-pinch ledgers. For the E23 suffix I applied
each recorded elementary move to the previous reduced state and
compared every resulting state to the receipt. Receipt SHA-256
is `a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41`.
[Original E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json)

I then reran the producer's executable. It regenerated its separate
370,287- and 211,494-move outer paths, the same 47-move suffix, and
the combined stream hash reported in E74. Its scan reproduced the
stated witness at pair 5,299 over the field of order 11 and 9,301
pairs cumulatively. The finite certificate itself needs only the
displayed assignment and its verification. [E74 executable](../numerics/e74_shift_three.py)

## Signed basis return

The automorphism $x\mapsto y^{-1}x^6,\ y\mapsto x$ takes the
exponent row to $(0,1)$. Let $V$ be the cyclically reduced
image. Any signed return has matrix rows $(\varepsilon,j),(0,\delta)$
with $\varepsilon,\delta=\pm1$. Nielsen's rank-two kernel theorem
reduces the calculation modulo inner conjugation to
$x\mapsto x^\varepsilon y^j,\ y\mapsto y^\delta$. Between
consecutive $x$-letter signs $s_1,s_2$ with original gap $m$,
the new gap is $\delta m+j(s_1+s_2)/2$. Opposite-sign gaps remain
nonzero, and zero gaps between equal signs cannot cancel an
$x$-letter. All 774 stable letters survive. The absolute
opposite-sign contributions sum to 9. Equal-sign gaps have
$s_1m=0,-1,+1$ with counts $758,8,2$. Hence the new length is
$783+758|j|+8|j-\delta|+2|j+\delta|\ge793+748|j|$.
The original length 793 forces $j=0$. I also separately applied
the substitutions for all $|j|\le19$ and checked this formula
against direct cyclic reduction.

The following cyclic `XY` counts reject each nonidentity sign
choice, comparing with $V^\delta$ as required.

| $(\varepsilon,\delta)$ | Image | Required |
| --- | ---: | ---: |
| $(-1,+1)$ | 5 | 3 |
| $(+1,-1)$ | 5 | 2 |
| $(-1,-1)$ | 3 | 2 |

Thus the full signed stabilizer is $\operatorname{Inn}(F_2)$.
[Nielsen's rank-two result as stated by Kassel–Reutenauer, arXiv:math/0507219v1, introduction and proof of Proposition 1.12](https://arxiv.org/pdf/math/0507219)

## Exception and class-two comparison

Let $C_0=F(u_{-188},\ldots,u_2)$. Replacing $a$ by $v$ is a free
change of basis since $v$ involves $a^{-1}$ once with other letters
in $C_0$. Replacing $d$ by $\tau=v^{-1}d$ gives the base
$\langle C_0,\tau\mid \tau c^2\tau^{-1}=k^3\rangle*\langle v\rangle$.
The left and right adjacent subgroups are $C_0*\langle v\rangle$
and $C_0*\langle v\tau\rangle$. In a right-subgroup word in
$d=v\tau$, the intervening factors in the other free factor are
$\tau C$, $C\tau^{-1}$, $\tau C\tau^{-1}$, or $C$, for sign pairs
$++$, $--$, $+-$, or $-+$ respectively. They are nontrivial by
reducedness and the HNN embedding of $C_0$. Membership in the left
subgroup requires each factor and the endpoint factors to belong
to $C_0$. The exponent of $\tau$ imposes a positive first sign,
negative last sign, and alternating signs. The $+-$ pairs pinch
precisely when $C\in\langle c^2\rangle$. Thus the actual intersection
is $C_0*\langle D\rangle$ with $D=dc^2d^{-1}=vk^3v^{-1}$.
This uses Britton's lemma for the isomorphism of the two infinite
cyclic subgroups of the free $C_0$.
[Britton, *The word problem*, 1963, Lemmas 3–4](https://lib.ysu.am/articles_art/ff248019fda39fba752a57bb459f99cd.pdf)

For $g\in C_0*\langle D\rangle$, the B23 necessary equation is
$A(g)=q^{-1}B(g)p$ with $p=u_{-6}u_{-4}^{-1}$ and
$q=u_{-6}u_{-3}^{-1}$. The left abelianization gives
$A(D)=2e_{-4}$ and $B(D)=3e_0$. The ordinary letters $s_i=u_i$
give $A(s_i)=e_{i-1}$ and $B(s_i)=e_i$. Summing coordinates
forces zero $D$-exponent, and consecutive differences give
$g_0=u_{-3}^{-1}$ as the unique abelian solution. The commutator
defect has class $e_{-6}\wedge e_{-3}$. For $d_i=e_i\wedge e_{i+3}$,
the columns of $\Lambda^2 A-\Lambda^2 B$ on $s_0\wedge D$ and
$s_{-3}\wedge D$ give $-2d_{-4}$ and $-3d_{-3}$. Ordinary pairs
$s_i\wedge s_{i+3}$ give $d_{i-1}-d_i$. The following image
verifies the producer's integral preimage directly.
$$
 -2d_{-4}+3d_{-3}+3(d_{-4}-d_{-3})
 +(d_{-5}-d_{-4})+(d_{-6}-d_{-5})=d_{-6}.
$$
In particular the R41 gap functional, which takes weight 1 in
gap three modulo five, is already nonzero on the $-2d_{-4}$
column. Its failure leaves the original conjugacy question for
the finite certificate below. [B23 reduction](../notes/B23_MAGNUS_INTERSECTION_CONSTRAINT.md)

## Matrix certificate and scope

I evaluated each literal reduced word by left-to-right matrix
multiplication using adjugates for inverse letters. All values
in the following table are row-major in $\mathrm{SL}_2(\mathbb F_{11})$.

| Word | Matrix |
| --- | --- |
| $x$ | $(0,10,1,2)$ |
| $y$ | $(0,2,5,7)$ |
| $u$ | $(9,0,3,5)$ |
| $f_*$ | $(8,4,3,3)$ |
| $z_*$ | $(5,0,8,9)$ |
| $u^3$ and $z_*^2$ | $(3,0,2,4)$ |
| $W_*$ | $(1,0,0,1)$ |
| $r$ | $(8,0,0,7)$ |
| $h$ | $(10,0,6,10)$ |

The representation factors through $F/\langle\!\langle W_*\rangle\!\rangle$. Conjugation and inversion preserve
$\mathrm{SL}_2$ trace, whereas the two partner traces are 4
and 9. Composing an admissible relative return only conjugates
by the signed stabilizer calculation. The certificate excludes
this literal held word at the two frozen switches. The available
outer paths are compatible with that exclusion, since the missing
middle is precisely the condition they leave unsolved. A new
actual held word, switch or relative identification outside this
stabilizer requires a separate comparison. The calculation
leaves the smooth recognition and boundary markings open.
