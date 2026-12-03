# Why restoring the braid relator costs six products

2 December 2026, New York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra, effort ultra. Bounded readers requested gpt-6.2-sol, effort ultra. Runtime reports the GPT-6 Codex family. Independently served variant, effort and tier are unavailable. Checkout 25a39d80f080d30d889651fe044e2356d4992442. The [opening freeze](../research-progress/handoffs/B02_CONTEST_AND_CERT_REQUEST_20261202.md) preceded the construction and exclusion attempts. Its midpoint in based notation is \(K=H\,{}^a x^e,\ L=x\,{}^b K^f\), with \({}^g u=gug^{-1}\).

In \(F(x,y)\) take \(H=xyxy^{-1}x^{-1}y^{-1}\), \(W=HyH^{-1}y^{-1}\) and \(V=xW^3\). The distance from the ordered pair \((H,x)\) to \((H,V)\) in the same generator basis is **six** when one charges only multiplication of one slot by the other. All auxiliary words range over the entire free group.

## The first and last multiplications

Call the slots \(A,B\) in source order. The [schedule calculation](E02_FOUR_SCHEDULES_20261202.md) shows that the six possible four-product words of labels are \(AAAA,AABB,ABBA,BAAB,BBAA,BBBB\). This follows by acting modulo two on the independent exponent rows. A repeated pair of labels acts trivially, while \(AB\) and \(BA\) act as inverse three-cycles. The same action excludes odd lengths. At length two only \(AA,BB\) survive. Apart from \(ABBA\), all the products in the partner use a signed conjugate of \(H\). The [three-orbit calculation](../manuscript/area.tex) gives the exact held cost six, so these paths are too short. This lower bound allows every final conjugator and both possible signs of the partner.

For \(ABBA\), the four surviving signed schedules have chronological multipliers \((e,f,-f,-e)\). The normalized two equations for the common intermediate word are in [E01](E01_POSITIVE_MIDPOINT_20261202.md). The outer equation alone reads

\[
 H z = {}^q H\,v,\qquad z={}^a x^e,\qquad v={}^t V^e .
\]

Solving for \(v\) gives an ordered factorization with two signed conjugates of \(H\),

\[
 v={}^q H^{-1}\,H z
   =z\,{}^{z^{-1}q}H^{-1}\,{}^{z^{-1}}H.
\]

Choose \(z\) for the partner, multiply by these two factors, then rebase and orient \(v\) to \(V\). This would give \(d_H(x,V)\le2\), contradicting six. In particular the equations have no simultaneous solution for any of the signs or conjugators. The argument only needs the first slot's return. Its middle multiplications can have arbitrarily long words.

The same identity has a geometric description in the graph of signed conjugacy classes. For any based product \(k=hu\), a right multiplication of \(u\) by \(h\) produces \(uh=h^{-1}kh\). Thus a multiplication in the returning slot yields a one-product path from the partner class to the new class with the old returning word held. Reading the final multiplication backwards yields another such path. They join through the signed class of the unchanged middle word. If the path also has \(r,t\) partner products outside these two changes of the returning slot, the held cost is at most \(r+2+t\). The [manuscript](../manuscript/relator_area_and_handle_presentations.tex) gives the general lemma and its mod-two consequence. [Full non-author replay](../reviews/E03_SIX_PRODUCTS_REPLAY_20261202.md) · [Independent signed factor derivation](../reviews/E05_OUTER_EDGE_AND_TWO_RETURNS_20261202.md)

## Literal six-product path and its inverse

Put \(X=x^{-1},Y=y^{-1}, P=xyxYX\) and \(N=yH^{-1}Y\). Then \(H=PY\), \(H^{-1}=yP^{-1}\), \(N=yyP^{-1}Y\) and \(W=HN=P y P^{-1}Y\) after free cancellation. Each table row restores the literal first word after using it as multiplier. The listed sign and conjugator act on \(H\).

| Products completed | Sign, conjugator | Ordered freely reduced pair |
| ---: | --- | --- |
| 0 | — | \((H,x)\) |
| 1 | \(+,1\) | \((H,xH)\) |
| 2 | \(-,y\) | \((H,xW)\) |
| 3 | \(+,1\) | \((H,xWH)\) |
| 4 | \(-,y\) | \((H,xW^2)\) |
| 5 | \(+,1\) | \((H,xW^2H)\) |
| 6 | \(-,y\) | \((H,xW^3)\) |

At each even row the elementary operations are inversion of \(H\), conjugation by \(y\), one right product in the second slot, conjugation of the first slot by \(Y\), then inversion to restore \(H\). The only cancellation in \(HN=(PY)(yyP^{-1}Y)\) is \(Yy\); the surviving junctions in \(xW^j\) and \(xW^jH\) are reduced. In reverse order use \(N^{-1}=yHy^{-1}\) and \(H^{-1}\) three times. For \(j=2,1,0\) this takes the pair from \((H,xW^{j+1})\) through \((H,xW^jH)\) to \((H,xW^j)\). In \(W N^{-1}=P y P^{-1}Y y P YY\), cancellation of \(Yy,P^{-1}P,yY\) leaves \(PY=H\); the second reverse product cancels \(HH^{-1}\). The original ordered pair is recovered literally.

## The two exploratory tests

The candidate \((Hx,xHx)\) already fails at its second partner multiplication by the fixed-\(Hx\) quotient test in E01. This tests a genuine proposed construction. Separately, the [CERT return](../research-progress/handoffs/FROM_CERT_C1_SURFACE_20261202.md) exhausted genus zero and reached its ten-million-node cap during genus one. That surface question retains only the middle equation. The outer equation above decides the product count without resolving that auxiliary genus.
