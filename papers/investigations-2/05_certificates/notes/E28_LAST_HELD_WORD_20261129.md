# Two explicit quotients separate the final held-word comparison

29 November 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. B09 lead calculation on base `7088ed5` and the signed [E26 endpoint ledgers](../numerics/e26_held_join_receipt.json); exact serving variant/effort unavailable. [Independent proof and exact checker](../reviews/E28_HELD_CLASS_TWO_REPLAY_20261129.md)

The two checked approaches to the common word \(h=\mathtt{XXXYxxxYXXyxxxyyyXY}\) have respective partners \(u=\mathtt{XXXYxxy}\) on the native side and \(v=\mathtt{XXyxy}\) on the \(K_3\) side. Through degree nine every permutation test in E26 left this comparison undecided. The following explicit quotient of the *one-relator* group distinguishes all conjugates and inverses of the partners. Therefore no path keeping this signed cyclic relator fixed can complete this middle step, even at arbitrarily large height.

## A two-by-two witness

Map \(x,y\) to the matrices below in \(\mathrm{SL}_2(\mathbb F_{43})\), respectively. Multiply letters in their written order, using the matrix inverse for each capital letter.
\[
 X_0=\begin{pmatrix}0&42\\1&17\end{pmatrix},\qquad
 Y_0=\begin{pmatrix}1&37\\6&8\end{pmatrix}.
\]
Their determinants are one modulo 43. Direct multiplication gives
\[
 h(X_0,Y_0)=I,\qquad
 u(X_0,Y_0)=\begin{pmatrix}5&37\\1&42\end{pmatrix},\qquad
 v(X_0,Y_0)=\begin{pmatrix}8&18\\16&20\end{pmatrix}.
\]
The two traces are \(4\) and \(28\) modulo 43. Conjugation and inversion in \(\mathrm{SL}_2\) both preserve trace. This compact certificate can be checked without constructing or enumerating any conjugacy class. The matrices were found by testing a companion matrix for \(x\) and determinant-one matrices for \(y\) at prime moduli through 43; only the displayed assignment is needed for the proof.

## How the class-two obstruction arises

Put \(y_i=x^iyx^{-i}\), \(t=x^{-1}\), and write \(a,b,c,d\) for \(y_{-2},y_{-1},y_0,y_1\). Reading the letters in the three words gives
\[
 h=y_{-3}^{-1}c^{-1}ad^3c^{-1},\quad u=y_{-3}^{-1}bt,\quad v=abt.
\]
Thus a suitable action of \(t\) sends \(a,b,c,d\) to \(c^{-1}ad^3c^{-1},a,b,c\). Its matrix on exponent columns is \(F\) below. Although \(\det(I-F)=-1\), direct computation on exterior squares gives \(\det(I-\wedge^2 F)=-29\). This suggests retaining commutators modulo 29. The upper triangular entries of a nonzero alternating form invariant under \(F\), in the order \(ab,ac,ad,bc,bd,cd\), are \(1,8,5,1,8,1\).
\[
 F=\begin{pmatrix}1&1&0&0\\0&0&1&0\\-2&0&0&1\\3&0&0&0\end{pmatrix}.
\]
Let \(N=\mathbb F_{29}^4\times\mathbb F_{29}\) with multiplication
\[
 (z,s)(w,r)=(z+w,s+r+\tfrac12 B(z,w)).
\]
Let \(a,b,c,d\) denote the four coordinate units with central coordinate zero. The assignment above acts on \(N\) by
\(T(z,s)=(Fz,s+22z_1)\). In fact \(F^{\mathsf T}BF=B\), \(\det F=-3\), and the central coordinate of \(c^{-1}ad^3c^{-1}\) is \(3B(a,d)/2=22\) modulo 29. Use \(N\rtimes_T\mathbb Z\), send \(x\mapsto t^{-1},y\mapsto c\), and use normal form \(nt^k\). The image of \(h\) is the identity and the exponent-one partners have base factors
\[
 U=((28,1,2,26),3),\qquad V=((1,1,0,0),15).
\]
Inversion changes the \(t\)-exponent from \(1\) to \(-1\). A conjugator of exponent \(k\) can be multiplied on the right by \((Ut)^{-k}\) to get one in \(N\) with the same conjugation effect. For a base conjugator \(C=(w,s)\) the required equation is \(CU=VT(C)\). Its horizontal part is
\((I-F)w=V_{\mathrm{hor}}-U_{\mathrm{hor}}\), with unique solution \(w=(26,27,27,23)\). Then \(CU\) and \(VT(C)\) have the same horizontal part \((25,28,0,20)\) and respective central parts \(s+3\) and \(s+8\). This proves the separation. The same witness has a finite realization: use the cyclic group of order \(3\,\mathrm{ord}(T)\) in place of \(\mathbb Z\). The order exists since \(T\) is an automorphism of the finite group \(N\); the two signed exponents stay distinct. No assumption about an embedding of a free base group is needed.

The quotient kills the held relator, so multiplying a partner by any of its conjugates or inverses preserves the image. Changing its signed cyclic representative preserves signed conjugacy. The independent reader checked the word action of every outer automorphism stabilizing this signed cyclic class and found only the identity. The same obstruction therefore survives all allowed basis changes that preserve this held class. This is a result about a selected middle step between two actual states. Both original two-relator presentations may define the trivial group. [Stabilizer proof](../reviews/E28_HELD_CLASS_TWO_REPLAY_20261129.md) · [Remaining 318 permutation comparisons](E26_HIGHER_HELD_JOINS_20261129.md)
