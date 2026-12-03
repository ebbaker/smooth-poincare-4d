# CERT E35 · Independent terminal quotient replay

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E execution under the issued Sol 6.2/ultra configuration, with actual serving variant and effort unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` and the frozen B06/E35 working files. This is a rank-two algebraic reconstruction and exact bounded certificate. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E35_TERMINAL_REPLAY_20261202.md) · [SPB B06](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/brainstorm/notes/B06_TERMINAL_QUOTIENT_20261202.md)

All 1,024 terminal comparisons from ordered E31 fail. This excludes every route with exactly three signed right products between the frozen E31 endpoint and either exact P4 or AK(3), with arbitrary whiskers, inversions, relator exchanges and common free-basis changes in rank two. The certificate uses the terminal quotient and three infinite free-product images. The P4 comparison holding its first slot also has an all-basis proof for both original E31 words. [Replay code](../numerics/e35_terminal_replay.py) · [Receipt](../numerics/e35_terminal_replay_receipt.json)

## Necessary relation and basis normalization

Write $F=F(x,y)$ and use capitals for inverses. A signed class in a quotient is the union of the conjugacy classes of an element and its inverse. Label relators by persistent slots. An exchange can be moved to the end by exchanging all downstream slot labels. A common free automorphism can be moved before all products, inversions and individual conjugations because applying it to a product also transports its two factors and their whiskers. After moving all common changes, the relevant start is the image of the original pair under one simultaneous automorphism.

Group the products into maximal blocks with the same updated slot. With one or two blocks the slot updated last was initially untouched by products until its final block. Pass to the quotient by the normal closure of the other terminal slot. That held class is constant in the final block. All products in the block are invisible in the quotient, so the starting and ending signed classes of the updated slot must agree.

With three products and alternating slots $i,j,i$, write $H$ for the slot $i$ class immediately before the middle product, and $W$ for the terminal slot $j$ word. Slot $j$ is untouched by products except in the middle. In the quotient by $W$, the middle product is trivial, so its two signed conjugate factors have inverse images up to their individual whiskers. Thus the transported original slot $j$ word and $H$ have the same signed class. The last product uses the class of $W$ as multiplier, so the final slot $i$ word also has the signed class of $H$. The same argument allows arbitrary lengths of the outer blocks when the middle block contains exactly one product.

For abelianization use exponent rows. Gauge each row by its cumulative sign from standalone inversions, leaving the initial gauge equal to $+1$. A normalized product replaces row $a_i$ by $a_i+\sigma a_{1-i}$ for an effective $\sigma\in\{+1,-1\}$. Endpoint signs absorb the final gauges. For a schedule starting from the original E31 rows let $A$ be the resulting matrix, and let $B$ be the signed and ordered target matrix. Both are unimodular. The required common basis matrix on the right is therefore $A^{-1}B$. A Euclidean sequence of reversible Nielsen moves lifts it to a free basis. The code verifies its exponent matrix and both compositions with the inverse substitution on the two generators. By the rank-two uniqueness of basis lifts up to simultaneous inner conjugacy, comparing the signed class of the designated source word with a fixed target class is independent of the chosen lift. The abelian schedule normalizes signs at the row level, and the quotient argument continues to allow independently whiskered factors. [CERT E19 basis convention](../notes/E19_TWO_ENDED_BASIS_20261129.md) · [Kassel–Reutenauer, Theorem 3.2 and Corollary 3.3(a), PDF pp. 16–17](https://arxiv.org/pdf/math/0507219#page=16)

## Terminal quotients

For the three free-product images, reduce syllables by adding within each cyclic factor and deleting zero powers. Cyclic reduction repeatedly combines the first and last factors when they coincide. A reduced cyclic word of length at least two can change only by rotation inside its conjugacy class. This follows by cancelling the syllables of the conjugator in succession against the cyclic ends. The length-one cases reduce to conjugacy inside their individual cyclic factors. Taking the minimum over all rotations of the reduced cyclic word and its inverse implements the signed comparison.

| Target held word | Exact projection and relation check | Rejected |
| --- | --- | ---: |
| P4 `XyyyxYYYY` | $BS(3,4)=\langle x,y\mid x^{-1}y^3x=y^4\rangle$. Opposite-turn residues and cyclic stable-letter lengths, with the all-basis checks below. | 256 |
| P4 `XYxxY` | $C_3*C_2$, $x=a, y=ba^{-1}$. With $b=yx$, the held word becomes $b^{-1}x^3b^{-1}$. | 256 |
| AK `xyxYXY` | $C_3*C_2$, $x=a^{-1}b, y=ba^2$. In this convention $xy=a$ and $xyx=yxy=b$. | 256 |
| AK `xxxYYYY` | $C_3*C_4$, $x=a, y=b$. The canonical orders give $a^3b^{-4}=1$. | 256 |

A change of sign on a held word preserves its normal closure and each projection. Both projected target orientations enter the signed conjugacy invariant. In the HNN row I additionally computed the stable-letter signs and both opposite-sign turn residues in every frozen tagged lift, applying cyclic pinches with divisors $3$ for $(-,+)$ and $4$ for $(+,-)$. The numerical invariant allows rotation and inversion. When comparing two cyclically reduced forms with at least one stable letter, the residues are invariant because slides of adjacent subgroup factors change the connecting turn by a multiple of its divisor. [Clay–Forester–Louwsma, Remark 2.6, PDF p. 7](https://math.ou.edu/~forester/papers/sclbs.pdf#page=7)

## All-basis coverage in the P4 first-slot quotient

The literal 66-move E31 ledger, from `(XyyxYYY,YxxyXXX)` to `(XXXXXyxxxYxYXYXYxyy,XXXYxxy)`, replays in full. At move 34 the first relator is `XXyxxxYxYXYXYxyyXXX`. Rotate its final three letters to the front to get the final first relator. The final second relator rotates to the original second relator `YxxyXXX`. Thus the two source words fall under different arguments. [Ordered E31 ledger](../numerics/e31_ordered_classical_ledger.json) · [NSV E04](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E04_WORD_RECONSTRUCTION.md)

For the first source, the move-34 rotation has exponent row $(-2,-1)$. Substitute $x=U, y=U^{-2}V^{-1}$ to obtain
$$
W_{34}=U^{-7}V^{-1}U^3VU^3VUVUVUV^{-1}U^{-2}V^{-1}.
$$
In $BS(3,4)$ abelianization allows only lifts with $V$ of $x$-exponent $\delta=\pm1$, since $W_{34}$ has $V$-exponent $+1$ and the positive target $T=\mathtt{XYxxY}$ has $x$-exponent $+1$. The shear $x\mapsto xy^\ell, y\mapsto y$ is invertible in the quotient and removes the $y$ component of $V$'s row. The resulting basis is represented by $U=y^\epsilon x^k, V=x^\delta$, where $\epsilon=\pm1$, up to common conjugation. The shear sends the target, up to conjugation, to $T_\ell=x^{-1}y^{-1}xy^\ell xy^{-1}$. Its signed cyclic length is three for all $\ell$.

The cyclic $x$ powers in the expansion of $W_{34}$ are six $-k$, then $-\delta,k,k,k+\delta,k,k$, three $k+\delta$, then $-\delta,-k,-k-\delta$. The intervening $y$ powers are $\pm\epsilon$. Thus when $k\ne0,-\delta$, the cyclic length is $11|k|+5|k+\delta|+2>3$. At $k=-\delta$, deletion of zero powers leaves length 13 with both opposite turns of exponent $-\epsilon$. At $k=0,\delta=-1$, the initial opposite turn of exponent $3\epsilon$ has divisor 4 and cannot pinch, leaving length seven. At $k=0,\delta=1$, that turn has divisor 3 and pinches. Cancellation across the cyclic cut then leaves $x^{-1}y^{-\epsilon}xy^\epsilon xy^\epsilon$. In that positive orientation its opposite-turn residues are $(2,1)$ for $\epsilon=1$ and $(1,3)$ for $\epsilon=-1$. The positive target has residues $(2,3)$ for every shear. The case $\delta=1$ compares with the positive target by abelianization. This rules out every first-slot basis image. [NSV E07](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E07_K3_NATIVE_PREFIX.md) · [NSV E10](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E10_COMMON_PARTNER_AND_PREFIX_REPLAY.md)

For the second source, any basis image is a conjugate of a $W_2(U,V)=U^{-1}V^2UV^{-3}$ image, using the generator interchange of $P_1$. To compare with $T$ up to sign the $x$-exponent of $V$ is $\delta=\pm1$. Use the basis $V=x^\delta y^b, U=y^\epsilon V^q$ with the required rows. Conjugation first removes the $V^q$ dependence, and then an appropriate power of $y$ removes $b$ in $BS(3,4)$ because $y^3x=xy^4$. The remaining representative $y^{-\epsilon}x^{2\delta}y^\epsilon x^{-3\delta}$ has unpinched length five, versus three for $T$. This covers the E31 second word and both $P_1$ words in this row. NSV E06 addresses boundary periods. The algebraic dependencies for these two checks are E04/E05 and E07/E10. [NSV E05](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E05_PIVOT_RIGIDITY.md) · [NSV E06](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E06_BOUNDARY_RECONSTRUCTION.md)

## All-basis scope for the native pair

For the three remaining terminal held choices, NSV E01a and E04/E05 use the identity
$$
\operatorname{tr} W_2(A,B)=t+t(t^2-1)(k-2),
qquad
t=\operatorname{tr} B,\quad k=\operatorname{tr}[A,B]
$$
with $A,B\in \mathrm{SL}_2$. Cayley–Hamilton gives the formula, and the elementary Nielsen generators preserve $k$ by carrying the free commutator into its signed class. The inverse of a determinant-one matrix has the same trace. Interchanging $x,y$ covers the other $P_1$ word. At $k=3$ all these images have cube trace. I checked the following witnesses by exact matrix multiplication. Entries are in row-major order. [NSV E01a](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E01_AK_TRACE.md) · [NSV E04](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E04_WORD_RECONSTRUCTION.md) · [NSV E05](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E05_PIVOT_RIGIDITY.md)

| Held | Ring | $A$ | $B$ | Partner trace |
| --- | --- | --- | --- | ---: |
| AK braid | $\mathbb Z$ | $(1,1,0,1)$ | $(1,0,-1,1)$ | 14 |
| AK power | $\mathbb F_7$ | $(0,-1,1,-1)$ | $(0,-1,1,0)$ | 4 |
| P4 second | $\mathbb Z$ | $(0,1,-1,1)$ | $(0,1,-1,2)$ | 14 |

Each held word evaluates to $I$, and $14$ lies strictly between adjacent integral cubes $8,27$. The cubes in $\mathbb F_7$ are $\{0,1,6\}$. The P4 first-slot argument uses the HNN length above, covering the row left open by the earlier trace screen. Together these tests exclude signed conjugacy of either $P_1$ word in every terminal quotient for any common basis. The same proof and the terminal quotient lemma therefore exclude every $P_1$ itinerary with at most two product blocks, or with three product blocks and exactly one product in the middle. In particular, this covers at most three products from $P_1$. Its scope includes arbitrary conjugate-power switches followed by a final terminal block only by the separate NSV E04/E05 induction on power switches. [NSV E01b, holding the first P4 word](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E01_K3_TRACE.md#holding-u) · [NSV E04](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E04_WORD_RECONSTRUCTION.md)

## Receipt and peer comparison

Each target has tagged schedule levels $1,4,16,64$. Testing the eight choices of signed order at the leaves gives 512 comparisons per target. Within a held choice, each original source slot supplies 128 comparisons. The replay used Python 3.10.0, completed in 0.451 seconds, and encountered no cap. The maximum expanded input was 762 symbols, below the 15,000 per-word cap. Eight literal positive controls are obtained by reversing prescribed alternating or single-block paths, then applying a nontrivial common Nielsen change. Signed rotation/conjugation controls preserve the target invariants, and squaring each target partner changes its invariant.

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e35_terminal_replay.py
```

The locked E35 receipt was hashed before reading E34. After aligning the sign enumeration, all 1,024 tags, compared slots, basis matrices and outcomes agree. All 768 signed source and target free-product fingerprints also agree exactly. E35 records P4 maximum expanded/reduced input lengths 352/215, compared with E34's 373/217. The Nielsen representatives are chosen independently and inner conjugation can change those lengths. Both reports give 762/484 for AK. E35 additionally computes an HNN invariant for each first-slot P4 row, where the all-basis argument already suffices. The E31 certificate addresses exactly three products. Longer itineraries, a different exact entrance and stabilization remain separate. The smooth type and marking transport remain open. [Locked E35 receipt](../numerics/e35_terminal_replay_receipt.json) · [E34 receipt read after lock](../numerics/e34_terminal_quotient_receipt.json)
