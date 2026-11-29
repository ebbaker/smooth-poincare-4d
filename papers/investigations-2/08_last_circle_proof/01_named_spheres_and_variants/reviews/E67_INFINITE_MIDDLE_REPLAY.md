# NSV-E67 · The infinite middle quotient at the R39 switches

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen execution recommendation is gpt-6.2-sol/ultra. Actual serving model and effort are unavailable. I independently reconstructed the middle-quotient comparison from the literal R39 input at base \(\mathtt{7d7a0b949290}\). This tests the two prescribed unmarked switches on the native minus presentation, with the signed partners in the original fixed basis. [Frozen R39 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [B06 signed input](../notes/B06_THREE_BLOCK_REDUCTION.md)

**Verified in the fixed basis.** In the actual one-relator quotient by \(V=u^2z^{-1}u^{-1}z\), the images of \(r=\mathtt{XyyxYYY}\) and \(h=\mathtt{XyyyxYYYY}\) are in different signed conjugacy classes. The proof uses embeddings at both ends of the finite intervals. The left embedding has a direct amalgam and HNN construction in this example.

## The actual relator and the two groups in the splitting

Write capitals for inverses. With \(u=y^6X\), the inverse generator change is \(x=u^{-1}y^6\). Thus the frozen \(f=Xy^{18}xy^{-4}\) becomes \(y^{-6}u y^{18}u^{-1}y^2\). Put \(T=y^2\); then \(f=T^{-3}uT^9u^{-1}T\) and \(z=f^{-1}uf\) is a word in \(T,u\) of \(T\)-exponent zero. In this notation the relation \(V=1\) is \(z^{-1}uz=u^2\). Independently expanding \(V\) in the original letters and reducing gives 123 letters and SHA-256 \(\mathtt{b676528089caabdd30bde076418a31b8bb038fa5131a9112896c1b519609bbb5}\), agreeing with the based input to E64.

The actual quotient \(H=F/\langle\!\langle V\rangle\!\rangle\) has the presentation obtained by adjoining \(y\) and \(y^2=T\) to \(P=\langle T,u\mid V\rangle\). The homomorphism \(P\to\mathbb Z\) sending \(T\mapsto1,\ u\mapsto0\) shows \(T\) has infinite order. Consequently the presentation is the amalgam
\[
 H=P*_{\langle T\rangle=\langle y^2\rangle}\langle y\rangle .
\]
Both factors embed. Here and at the finite-interval steps, I use normal form for an amalgam of embedded subgroups and the base-group embedding for an HNN extension of two isomorphic embedded subgroups. [Bays, *Geometric Group Theory*, Theorems 5.19 and 7.13](https://people.maths.ox.ac.uk/bays/GGI22/script.pdf)

Let \(K=\ker(P\to\mathbb Z)\), and set \(U_j=T^j uT^{-j}\). Read \(z\) in \(P\) as
\[
 z=T^{-1}uT^{-9}u^{-1}T^3uT^{-3}uT^9u^{-1}T
   = U_{-1}U_{-10}^{-1}U_{-7}U_{-10}U_{-1}^{-1}.
\]
The running \(T\)-exponents at the \(u^{\pm1}\) letters are \(-1,-10,-7,-10,-1\) in that order. If \(z_j\) shifts these indices by \(j\), the full presentation of \(K\) is
\[
 K=\langle U_j,\ j\in\mathbb Z\mid z_j^{-1}U_jz_j=U_j^2,\ j\in\mathbb Z\rangle.
\]
For a presentation-level check, take the displayed presentation abstractly, form its semidirect product by the shift, and compare with \(P\). The map from \(P\) sends \(u\) to \(U_0\) and \(T\) to the shift generator. The reverse map sends \(U_j\) to \(T^juT^{-j}\). They are inverse on the generators, and the stable exponent is the semidirect projection.

## Inclusions at both interval ends

For integers \(a\le b\), define \(G[a,b]\) with generators \(U_a,\ldots,U_b\) and the displayed relator for each \(a+10\le j\le b\). The first ten generators, when present, are initially free. I first fix \(a\) and increase \(b\). With no new relator the right step is a free product with \(\langle U_b\rangle\). Otherwise \(z_b\) is a conjugate of \(U_{b-7}\) by an old word. It has infinite order by induction. The new presentation is the cyclic amalgam
\[
 G[a,b-1]*_{\langle z_b\rangle=\langle D\rangle}
 \langle U_b,D\mid D^{-1}U_bD=U_b^2\rangle .
\]
In the second factor \(D\) has infinite order by the stable exponent. The affine realization \(U_b:t\mapsto t+1,\ D:t\mapsto t/2\) shows \(U_b\) has infinite order. The stable exponent also shows that no nonzero power of \(U_b\) lies in \(\langle D\rangle\). The factor embeddings and intersection supplied by the amalgam normal form imply \(G[a,b-1]\hookrightarrow G[a,b]\) and \(U_b\notin G[a,b-1]\). This proves the induction on the order of every generator in every finite interval.

For a left step \(G[a+1,b]\to G[a,b]\), the only possible new relation has index \(j=a+10\). If it is absent the inclusion is a free factor. Otherwise write \(w=U_a,\ p=U_{a+9},\ q=U_{a+3}\) and \(s_0=p^{-1}U_{a+10}p\). The new relation is
\[
 (w^{-1}qw)^{-1}s_0(w^{-1}qw)=s_0^2.
\]
First amalgamate the old group with \(\langle S,D\mid D^{-1}SD=S^2\rangle\) by identifying the infinite cyclic subgroups \(\langle s_0\rangle=\langle S\rangle\). Both axis elements have infinite order by the preceding induction and the affine realization. In that amalgam \(q\) and \(D\) still have infinite order. Next form the HNN extension identifying \(\langle q\rangle\) with \(\langle D\rangle\) by \(w^{-1}qw=D\). Eliminating \(S,D\) gives precisely the displayed new relation and the presentation of \(G[a,b]\). The two embeddings prove the left inclusion.

Any interval inclusion now factors into these injective one-step inclusions. The direct limit of the finite presentations is \(K\). This proves that any three consecutive \(U_j\) generate a free group on those three generators. It also proves
\[
 U_j\notin K_{<j}:=\langle U_i:i<j\rangle .
\]
Indeed, a hypothetical equality would be supported on a finite interval \([a,j]\) and hold there by injectivity into the direct limit. The strict right step excludes it there. Consequently a product with a single \(U_j^{\pm1}\) and all its other letters in \(K_{<j}\) belongs to \(\langle U_i:i\le j\rangle\) and lies outside \(K_{<j}\).

## Arbitrary conjugators and the original signs

Substituting \(x=u^{-1}y^6\) in the actual partners gives
\[
 r=(U_{-3}U_{-2}^{-1})y^{-1},\qquad
 h=y^{-6}u\,y^3u^{-1}y^2.
\]
Conjugating \(h\) by the inverse of its initial factor \(y^{-6}uy^3\) moves that factor to the end, yielding \(u^{-1}U_{-2}y^{-1}\). Conjugation by \(T^{-2}\) then gives the representative
\[
 h'=(U_{-2}^{-1}U_{-4})y^{-1}.
\]
Let \(A=U_{-3}U_{-2}^{-1}\), \(B=U_{-2}^{-1}U_{-4}\). Both are nontrivial in \(K\) by the free triple on indices \(-4,-3,-2\). Since \(K\cap\langle T\rangle=1\), both \(Ay^{-1}\) and \(By^{-1}\) are cyclically reduced of syllable length two in the displayed amalgam. They start in \(P\) and end in \(\langle y\rangle\).

For this length-two comparison, normal form accounts for every conjugator. Write a conjugator as alternating nonedge syllables with an edge element on the right. Absorb the edge element first. If the adjacent conjugating syllable is in the first factor of the current length-two word, its product with the first syllable must lie in the edge group. Otherwise the local conjugate has three reduced syllables, the outer conjugating syllables alternate with both ends, and the resulting length exceeds two. If the adjacent conjugating syllable is in the second factor, the same argument applies to the product on the right. In the two edge-cancellation cases the resulting word is an edge conjugate of the rotated word. For example, when \(gA=c\in\langle T\rangle\), \(g(Ay^{-1})g^{-1}=c(y^{-1}A)c^{-1}\). Removing successive conjugating syllables gives only edge conjugations and cyclic permutations. Edge conjugation preserves the starting factor. As both given words start in \(P\), the final permutation is the unrotated one. Thus conjugacy would require
\[
 B=T^nAT^{-n}=U_{n-3}U_{n-2}^{-1}
 \quad\text{in }K
\]
for some integer \(n\), since \(T\) commutes with \(y^{-1}\).

The filtration of \(K\) just proved assigns the smallest possible maximal index \(-2\) to \(B\) and \(n-2\) to the right-hand word. Each includes its top letter just once. Equality forces \(n=0\). The reduced words \(U_{-2}^{-1}U_{-4}\) and \(U_{-3}U_{-2}^{-1}\) are distinct in the free triple, so there is no equality. For the opposite sign, the homomorphism \(H\to\mathbb Z\) with \(y\mapsto1,\ u\mapsto0\) sends both partners to \(-1\) and their inverses to \(+1\). It is defined because the relation \(z^{-1}uz=u^2\) has zero \(y\)-exponent. Hence neither partner is conjugate to the inverse of the other.

## Scope and reusable hypotheses

The interval proof also applies to translated relators \(z_j^{-1}U_j z_j=U_j^2\) with \(z_j=p_jU_{j-L}^{-1}q_jU_{j-L}p_j^{-1}\), \(L\ge2\), where \(p_j,q_j\) use only the strict interior indices \(j-L+1,\ldots,j-1\) and \(q_j\) is a conjugate there of one of the interior generators. At the right end \(z_j\) has infinite order by the same induction. At the left end \(U_{j-L}\) occurs precisely as conjugator of \(q_j\), giving the same cyclic amalgam and HNN extension. These conditions yield injectivity of finite intervals, freedom of any interval of at most \(L\) generators and the strict maximum-index filtration. The parity input is that the actual relator lies in \(\langle u,y^2\rangle\), giving the outer cyclic amalgam used in the comparison. A separate partner calculation is required for each application of the filtration.

This replay settles the specified middle comparison with the same identification of the original generators at the two switches. E65 owns the based outer ledgers, the suffix and the full signed stabilizer of the actual \(V\). Once it verifies that every automorphism preserving the signed cyclic class of \(V\) acts by an inner automorphism, the negative fixed-basis result also precludes a middle block with any such relative basis change. Any non-inner stabilizer would require its own comparison of the resulting partner pair. The full B06 family and the marked smooth type remain open.
