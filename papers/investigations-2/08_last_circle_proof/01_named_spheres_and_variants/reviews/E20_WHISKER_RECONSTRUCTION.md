# NSV-E20 · Independent reconstruction of the whiskered middle word

29 November 2026 (UTC), prepared for Edward B. Baker III with OpenAI Codex assistance. This is the bounded E20 review on `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8` and the frozen R11–R12 inputs. The dispatch designates GPT-6.2 Sol at ultra effort. Actual serving settings were unavailable. Shared inputs were the equations of B06, the ordered E23 suffix, the rank-two normalization method and the reported finite assignments. I used separate free-word and finite-group interpreters. [R11 request](../research-progress/handoffs/REQUEST_R10_R11_20261129.md) · [R12 request](../research-progress/handoffs/REQUEST_R12_AND_REPLAY_20261129.md)

The two based outer blocks and the $K_3$ suffix replay. For $g=y,d=1$, the two middle partners have distinct traces in $\mathrm{SL}_2(\mathbf F_5)$, and the full signed cyclic-class stabilizer of the held word is $\operatorname{Inn}(F_2)$. This excludes the specified middle block even with relative basis changes preserving that signed class. In the fixed-basis $g=y^j,d=1$ family, the E22 tests exclude 18,170 of the 18,810 residue classes. Every metabelian image identifies the actual partners by conjugacy, for all $g,d$ in B06.

## The actual based words and outer moves

Write $X=x^{-1},Y=y^{-1}$, and use the ordered source $(r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})$, target $(h,t)=(\mathtt{XyyyxYYYY},\mathtt{yXXyx})$, and literal $K_3=(h,t^{-1})$. Write ${}^q f=qfq^{-1}$. The product

\[
L=r^{-1}h\,{}^y(r^{-1})\,{}^yh\,{}^{y^2}(r^{-1})
\]

freely reduces to $y$. Its $h$ factors give $v=\mathtt{XyyyxYYYXyyyxYYYYY}$, and its $r$ factors give $z=\mathtt{yyyXYYxyyyyXYYxyyyyXYYxYY}$. Set $A(q)=q^{-1}x^2qx^{-2}$, $T(q)=qx^{-2}qx$, and $B(q)=qT(q)q^{-1}$. The frozen B06 formula at $g=y,d=1$ reduces to $A(v)B(z)$, with exponent row $(-1,6)$. Direct free reduction gives the following 137-letter based word.

```text
yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYxyyXyyxYYYYXyyxYYYYXyyxYYY
```

The literal word has SHA-256 `febe0f6a45cee275474d68d507cbd7c72fe27f44730f7706cac27ba7cd757df6` without a terminal newline. Three end pairs cancel cyclically, leaving length 131. The old unwhiskered word $w_0=A(v)T(z)$ has cyclic length 91. Both counts use the original basis. [B06 construction](../notes/B06_THREE_BLOCK_REDUCTION.md) · [E08 unwhiskered construction](../notes/E08_COMMON_PARTNER.md)

The outer paths can be expanded using just the raw templates $Q_r=A(L)B(z)$ and $Q_h=A(v)B(L)$ and the following deletion rule. If the current partner is $P\,{}^q p^e D$ and $p$ is the based held relator, right multiply the partner by ${}^{D^{-1}q}p^{-e}$. This yields $PD$. To perform the multiplication, orient the held $p$ to sign $-e$, conjugate by the freely reduced $D^{-1}q$ one letter at a time, right multiply, then undo those conjugations and the orientation. The held word is thereby restored after every deletion. Use a reversal of a deletion path for the corresponding insertions.

| Raw template | Delete these signed factors | Resulting partner |
| --- | --- | --- |
| $Q_r$ | The twelve $r$ factors in $B(z)$ | $A(L)x^{-1}=s$ |
| $Q_r$ | The six $r$ factors in $A(L)$ | $A(v)B(z)$ |
| $Q_h$ | The eight $h$ factors in $B(L)$ | $A(v)B(z)$ |
| $Q_h$ | The four $h$ factors in $A(v)$ | ${}^y t=\mathtt{yyXXyxY}$ |

I expanded the two paths by deleting the indicated factors from left to right. In reversing a multiplication I inserted the auxiliary inversions of the held slot. Each expanded state was checked by a stack reducer for free words. The final two right-leg operations conjugate the second slot by $Y$ and invert it, yielding the precise $K_3$ pair. I also independently read the original 47-move suffix and verified every recorded based pair through the exact ordered AK(3) pair. [Original suffix receipt, SHA-256 `a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41`](../../../05_certificates/numerics/e23_k3_control_receipt.json)

| Independently expanded block | Letter conjugations | Inversions | Right products | Maximum total / single length |
| --- | ---: | ---: | ---: | ---: |
| $(r,s)\to(r,A(v)B(z))$ | 2,440 | 36 | 18 | 350 / 223 |
| $(h,A(v)B(z))\to(h,t^{-1})$ | 369 | 33 | 12 | 154 / 137 |
| $K_3\to(\mathtt{xyxYXY},\mathtt{xxxYYYY})$ | 37 | 5 | 5 | 23 / 14 |

I used the same reducer to replay every ordered pair of both supplied E16 ledgers. Their canonical JSON hashes agree with the two reported hashes. The producer reverses the signed deletions before expanding inversions and conjugations, obtaining 24 and 9 inversions in the native and target blocks, respectively. The conjugation and product counts, maxima and endpoints agree with the independent expansions. [E16 ledgers and hashes](../notes/E16_Y_WHISKER.md)

## Signed cyclic stabilizer and the $g=y$ quotient

Normalize by $x\mapsto ab^6, y\mapsto b$, with inverse $a\mapsto xy^{-6}, b\mapsto y$. The cyclic word $W$ in this basis has row $(-1,0)$. A signed-class stabilizer must therefore have rows $(\epsilon,0),(k,\delta)$, with $\epsilon,\delta\in\{1,-1\}$ and $k\in\mathbb Z$. Use $a\mapsto a^\epsilon, b\mapsto a^kb^\delta$. This is a free automorphism for each row pair. The rank-two Nielsen kernel theorem says that two automorphisms with the same abelianization matrix differ by an inner automorphism, so one lift per matrix suffices for a cyclic-class comparison. [Kassel–Reutenauer, arXiv:math/0507219v1, proof of Proposition 1.12, PDF p. 11](https://arxiv.org/pdf/math/0507219#page=11)

Around the cyclic $b$-letters, a gap $b^\lambda a^p b^\mu$ has new $a$-exponent $\epsilon p+k(\lambda+\mu)/2$. At a gap with opposite signs, $p\ne0$ by cyclic reduction. A zero new exponent can only adjoin two equal signs. Thus all 120 $b$-letters survive, and the exact cyclic length of the lift is

\[
146+83|k|+9|k+\epsilon|+2|k-\epsilon|.
\]

The constant combines 120 $b$-letters and 26 $a$-letters in opposite-sign gaps. The same-sign gaps have $\lambda p=0,1,-1$ respectively 83, 9, and 2 times. The original length is 157, and the reverse triangle inequality bounds the excess below by $72|k|$. Also a same-sign zero gap forces $|k|\le 37$ by the total $a$-length, so I independently reduced all 300 lifts in this finite bound and checked the length formula. Only the four sign lifts at $k=0$ preserve the length. Of these, direct signed cyclic-rotation comparison retains only $(\epsilon,\delta,k)=(1,1,0)$. The counts of $(\lambda,p,\mu)=(+,0,+),(-,0,-)$ are $43,40$. This rules out flipping $b$ alone relative to $W$ and flipping $a$ alone relative to $W^{-1}$. Inverting both letters would require $W$ to be a rotation of its reversal, which swaps the counts $10,4$ for $(-,1,+),(+,1,-)$. The stabilizer in the original free group is therefore exactly $\operatorname{Inn}(F_2)$. [Normalized-row method](E14_FIRST_SURVIVOR_REPLAY.md)

The same $b$-letter count separates this word from the old commutator family $w_0[r,h]^k$, even allowing signed cyclic classes and free-basis changes. All these words have the same normalized row and the corresponding lifts preserve the $b$-letter count by the gap argument. In both signs, the normalized commutator has cyclic core of $b$-length 14. At its first attachment to the normalized $w_0$ the $b$-length after cyclic reduction is 110. To check that it increases by 14 at every further power, write the normalized signed commutator as $p C p^{-1}$, with $C$ cyclically reduced. Freely reduce the product of the normalized $w_0$ with $p$. For both signs the joins of this reduced prefix, $C$, and $p^{-1}$ are reduced. The only cyclic deletion is one $b^{-1}/b$ pair at the exterior ends, independent of the number of copies of $C$. This gives $b$-length 92 at $k=0$ and $110+14(|k|-1)$ otherwise, never 120. [Original commutator family](../notes/E09_COMMUTATOR_FAMILY.md)

Over $\mathbf F_5$ the given $x=(0,4,1,4),y=(0,2,2,2)$, written row-major, have determinant one. Direct multiplication gives

| Word | Value over $\mathbf F_5$ |
| --- | --- |
| $r$ | $(0,4,1,3)$ |
| $h$ | $(3,4,3,1)$ |
| $z$ | $(0,3,3,1)$ |
| $A(v)$ | $(4,1,4,0)$ |
| $T(z)$ | $(1,3,4,3)$ |
| $B(z)$ | $(0,4,1,4)$ |
| $w_1=A(v)B(z)$ | $I$ |
| $w_0=A(v)T(z)$ | $(3,0,4,2)$ |

The traces of $r,h$ are $3,4$. Conjugation and inversion preserve trace in $\mathrm{SL}_2$, giving the fixed-basis obstruction in $F/\langle\!\langle w_1\rangle\!\rangle$. If basis changes occur during the designated middle block, end to end they must stabilize the signed class of $w_1$. Their composite is inner by the gap check, so the obstruction persists. The $w_0$ matrix value checks dependence on the new held word. Conversely the two earlier witnesses still kill their original relators and send $w_1$ to $(7,6,6,10)$ over $\mathbf F_{11}$ and $(2,25,11,22)$ over $\mathbf F_{29}$, respectively. [Earlier witnesses](E14_FIRST_SURVIVOR_REPLAY.md)

## Metabelian images for the entire B06 parameter set

Let $u=w_gd$, $d\in N_r\cap N_h$, and let $H$ be the image of any homomorphism from $F/\langle\!\langle u\rangle\!\rangle$. The $x$-exponent of $u$ is $-1$ because that of $w_g$ is $-1$, and any element of $N_r$ has $x$-exponent zero. For its actual $y$-exponent $e$, the abelianization of the quotient is $\mathbb Z^2/\langle(-1,e)\rangle\cong\mathbb Z$ generated by $[y]$. Both partners have image $-[y]$. The induced map on abelianizations to that of $H$ is onto. Thus $H_{\mathrm{ab}}$ is cyclic, possibly finite or trivial, generated by the common class of the images of $r,h$.

Suppose $H$ is metabelian, and write $D=[H,H]$, using $r,h$ also for their images. The group $D$ is abelian, and $H$ is generated by $D$ and $r$. The map $a\mapsto ara^{-1}r^{-1}$ is a homomorphism $D\to D$, since $D$ is abelian and $r$ normalizes it. Its image $J$ is normal in $H$ because $D$ centralizes it and conjugation by $r$ preserves it. In $H/J$ the image of $r$ commutes with that of $D$, so $H/J$ is abelian. It follows that $D\subseteq J\subseteq D$. Since $hr^{-1}\in D=J$, some $a\in D$ satisfies $h=ara^{-1}$. The argument applies to infinite and finite cyclic abelianizations. In the trivial case $H=D$ is abelian and hence trivial. This obstruction to the use of metabelian images holds for arbitrary $g,d$ in the fixed-basis B06 criterion.

## Fixed-basis family and exact E22 coverage

For $g=y^j,d=1$, substitute into B06 before reducing. The actual word is $w_j=A(v)z^jT(z)z^{-j}$ for every integer $j$. In any given finite assignment put $M_0=T(z)$ and $M_{n+1}=zM_nz^{-1}$. If its first return to $M_0$ is $d>0$, the condition $\rho(w_j)=I$ holds exactly when $M_{j\bmod d}=A(v)^{-1}$. There is at most one such index per actual orbit. The recurrence is a bijection and the same formula applies to negative $j$. I independently evaluated the literal positive and negative words, checked exact orbit periods, and checked separation by traces or cycle types for the following reported direct assignments. Permutations are zero-based image lists, composed by $(P Q)(i)=P(Q(i))\$.

| Class | Group | $x$ | $y$ | Partner traces or cycle types |
| --- | --- | --- | --- | --- |
| $0\bmod3$ | $\mathrm{SL}_2(\mathbf F_{17})$ | $(0,16,1,11)$ | $(0,4,4,5)$ | $11,7$ |
| $1\bmod3$ | $\mathrm{SL}_2(\mathbf F_5)$ | $(0,4,1,4)$ | $(0,2,2,2)$ | $3,4$ |
| $1\bmod5$ | $S_6$ | $(0,2,3,4,5,1)$ | $(1,0,4,5,3,2)$ | $(1,5),(2,4)$ |
| $2\bmod6$ | $\mathrm{SL}_2(\mathbf F_{13})$ | $(0,12,1,4)$ | $(1,3,6,6)$ | $10,5$ |
| $2\bmod9$ | $\mathrm{SL}_2(\mathbf F_{17})$ | $(0,16,1,5)$ | $(1,9,0,1)$ | $12,5$ |
| $5\bmod9$ | $\mathrm{SL}_2(\mathbf F_{17})$ | $(0,16,1,9)$ | $(1,1,12,13)$ | $6,9$ |
| $0\bmod11$ | $\mathrm{SL}_2(\mathbf F_{11})$ | $(0,10,1,10)$ | $(0,5,2,2)$ | $4,6$ |
| $4\bmod19$ | $\mathrm{SL}_2(\mathbf F_{19})$ | $(0,18,1,11)$ | $(1,10,7,14)$ | $2,4$ |
| $10\bmod19$ | $\mathrm{SL}_2(\mathbf F_{19})$ | $(0,18,1,12)$ | $(0,8,7,14)$ | $5,16$ |
| $18\bmod19$ | $\mathrm{SL}_2(\mathbf F_{19})$ | $(0,18,1,4)$ | $(0,6,3,5)$ | $14,3$ |

The three additional E22 assignments give redundant classes. I obtained exact period nine for each and evaluated the literal words at $j=a$ and $j=a-9$.

| Class | Field | $x$ | $y$ | Partner traces |
| --- | --- | --- | --- | --- |
| $1\bmod9$ | $\mathbf F_{17}$ | $(0,16,1,2)$ | $(1,3,4,13)$ | $0,1$ |
| $4\bmod9$ | $\mathbf F_{19}$ | $(0,18,1,15)$ | $(0,9,2,6)$ | $11,5$ |
| $7\bmod9$ | $\mathbf F_{17}$ | $(0,16,1,10)$ | $(0,8,2,11)$ | $7,11$ |

I independently enumerated the full stated trace and cycle-type tests. A scalar matrix $x$ gives identical partners. A nonscalar determinant-one $x$ is conjugate in $\mathrm{GL}_2$ to the companion matrix $(0,-1,1,\operatorname{tr}x)$, as seen by taking a cyclic vector and its image as a basis. For each of the $p$ companions I looped over every determinant-one $y$. For $S_n$ I chose the first lexicographic $x$ in each cycle type and every $y\in S_n$. These conjugations preserve the evaluation of the relator at the identity and the compared invariants. The counts below are before and after the distinct-invariant check, and the classes use the first return of the actual $T$ orbit.

| Group | Assignments | Unequal partner invariants | Classes covered |
| --- | ---: | ---: | --- |
| $\mathrm{SL}_2(\mathbf F_2)$ | 12 | 0 | — |
| $\mathrm{SL}_2(\mathbf F_3)$ | 72 | 0 | — |
| $\mathrm{SL}_2(\mathbf F_5)$ | 600 | 208 | $1\bmod3$ |
| $\mathrm{SL}_2(\mathbf F_7)$ | 2,352 | 1,176 | — |
| $\mathrm{SL}_2(\mathbf F_{11})$ | 14,520 | 7,400 | $0\bmod11,1\bmod3$ |
| $\mathrm{SL}_2(\mathbf F_{13})$ | 28,392 | 16,176 | $2\bmod6$ |
| $\mathrm{SL}_2(\mathbf F_{17})$ | 83,232 | 64,960 | $0\bmod3,\{1,2,5,7\}\bmod9$ |
| $\mathrm{SL}_2(\mathbf F_{19})$ | 129,960 | 104,184 | $1\bmod3,\{4,7\}\bmod9,\{4,10,18\}\bmod19$ |
| $S_2$ | 4 | 0 | — |
| $S_3$ | 18 | 0 | — |
| $S_4$ | 120 | 14 | — |
| $S_5$ | 840 | 186 | $1\bmod3,2\bmod6$ |
| $S_6$ | 7,920 | 2,806 | $1\bmod3,1\bmod5,2\bmod6$ |

For the equal-trace check, I independently computed the conjugacy classes of each full $\mathrm{SL}_2(\mathbf F_p)$ by acting on class representatives by all determinant-one conjugators, then identified each class with its inverse class for the signed comparison. Simultaneous conjugation by $\mathrm{GL}_2$ preserves these classes up to the induced automorphism. There were 528 tested companion pairs with equal traces but distinct signed classes. Each $T$ orbit missed $A(v)^{-1}$, so the full signed-conjugacy check adds zero residue classes. Cycle type already classifies signed conjugacy in each full $S_n$. [E22 computation and limits](../notes/E22_INTEGER_WHISKERS.md)

The classes $1,4,7\bmod9$ are already contained in $1\bmod3$. Removing the witnessed classes modulo $3,6,9$ leaves only $17\bmod18$. The full complement requires simultaneously

\[
j\equiv17\pmod{18},\qquad j\not\equiv1\pmod5,\qquad j\not\equiv0\pmod{11},\qquad j\bmod19\notin\{4,10,18\}.
\]

These moduli are coprime and give $1\cdot4\cdot10\cdot16=640$ survivors per period $18{,}810$. I checked this complement against the union by direct enumeration of a full period. The nearest survivors to zero are $17$ and $-37$ on the positive and negative sides respectively. The family exclusion is in the fixed basis, and the complement records the full signed-conjugacy tests in the displayed groups. The signed stabilizer extends the individual $j=1$ exclusion to the indicated relative basis changes. Other lifts in $N_r\cap N_h$, general relative whiskers, and smooth recognition of the native minus sphere remain open.
