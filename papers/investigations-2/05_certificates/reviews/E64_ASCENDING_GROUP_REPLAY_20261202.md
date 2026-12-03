# CERT E64 · Native 182 ascending group and residual comparison

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E request designates Sol 6.2/ultra. Actual serving variant and effort are unavailable. Inputs are checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` and the pinned E47 and E51 returns for native tag 182. Evidence consists of explicit word checks and group-theoretic arguments. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E64_ASCENDING_GROUP_REPLAY_20261202.md) · [Executable checker](../numerics/e64_ascending_group_replay.py) · [Locked receipt](../numerics/e64_ascending_group_replay_receipt.json)

The literal native tag 182 group is a strictly ascending extension of a rank-two free group, with perfect time kernel and no time-reversing automorphism. The exact partner comparison is equivalent to shift equivalence of two explicit inner twists on one finite carrier. Lags zero and one are excluded. E64 leaves the finite-lag system for \(L\ge2\) as its explicit residual. Its scope is the mounted group and its two actual oriented partner classes.

## The two presentations

Use \(t=x,\ a=y\), with capital letters denoting inverses in literal words. The exact based \(H\) equals \(gR g^{-1}\), with \(g=\mathtt{yyyXyyyxYYYYXy}\) and \(R=\mathtt{xyXyyyyXyxYXYxYYY}\). Cyclic tightening obtains \(R\) literally in positive orientation, without a cyclic rotation. Name \(p=t^{-1}at,\ q=a,\ b=tat^{-1}\). Then \(R=b q^4p q^{-1}p^{-1}q^{-3}\). Its equation is
\[
 b=W=q^3[p,q]q^{-3},\qquad [p,q]=pqp^{-1}q^{-1}.
\]
Thus
\[
 Q_H=\langle p,q,t\mid tpt^{-1}=q,\ tqt^{-1}=W\rangle,\qquad
 f(p)=q,\quad f(q)=W.
\]

In the forward dictionary, replace outgoing \(a\) by \(q\) in the one-relator presentation and read \(t^{-1}at\) as \(p\) using \(tpt^{-1}=q\). The relation \(R=1\) becomes \(tqt^{-1}W^{-1}=1\). In the reverse dictionary let \(p=t^{-1}at,\ q=a\). The first new defining word reduces freely to the empty word, and the second to \(R\), conjugate to the original \(H\). Both dictionaries compose to the identity on the presented generators by the same relations. The replay checks the free reductions giving the two literal new relators `xpXQ` and `xqXqqqqpQPQQQ`. [Actual E47 mount](../numerics/e47_realized_partners_receipt.json)

The words \(q\) and \(pqp^{-1}\) freely generate their subgroup: substitute each nonzero power of \(pqp^{-1}\) into an alternating reduced product and its two enclosing \(p\)-letters cannot cancel against an intervening nonzero \(q\)-power. Replacing \(pqp^{-1}\) by \([p,q]=(pqp^{-1})q^{-1}\) is reversible. Conjugating both generators by \(q^3\) gives \(q,W\). Thus \(f\) is injective, and its image is exactly \(\langle q,pqp^{-1}\rangle\). The exponent-row matrix \(\bigl(\begin{smallmatrix}0&1\\0&0\end{smallmatrix}\bigr)\) has rank one and square zero. Hence the image is proper and \(f^2(F)\subset[F,F]\).

## Kernel and time orientation

Build the direct limit of the sequence of copies of \(F=F(p,q)\) with injections \(f\). Denote by \(i_n(g)\) the copy of \(g\) at stage \(n\); its relation is \(i_n(g)=i_{n+1}(f(g))\). The stage maps are injective by injectivity of \(f\). The shift \(\sigma:i_n(g)\mapsto i_n(f(g))\) has inverse \(i_n(g)\mapsto i_{n+1}(g)\). The semidirect product of this limit by \(\mathbb Z\), with positive generator acting by \(\sigma\), maps to the displayed presentation by sending \(i_n(g)\) to \(t^{-n}gt^n\) and its positive generator to \(t\). The defining relations supply this homomorphism and the reverse one on \(F,t\). They compose to the identities on the stated generators. This constructs the kernel \(K=\ker(\operatorname{time})\) explicitly, with \(F_n=t^{-n}Ft^n\) strictly increasing and union \(K\).

For any \(i_n(g)\), rewrite it as \(i_{n+2}(f^2(g))\), which lies in \([F_{n+2},F_{n+2}]\). Thus \(K\) is perfect. Its image in a solvable group is perfect and hence trivial; every solvable quotient of \(Q_H\) is cyclic. The time quotient is the abelianization \(\mathbb Z\), so \(K\) is characteristic.

Suppose an automorphism \(\Psi\) reversed time. Then \(g_+=\Psi(t^{-1})\) has time \(+1\), so \(g_+=ct\) for \(c\in K\). Choose \(F_N\) containing \(c\) and the images of both generators of \(F\). Conjugation by \(t\) sends \(F_N\) into \(F_N\), and conjugation by \(c\) preserves \(F_N\). Therefore \(\Psi(F_n)=g_+^n\Psi(F)g_+^{-n}\) lies in \(F_N\) for every \(n\ge0\). This contradicts \(\Psi(K)=K\) and the strict exhaustion. Hence every automorphism preserves time. Since \(U,V\) both have time \(-1\), only the orientation of \(V\), rather than that of its inverse, is possible in a signed match.

## Literal offsets and both shift-equivalence implications

Put \(s=U^{-1}, r=V^{-1}\). For a literal word, at each occurrence of \(a^{\pm1}\) read the current signed exponent \(h\) of \(t\), and replace that letter by \((t^h a t^{-h})^{\pm1}\), leaving the final time power at the right. The checker re-expands these factors in the original free group, before using \(H\). For \(s,r\) the final time is one and the ranges of the recorded heights are \([-2,3]\) and \([-2,0]\), respectively. Choose \(F_1\) with basis \(p_1=t^{-2}at^2,\ q_1=t^{-1}at\). A height \(-2\) contributes \(p_1\), and a height \(h\ge-1\) contributes \(f^{h+1}(q_1)\). The identity \(a_h=f^{h+1}(q_1)\) here follows from the verified relations for conjugation by \(t\) on \(F_1\). The based normal forms of \(s\) and \(c_s t\), or \(r\) and \(c_r t\), agree by this reading. In \(p_1,q_1\) letters the offsets are

~~~text
c_s = qqqpqPQpqPQpqPQpqPqpQQPqpqPQpqPQpQPqqpQPQpqPqpQPQpqPqpQPQpqPqpQPQpqPqpQQPqpQPqpQPQQQ
c_r = qqqqqqqqpQQPqpQPqpQPqpQPQQQ
~~~

Thus \(s=c_s t,\ r=c_r t\) with \(c_s,c_r\in F_1\), and conjugations by \(s,r\) restrict to \(f_s=\operatorname{Ad}(c_s) f\) and \(f_r=\operatorname{Ad}(c_r) f\). For \(M\ge1\), conjugating \(F_M\) by \(s^{-1}\) gives \(t^{-1}c_s^{-1}F_Mc_st=F_{M+1}\); the same holds for \(r^{-1}\). Therefore either choice of stable element realizes the same \(K\) as a direct limit on \(F_1\), with shifts \(\sigma_s,\sigma_r\) and embeddings \(\sigma_s^{-n}(F_1),\sigma_r^{-n}(F_1)\).

If a group automorphism gives the partner match, time preservation and an inner correction make it send \(s\) exactly to \(r\). Its restriction \(\phi\) to \(K\) obeys \(\phi\sigma_s=\sigma_r\phi\). As \(F_1\) is finitely generated, choose \(m,n\ge0\) so \(\sigma_r^m\phi(F_1)\subset F_1\) and \(\sigma_s^n\phi^{-1}(F_1)\subset F_1\). Define \(P,R\) as these two restrictions, and put \(L=m+n\). Then
\[
 P f_s=f_rP,\qquad R f_r=f_sR,\qquad RP=f_s^L,\qquad PR=f_r^L.
\]
Conversely, if the displayed equations hold for endomorphisms \(P,R\) of \(F_1\), they induce maps on the two directed limits by using \(P,R\) at every stage. The compositions are the shifts \(\sigma_s^L,\sigma_r^L\). Therefore the induced \(P\) has exact inverse \(\sigma_s^{-L}\widehat R\). Its equivariance extends it to the two semidirect products by sending \(s\) to \(r\). This yields a group automorphism carrying the requested classes. The proof treats arbitrary finite clearing indices in both directions and applies on every \(F_M\) that contains both offsets.

## Lag zero

For \(L=0\), the maps are inverse automorphisms of \(F_1\). In what follows write \(p,q\) for its basis. The exponent matrix of \(P\) commutes with that of \(f\), since the inner twists disappear in abelianization. Thus the exponent rows are \((\eta,k),(0,\eta)\) with \(\eta=\pm1\). Use \(P_0(p)=p^\eta q^k,\ P_0(q)=q^\eta\) as the representative; inversions and twists make it an automorphism. By the rank-two uniqueness of basis lifts up to an inner automorphism, these give every candidate modulo inner. The first-image condition requires \(q^\eta W^k\) conjugate to \(q^\eta\), equivalently \(q^\eta[p,q]^k\) conjugate to \(q^\eta\). Its cyclic length is one at \(k=0\); for \(k\ne0\) it is \(4|k|-3\) when the signs of \(k,\eta\) agree and \(4|k|+1\) otherwise. This follows by cancelling the initial and final \(q\)-letters and then the adjacent \(p\)-letters in the agreeing case, allowing the \(q\)-cancellation to occur linearly for \(k<0\). The ten bounded shear controls in the receipt verify both signs and the exceptional lengths. Consequently \(k=0\) or \(k=\eta\). [Kassel–Reutenauer, Theorem 3.2 and Corollary 3.3(a), PDF pp. 16–17](https://arxiv.org/pdf/math/0507219#page=16)

| \((\eta,k)\) | \((P_0 f)(p)\) | \((fP_0)(p)\) | Check on both images |
| --- | --- | --- | --- |
| \((1,0)\) | \(q\) | \(q\) | Both maps equal \(f\). |
| \((1,1)\) | \(q\) | \(qW\) | The common conjugator required by the first image cannot centralize the equal second images \(W\). |
| \((-1,0)\) | \(q^{-1}\) | \(q^{-1}\) | The \(q\)-images have different oriented cyclic classes. |
| \((-1,-1)\) | \(q^{-1}\) | \(\mathtt{qqqpQPQQQ}\) | The \(q\)-images again have different oriented cyclic classes. |

The second images of the two negative choices have least oriented cyclic spellings `PQpq` and `PqpQ`, independently of the negative shear choice. For the positive nonzero shear, \(qW=h_0qh_0^{-1}\) with \(h_0=q^4p\). A common conjugator from \(fP_0\) to \(P_0f\) must then have the form \(q^\ell h_0^{-1}\), with \(p\)-exponent \(-1\), while on the \(q\)-image it must commute with \(W\). In a free group's Cayley tree, a commuting element preserves the translation axis of the other element and acts there by a translation. This action of the centralizer is injective because the action on vertices is free, so the centralizer is cyclic. Here \(W\) is no proper power, since its cyclic core has one occurrence of each of \(p,P,q,Q\). Thus its centralizer is \(\langle W\rangle\), whose \(p\)-exponent vanishes. The common conjugator cannot exist.

The remaining outer lift \(P_0=\mathrm{id}\) extends to the literal identity automorphism on \(p_1,q_1,t\), with itself as inverse. For its unrestricted inner correction \(P=\operatorname{Ad}(g)\), equality \(P f_s=f_rP\) forces \(g c_s=c_r f(g)\). Indeed the two inner conjugators must agree because the centralizer of the nonabelian image of \(f\) is trivial. Then \(g s g^{-1}=r\) in \(Q_H\). The earlier \(p=5\) pair was independently re-evaluated on the exact literal words, with \(X=(0,4,1,1)\), \(Y=(0,4,1,3)\) row-major. It gives \(H=I,\ U=(3,2,1,1),\ V=(0,2,2,1)\), with traces \(4,1\). Hence no such conjugacy and no lag-zero correction exists. [Prior matrix](../numerics/e51_held_mount_receipt.json)

## Lag one and remaining scope

For a rank-two overgroup \(J\) of \(f(F)=\langle q,pqp^{-1}\rangle\) in \(F(p,q)\), form the covering of the two-rose with vertices right cosets \(Jw\), labeled edges \(Jw\to Jw p\) and \(Jw\to Jw q\), and loops read from the base coset. Its based loops represent exactly \(J\). The base has a \(q\)-loop and the endpoint of its \(p\)-edge also has a \(q\)-loop. If those vertices coincide, \(p,q\in J\) and \(J=F\). If distinct, extend the connecting edge to a spanning tree. Each \(q\)-loop is a non-tree edge. Tree reduction gives one free basis element for every non-tree edge. Rank two therefore supplies just these two, with based words \(q,pqp^{-1}\). This gives \(J=f(F)\). Undoing the inner twist by \(c_r\) gives the same alternatives for a rank-two overgroup of \(f_r(F)\) in any of the finite carriers.

A lag-one pair satisfies \(RP=f_s,\ PR=f_r\), so \(P\) is injective and \(f_r(F)\subseteq P(F)\subseteq F\). If \(P(F)=F\), then \(P\) itself is a lag-zero conjugating isomorphism. If \(P(F)=f_r(F)\), write \(P=f_r P_0\) with \(P_0\) an automorphism. The equation \(P f_s=f_r P\) and injectivity of \(f_r\) now give \(P_0 f_s=f_rP_0\). Conversely a conjugating automorphism \(P_0\) gives a lag-one pair by \(R=P_0^{-1} f_r\). Thus lag one collapses exactly to lag zero on these carriers and is excluded. This overgroup proof uses the single image \(f_r(F)\). [SPB lag-one analytic addendum](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/research-progress/handoffs/REQUEST_SPB_E17_E18_LAG_ONE_20261202.md)

E64's residual is the existence of \(P,R\) satisfying the four stated equations for the displayed \(c_s,c_r\) on \(F_1\) at some finite \(L\ge2\). A solution yields an abstract automorphism carrying the partner classes. A diffeomorphism of the chosen partial pieces matching the attaching circles would have to induce such a map; abstract existence alone gives no smooth realization. [Mounted partial-piece identification](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/reviews/E16_PARTIAL_HANDLE_REPLAY_20261202.md)

The independent checker used 63 word operations, maximum raw size 1,120 symbols and one earlier matrix evaluation. The locked E64 receipt SHA-256 is `feaf74c36043e990e2744a9ebcd84c1f4d87d74b14d2636a025be8b508fbda84`. Its subsequent comparison with E63 agrees on the literal relator and conjugator, carrier, both offset words, finite height images, both twisted maps, all ten controls and the four exact candidate image pairs. [E63 producer receipt read after lock](../numerics/e63_native_ascending_receipt.json)

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e64_ascending_group_replay.py
~~~
