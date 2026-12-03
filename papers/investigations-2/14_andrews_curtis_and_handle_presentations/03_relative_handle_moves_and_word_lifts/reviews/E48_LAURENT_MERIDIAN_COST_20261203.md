# SP4-ACM E48 · Sharp Laurent bound for the diagnostic sphere

3 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Fixed B19 algebraic replay on checkout
`d96eb2cada5f84fe0240747e5ba058eeb87f45c5`. The frozen request names
GPT-6.2 Sol/ultra for separate readers. The serving variant, effective effort
and tier are unavailable in this reader’s runtime. Use the oriented native
four-level with the E25 first zero-winding primary and the declared B19
based marking. The geometric premises are the diagnostic drill and its
basings in E47. [Frozen B19](../research-progress/handoffs/REQUEST_E43_NATIVE_CAP_TRANSPORT_20261203.md) · [E25 stem and cap placements](E25_SPLIT_CLUSTER_SECONDARY_20261203.md)

**Result.** The minimum of \(\|A\|_1\) over finite integral Laurent
polynomials with \(A(3/2)=18\) is \(4\). The unique minimizer is
\(-t^2+t^4+2t^5\), and it comes from an actual four-\(x\)-letter lift of
\(x^{18}\) to the marked free group. Four is a universal lower bound on
the number of diagnostic relator cells and, conditional on the B19
geometric identification, on transverse diagnostic piercings. Every
four-letter lift requires at least six relator cells for its secondary
loop. The algebraic calculation leaves geometric attainment and the
retained-core count open.

## The signed height polynomial

Use \(F=F(x,y)\), \(h(x)=0\), \(h(y)=1\), \(N=\ker h\),
and \(x_j=y^jxy^{-j}\). Reading each \(x^{\pm1}\) at its current
\(y\)-height writes any height-zero word in the free generators \(x_j\).
Indeed, a reduced word in these generators can first be grouped into
nonzero powers at distinct consecutive heights. Its expansion in \(F\)
has a nonzero intervening \(y\)-power between each two consecutive
\(x\)-powers, so it survives free reduction. Thus the abelianization
\(P\) of \(N\) is the additive group of \(\mathbb Z[t,t^{-1}]\) with
\(P(x_j)=t^j\). Conjugation \(\tau\) by \(y\) multiplies \(P\) by \(t\).

Put \(r=yx^2y^{-1}x^{-3}\), \(r_j=x_{j+1}^2x_j^{-3}\).
The native second relator \(\mathtt{XyxxYXX}\) rotates to \(r\) by
conjugation by \(x\). Changing that relator’s orientation changes all
cell signs together. Let \(a\in F\) be any true lift of \(x^{18}\) in
\(Q=\langle x,y\mid r\rangle\) and set \(A=P(a)\). The height descends
to \(Q\), so \(a\in N\). The affine action \(x(z)=z+1\),
\(y(z)=3z/2\) respects \(r\). An \(x^{\pm1}\) at height \(j\) contributes
\(\pm(3/2)^j\) to the resulting translation. It follows that
\(A(3/2)=18\) for every such lift, regardless of its expression.
[Native relator rotation](../../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E22_RECIPROCAL.md)

With \([a,y]=aya^{-1}y^{-1}\), the first secondary loop in B19 is
\[
w=a^{-1}[a,y]^{-2}
  =a^{-1}\tau(a)a^{-1}\tau(a)a^{-1}.
\]
It vanishes in \(Q\) because \(yx^{18}y^{-1}=x^{27}\).
The height polynomial is \(P(w)=(2t-3)A\). Each factor
\(g r^\varepsilon g^{-1}\) in a spelling of \(w\) contributes
\(\varepsilon t^{h(g)}(2t-3)\). Cancelling \(2t-3\) in the Laurent
polynomial ring shows that the signed counts of factors at height \(j\)
must be the coefficients \(c_j\) of \(A\). For \(k\) factors this gives
\[
k\geq \sum_j |c_j|,\qquad
k-\sum_j|c_j|\in 2\mathbb Z.
\]
The two direct controls are \(A=18\) for \(a=x^{18}\) and \(A=8t^2\)
for \(a=y^2x^8y^{-2}\). Their secondary polynomials are
\(36t-54\) and \(16t^3-24t^2\), respectively. For a pure lift
\(a=x_j^m\) with even \(m>0\), each of the two occurrences of
\(\tau(a)=x_{j+1}^m\) in \(w\) can be replaced by \(x_j^{3m/2}\) at
cost \(m/2\) cells, after which the word cancels freely. The two controls
therefore have exact relator areas 18 and 8.

## Minimum over arbitrary finite Laurent support

Two elementary divisibility tests suffice. If
\(B(3/2)\) is integral for \(B\in\mathbb Z[t]\), its constant term is
congruent to \(B(3/2)\) modulo \(3\) in \(\mathbb Z[1/2]\). If the
degree \(d\) is positive, its top coefficient is even. The second test
follows by multiplying by \(2^d\) and reducing modulo \(2\).

Suppose \(A\) has negative bottom degree \(-k\). Then \(t^kA\) is an
ordinary polynomial with value \(18(3/2)^k\), which is zero modulo \(3\)
in \(\mathbb Z[1/2]\). Thus the bottom coefficient is \(3q\). Replace
\(3qt^{-k}\) by \(2qt^{1-k}\), using \(3=2(3/2)\).
This removes the bottom term and decreases the norm by at least
\(|q|\), even when the receiving coefficient has opposite sign.
Repeating removes all negative degrees. Hence any minimum occurs in
\(\mathbb Z[t]\), and a polynomial lower bound then also holds for
every Laurent polynomial.

Now suppose \(\|A\|_1\leq4\). The constant coefficient \(c_0\) is a
multiple of \(3\). It must vanish since any nonzero such coefficient
together with a positive even-magnitude top coefficient costs at
least \(5\), and a constant alone would have value \(18\). Apply the
same argument to \(A/t\), which has value \(12\), to get \(c_1=0\).
In \(A/t^2\) the value is \(8\), so \(c_2\) is one of \(-4,-1,2\).

- \(c_2=-4\) spends the budget and gives the wrong value.
- \(c_2=2\) leaves only room for one term of magnitude \(2\), since the
  top coefficient is even. That would require \((3/2)^d=3\) for
  positive \(d\), impossible by the relatively prime numerator and
  denominator.
- \(c_2=-1\) leaves \((A+t^2)/t^3\) with value \(6\) and norm at
  most \(3\). Its constant term vanishes by the same two divisibility
  tests. After dividing once more by \(t\), the residual value is \(4\)
  and the constant coefficient is \(1\) or \(-2\).
  The latter leaves too little for a positive-degree term with even top
  coefficient. The former leaves a single coefficient \(2\) in degree
  \(1\), since \(4-1=2(3/2)\).

This forces \(A=-t^2+t^4+2t^5\), which has norm \(4\) and evaluates
to \(18\). The strict norm decrease for negative bottom degrees also
proves uniqueness in the Laurent ring.

## Short lifts and the secondary relator area

The four-letter witness is
\[
a_*=x_2^{-1}x_4x_5^2
    =y^2x^{-1}y^2xyx^2y^{-5}.
\]
In \(Q\), \(x_5^2=x_4^3\), \(x_4^4=x_3^6=x_2^9\), and
\(x_2^8=x_1^{12}=x^{18}\). Thus the lift satisfies the based equality.
Every true lift has at least four \(x\)-letters because its coefficient
norm is bounded by its number of \(x\)-letters. At exactly four
letters the orderings that work are \(U B C C,\ U C C B,\ B C C U,\
C C B U\) for \(U=x_2^{-1},\,B=x_4,\,C=x_5\). Here the common height
coordinate is part of the based word. Conjugating all letters by
\(y^{-2}\) changes \(U\) to \(x^{-1}\), \(B\) to \(y^2xy^{-2}\)
and \(C\) to \(y^3xy^{-3}\); the target becomes \(x^8\).
In these coordinates a nonempty proper block from the multiset
\(B,C,C\) reduces to a Britton-reduced word beginning with \(y\) and
ending with \(y^{-1}\). The possibilities are \(B,C,BC,CB,CC\).
For \(CC\) the only pinch gives \(y^2x^3y^{-2}\); for the others
the central short powers fail the pinch divisibilities.
If \(U\) is internal, the join \(y^{-1}x^{-1}y\) is also unpinchable.
If \(U\) is at an end and the positive block is \(CBC\), it is
\(y^3xy^{-1}xyxy^{-3}\), with each potential pinch obstructed by
exponent \(1\). Britton’s lemma therefore excludes those orderings.
The two other positive blocks reduce to \(x^9\).
[McCool–Schupp, pp. 249–250, the \(t\)-reduced word criterion for an HNN extension](https://doi.org/10.1017/S1446788700014300)

For \(a_*\) the secondary word \(w_*\) cannot have area \(4\).
Its signed coefficients force an area-four spelling to have cells
only at heights \(2,4,5\), with signed multiplicities \(-1,1,2\).
Rewriting the conjugators in \(N\) then puts \(w_*\) in the normal
closure of \(r_2,r_4,r_5\) in \(N\). Kill all remaining generators
outside indices \(2,\ldots,6\) to test this in the free product
\[
G=\langle x_2,x_3\mid r_2\rangle *
  \langle x_4,x_5,x_6\mid r_4,r_5\rangle.
\]
Write \(a_*=uv\), \(\tau(a_*)=pq\) in \(G\), where
\(u=x_2^{-1}\), \(v=x_4^4\), \(p=x_3^{-1}\), \(q=x_5^4\).
Then \(w_*=v^{-1}(u^{-1}p)(qv^{-1})(u^{-1}p)(qv^{-1})u^{-1}\).
It is a nonempty reduced alternating word. All its syllables are
nontrivial, as seen by the additive map on each free factor sending
\(x_j\) to \((3/2)^j\). The same two factors give the same reduced
word for \(UCCB\). For the two orders with \(U\) last, the word is
\(u^{-1}(v^{-1}q)(pu^{-1})(v^{-1}q)(pu^{-1})v^{-1}\),
again nonempty and reduced. Thus all four-letter lifts have secondary
area at least six by parity. Among all true lifts the available bounds
on the least secondary area are \(4\leq\min_a\operatorname{Area}_r(w)\leq8\),
using the pure \(x_2^8\) control for the upper bound.

## Geometry and input receipt

For any smooth transverse immersed filling of the B19 boundary whose
outer loop reads \(w\) in the stipulated drilled exterior, excising
one small domain disk at each \(T_x\)-preimage gives a product of
conjugated signed meridians. With the B19 identification of each
meridian as conjugate to \(r^{\pm1}\), the above lower bound applies
even when the whiskers, signs at individual heights, and true lift
vary. An initially filled disk or a short free-group spelling alone
supplies no embedded framed filling at that count. The calculation
charges intersections with \(T_x\) under the diagnostic marking.
A bound on intersections with the retained core \(K\) would require
its own geometric comparison.

Full SHA-256 values for the frozen request and main repository inputs
at inspection follow.

| Input | SHA-256 |
| --- | --- |
| [Frozen B19](../research-progress/handoffs/REQUEST_E43_NATIVE_CAP_TRANSPORT_20261203.md) | `7f1c13335e1c519ff0f6ce5e9bb5601308ee97ea88f60e6d0454a747109e42d3` |
| [E25 physical arrangement](E25_SPLIT_CLUSTER_SECONDARY_20261203.md) | `9b135f623ece1e90b82d547c007f3c3f1d644c50e6c3a01aede3f8adfba029db` |
| [Retained-core framing notes](../notes/RETAINED_CORE_FRAMING_PAIRS_20261203.md) | `2083695ff6e6fc133ebe55f4f302a766d0a70c72ab08846b67bc94a7032007d9` |
| [SHC E22 native word convention](../../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E22_RECIPROCAL.md) | `b2bbc4e42ec0969b5763080f1006c4346416479789e73589e5671f46b8d66c98` |
