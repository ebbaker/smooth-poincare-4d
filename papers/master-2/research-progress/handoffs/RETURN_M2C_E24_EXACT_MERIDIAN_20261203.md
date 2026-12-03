# M2C E24 · Exact-meridian basings and the spectator factorization

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, checkout `40e0744a5bc6` and its working tree. Runtime identifies the GPT-6 family. Exact serving model and realized effort are unavailable. Use the marked positive #75 attachments in their oriented smooth regular three-sphere and the E21 high basings on the incoming edges of `70.0` and `141.1`. The full dotted exterior has the free basis \((u,a,q)=(x_{19},x_{29},x_4)\). The distinct rim mark on `77.2` represents \(x_{38}=qaqa^{-1}q^{-1}\). The input receipt has SHA-256 prefix `35c2c0e3a0d2`. [Frozen R24–R25 and E24](../02_PROGRESS.md#r24--an-unrestricted-based-test-in-the-actual-rank-three-group--before-solving-it) · [E21 presentation](RETURN_M2C_E21_THREE_DOTS_20261203.md) · [Input receipt](../../numerics/m2c_rim/three_dots.json)

## All cyclic cuts

Put \(W(b)=M b L b^{-1}\), where \(M,L\) are the based words for the original trefoil and lower parallel. Seek \(W(b)=g u g^{-1}\), equivalently

\[
M=(g u g^{-1})(b L^{-1}b^{-1}).
\]

The E21 words \(M,L\) are already cyclically reduced, of lengths 37 and 20. Use the Cayley tree in the actual basis. If the axes of the two right-hand factors meet, a vertex on both axes has displacement under their product at most \(1+20\), by the triangle inequality. The translation length 37 of \(M\) forces the axes to be disjoint. Let \(P\) and \(Q\) be the endpoints of the shortest segment on the axis of \(gug^{-1}\) and that of \(b L^{-1} b^{-1}\), and let \(h\) label the segment from \(P\) to \(Q\). Starting at \(P\), the conjugated product reads \(u h\ell h^{-1}\), with \(\ell\) a cyclic rotation of \(L^{-1}\). The bridge direction at either end leaves its axis, so both joints with that axis, including the cyclic joint at \(P\), are reduced. This gives \(37=1+20+2|h|\) and \(|h|=8\). It also puts \(P\) on the translation axis of \(M\).

The axis of the cyclically reduced based word \(M\) passes through the identity. Every vertex on it is a full translate \(M^j\) followed by a proper prefix of \(M\). Thus the word at \(P\) must be a cyclic rotation of \(M\) at a positive \(u\). The pinned \(M\) has three such positions, numbered 23, 28 and 33 from one. Positions 1, 7 and 15 carry \(u^{-1}\). The table checks the eight-letter bridge, the proposed twenty-letter block, and the eight-letter tail. Uppercase letters denote inverses. The rotation column uses a zero-based offset in \(L^{-1}\).

| Cut in \(M\) | \(h\) | Middle block | Tail | Tail equals \(h^{-1}\) | Middle rotation |
| --- | --- | --- | --- | --- | --- |
| 23 | `qqAQuqqA` | `QuqaQQUqaQaQUqaQaqAQ` | `UqaQAqAQ` | No | None |
| 28 | `qqAQuqaQ` | `QUqaQaQUqaQaqAQUqaQA` | `qAQuqqAQ` | No | None |
| 33 | `qaQQUqaQ` | `aQUqaQaqAQUqaQAqAQuq` | `qAQuqqAQ` | Yes | 18 |

## Returning to the physical basings

Let \(p\) be the 32-letter prefix of \(M\) before cut 33, and \(T\) the 18-letter prefix of \(L^{-1}\) before its successful rotation. The table verifies

\[
p^{-1} M p = u h (T^{-1}L^{-1}T) h^{-1},\qquad
p h T^{-1} = b_* = u^{-1}q a q^{-1}a q^{-1}.
\]

In compact spelling \(p=\) `UqaQaQUqaQaqAQUqaQAqAQuqqAQuqqAQ` and \(T=\) `UqaQaqAQUqaQAqAQuq`. Direct free reduction also gives \(M b_* L b_*^{-1}=p u p^{-1}\), whose reduced spelling has length 65. This produces the physical positive meridian conjugacy in the original basing.

For an arbitrary solution the unique cut forces \(P=M^j p\). The axis of \(bL^{-1}b^{-1}\) places \(Q=b L^{-m} T\) for some integer \(m\), since the rotation offset is unique. The bridge relation \(Q=P h\) gives every possibility

\[
b=M^j b_* L^m,\qquad j,m\in\mathbb Z.
\]

Conversely, for any such \(j,m\), \(W(b)=M^j(p u p^{-1})M^{-j}\). The full conjugator family is \(g=M^j p u^k\) for all integers \(k\). The centralizers of \(u,L,M\) are their respective cyclic subgroups. A centralizer acts on its translation axis by translations, and this action is faithful because a vertex stabilizer is trivial. Each element is root-free since \(u\) and \(L\) have \(u\)-exponent \(+1\) and \(M\) has \(a\)-exponent \(+1\). The \(j,m\) parameters are unique by the independent abelianization vectors of \(M,L\). The \(q\)-exponent of every conjugator \(g\) is \(+1\), since \(p\) has that exponent and \(M,u\) have zero \(q\)-exponent. Thus equality to the un-conjugated \(u\) in this based presentation has no solution.

## Spectator-only factors for \(b_*L\)

Set \(B=b_* L\). Right multiplication by \(L\) preserves \(W\). The \(u\)-heights of \(b_*\) and \(L\) are \(-1\) and \(+1\), so \(B\) has \(u\)-height zero. Its reduced spelling is `UqaQQUqaQaqAQuqaQAqAQu`. The remaining spectator exponent sums are \(+1\) on \(a\) and \(-1\) on \(q\). At each spectator letter, record its cumulative \(u\)-height. With \(a_d=u^d a u^{-d}\) and \(q_d=u^d q u^{-d}\), the ordered factorization reads

\[
\begin{aligned}
B={}&(q_{-1}a_{-1}q_{-1}^{-1}q_{-1}^{-1})\\
 &\cdot(q_{-2}a_{-2}q_{-2}^{-1}a_{-2}q_{-2}a_{-2}^{-1}q_{-2}^{-1})\\
 &\cdot(q_{-1}a_{-1}q_{-1}^{-1}a_{-1}^{-1}q_{-1}a_{-1}^{-1}q_{-1}^{-1}).
\end{aligned}
\]

Expanding and cancelling the adjacent \(u\)-powers reproduces the 22-letter reduced word. This supplies 18 signed spectator factors at heights \(-1\) or \(-2\), using the actual positive \(a=x_{29}\) and \(q=x_4\) meridians. Filling either spectator gives the following projected basings. Both products retain the projected conjugate of \(u\).

| Retained dots | \(b_*\) | \(B=b_*L\) | Cyclic reduction of the slide |
| --- | --- | --- | --- |
| \(U_0,U_1\) | `Uaa` | `UaUauAu` | `u` |
| \(U_1,R\) | `UQ` | `UQu` | `u` |

On the second row \(q\) becomes the positive meridian of \(R\), as does the marked \(x_{38}\). Filling both spectators sends \(B\) to the identity. This check establishes the word needed for the prescribed meridional detour. The supported paired-rail retraction with both companions retained belongs to E25.

The algebraic target \(W\sim u\) is stronger than ordinary primitivity. The test element \(u[a,q]\), with \([a,q]=a q a^{-1}q^{-1}\), is primitive by the automorphism fixing \(a,q\) and sending \(u\) to \(u[a,q]\). Its cyclic length is five in the same basis. A single crossing of a cut disk allows a spectator-group word on the segment in the cut exterior. The algebraic equality above therefore supplies a specific meridian-class basing, while a one-hit disk for the full retained diagram requires geometric evidence.
