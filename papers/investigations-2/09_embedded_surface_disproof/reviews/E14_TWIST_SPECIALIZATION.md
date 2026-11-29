# ESD-E14 · Independent full-twist specialization

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance on `fe5ddadc280501b96af2b4d930a818c9c1528fdf`. The bounded E14 non-author request specifies Sol 6.2/ultra. Actual serving variant and effort are unavailable. The request SHA-256 is `61e6a6c170327513e105652a640b5dc7a8c21be564cca5d1c53ec3adf5b1bc44`. This replay uses the primary sources and exact rational arithmetic, independently of E13. [E14 request](../research-progress/handoffs/REQUEST_TWIST_SPECIALIZATION_20261129.md)

**Result.** In the corrected Friedl–Teichner family, an embedded one-band split of \(K\#R_n\) to a two-component unlink requires \(n\in\{-2,-1\}\). The proof uses both Jones hands of \(6_1\). The \(n=-1\) value is compatible with one of the sign and hand choices in the replay and its convention reversal. This necessary test supplies neither a knot-type identification of \(R_{-1}\) nor a lower band at either exceptional index.

## The candidate two-bridge types

Use the nontrivial prime target \(K\) with determinant 1 and the knots \(R_n=K(n)\) in the 2007 clarification. The displayed Seifert matrix \(V_n=\left(\begin{smallmatrix}n&2\\1&0\end{smallmatrix}\right)\) gives \(\det(V_n+V_n^T)=-9\). Thus \(R_n\) is nontrivial. The genus-one surface in Figure 3 and genus additivity make \(R_n\) prime. If a lower band split \(K\#R_n\) into the two-component unlink, the dual band would join two unknots lying in disjoint balls to form the composite knot. Bleiler–Eudave-Muñoz, §1.2 and Theorem 1.3, give a nontrivial two-bridge summand. A nontrivial two-bridge knot has branched double cover of lens order greater than one. Thus prime uniqueness and \(\det K=1\) force \(R_n\) to be the two-bridge summand. [Friedl–Teichner, clarification, Lemma 1 and Figure 3](https://friedl.app.uni-regensburg.de/papers/topslice_second_correction.pdf) · [Bleiler–Eudave-Muñoz, *Composite ribbon number one knots have two-bridge summands*, §§1.2–1.4](https://www.academia.edu/111108951/Composite_ribbon_number_one_knots_have_two_bridge_summands) · [Rasmussen, Proposition 2.1](https://arxiv.org/pdf/math/0204056#page=3) · [E04b prime and band hypotheses](E04B_NATIVE_AND_SUM_REPLAY.md)

Write \(p/q\) for the numerator closure convention, with \(p=|\Delta(-1)|\). Schubert's classification of unoriented rational knots gives \(q\) modulo \(p\) up to inversion for fixed ambient orientation, with negation added to allow reflection. For \(p=9\), the unit residues form the two orbits \(\{1,8\}\) and \(\{2,4,5,7\}\). The \(9/1\) class is \(T(2,9)\) up to reflection. Its standard two-disk, nine-band Seifert surface has genus four, and its Alexander polynomial \((t^9+1)/(t+1)\), up to a unit, has breadth eight and certifies that genus. The \(9/2=[4,2]\) class is the stevedore \(6_1\) up to reflection, as recorded by the Atlas Conway entry and independently by the lexicographic degree table. Thus \(R_n\), if two-bridge, has one of the two Jones polynomials of \(6_1\). No Jones classification of knots is used in this implication. [Kauffman–Lambropoulou, *On the classification of rational knots*, Theorem 2 and rational tangle conventions](https://arxiv.org/pdf/math/0212011#page=3) · [Knot Atlas \(6_1\), Conway and Jones entries](https://katlas.org/wiki/6_1) · [Brugallé–Koseleff–Pecker, *The lexicographic degree of the first two-bridge knots*, Table 4.1](https://afst.centre-mersenne.org/item/10.5802/afst.1645.pdf)

## The full-twist normalization

The clarification introduces \(n\) as the twist on the leftmost band in Figure 1, with an inset for the unit. Figure 3 puts the same parameter on the orientable Seifert surface. The two long boundary edges of the oriented strip are oppositely directed. Keep the exterior and the ordered attachments fixed. Choices of a relative oriented framing of the strip differ by an integer winding. A single half-turn exchanges the two ordered edge endpoints at one attachment. The fixed oriented attachments require full turns.

The Seifert matrix gives an independent numerical check of the full turn. The change of the self-linking of \(a\) under \(k\) full twists is, up to the fixed sign of the twist convention, \(k s^2\), where \(s\) is its signed number of passages through the band. This follows by counting the mixed crossings of \(a\) and its push-off in the twist box. Each full turn contributes twice the product of the signed passage counts to the mixed crossing sum used for linking number. Here the indicated matrix entry changes by \(1\) when \(n\) increases by \(1\), so \(|k|=|s|=1\). Thus the step has two braid crossings, with a fixed sign for the family. I used the primary figure descriptions and matrix for the framing check. A direct visual read of the inset was unavailable. The parity and self-linking arguments determine the twist unit, with the displayed hand left open. [Friedl–Teichner, clarification, Figures 1–3 and Lemma 1(2)](https://friedl.app.uni-regensburg.de/papers/topslice_second_correction.pdf)

In the two-strand Kauffman bracket skein, let \(I\) be the two straight strands, \(e\) the cup–cap, and \(\delta=-A^2-A^{-2}\). The relation \(e^2=\delta e\) gives complementary idempotents \(p=e/\delta\) and \(I-p\). Choose the geometric braid generator \(b=A I+A^{-1}e\), positive if both strands are oriented along the braid. Its eigenvalues on \(I-p\) and \(p\) are \(A\) and \(-A^{-3}\), so \(b^2\) has eigenvalues \(A^2\) and \(A^{-6}\). The inverse generator gives inverse eigenvalues. In this band the strands are oppositely directed, so the geometric positive full twist changes the oriented writhe by \(-2\). In the normalized Jones polynomial \((-A^3)^{-w(D)}\langle D\rangle\), it therefore contributes a multiplier \(A^6\). The normalized eigenvalues for that insertion are \(A^8\) and \(1\), or \(t^{-2}\) and \(1\) with \(t=A^{-4}\). The opposite insertion gives \(t^2\) and \(1\). The outside closure is a fixed linear functional on this two-dimensional skein, with its own fixed writhe factor. At \(t=2\), where \(\delta\ne 0\), the result has the form
\[
V_{R_n}(2)=\alpha+\beta\,4^{\epsilon n},\qquad \epsilon\in\{-1,+1\}.
\]
The alternative convention for the Jones variable inverts \(t\) and exchanges the two normalized twist signs. [Kauffman, *State models and the Jones polynomial*, §1](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kauffmanjones.pdf)

## Exact specialization and both hands

Write \(P(t)=t^{-6}-t^{-5}+t^{-4}-2t^{-3}+t^{-2}-t^{-1}+2\) for the printed \(R_0\) polynomial and \(S(t)=t^2-t+2-2t^{-1}+t^{-2}-t^{-3}+t^{-4}\) for the Atlas hand of \(6_1\). Write \(S^\ast(t)=S(t^{-1})\). The Atlas PD evaluation in E04a gives the same \(S\) after division by \(q+q^{-1}\) and substitution \(t=q^2\). Every polynomial has value 1 at \(t=1\) and value 9 at \(t=-1\), agreeing with the normalized knot polynomial and the determinant. The values used here are
\[
P(2)=99/64,\quad P(1/2)=36,\quad
S(2)=51/16,\quad S^\ast(2)=39/4.
\]
By the clarification's Lemma 1(3), the index \(-2\) is an anchor with one of the two stevedore values. [Friedl–Teichner, clarification, Lemma 1(3) and p. 2](https://friedl.app.uni-regensburg.de/papers/topslice_second_correction.pdf) · [Knot Atlas \(6_1\)](https://katlas.org/wiki/6_1) · [E04a signed PD replay](E04A_MIDPOINT_REPLAY.md)

Let \(u=V_{R_0}(2)\), \(x=V_{R_{-2}}(2)\), and let \(y\) be the other stevedore value. In every case \(u\ne x\), so \(\beta\ne0\). Therefore an index that repeats \(x\) must be \(-2\). An index realizing \(y\) must satisfy
\[
4^{\epsilon n}=1+\frac{(y-u)(4^{-2\epsilon}-1)}{x-u}.
\]
The following exact calculation also repeats the test after inverting the ordinary Jones variable.

| \(u\) | Anchor \(x\) | \(\epsilon\) | Required power \(4^{\epsilon n}\) for the opposite hand | Integer \(n\) |
| ---: | ---: | ---: | ---: | ---: |
| \(99/64\) | \(51/16\) | \(+1\) | \(-59/16\) | ∅ |
| \(99/64\) | \(51/16\) | \(-1\) | \(76\) | ∅ |
| \(99/64\) | \(39/4\) | \(+1\) | \(13/16\) | ∅ |
| \(99/64\) | \(39/4\) | \(-1\) | \(4\) | \(-1\) |
| \(36\) | \(51/16\) | \(+1\) | \(1/4\) | \(-1\) |
| \(36\) | \(51/16\) | \(-1\) | \(13\) | ∅ |
| \(36\) | \(39/4\) | \(+1\) | \(-11/64\) | ∅ |
| \(36\) | \(39/4\) | \(-1\) | \(79/4\) | ∅ |

Each rejected positive value lies strictly between consecutive integral powers of four. In the compatible sign and hand case with \(u=99/64\), a coefficient check also gives \((1+t^2)S(t)=S^\ast(t)+t^2P(t)\). Thus the full interpolated polynomial at \(-1\) in that case would equal \(S\). This is a polynomial compatibility check only. The original band problems at \(-2\) and \(-1\) remain open here.
