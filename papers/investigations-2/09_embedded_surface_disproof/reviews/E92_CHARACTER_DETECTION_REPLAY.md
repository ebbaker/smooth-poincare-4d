# SP4-ESD-E92 · Independent character detection for a finite primary group

1 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E reconstruction on `7c644bae2097f30f5104440219840d1a2682b4d7` under the [detecting-character packet](../research-progress/handoffs/REQUEST_E91_E94_CHARACTER_DETECTION_20261201.md). The packet designates `gpt-6.2-sol/ultra`. Actual serving model and effort are unavailable. This is an algebraic result for a finite connected CW complex. The one-cell attachment is part of its proof.

**Disposition.** For any prime \(p\), let \(A=H_1(X;\mathbb Z_{(p)})\) be finite for a finite connected CW complex \(X\). For every \(d\in A\) of order \(p\), some complex character \(\psi:A\to\mathbb C^\times\) with \(\psi(d)\ne1\) has \(H_1(X;\mathbb C_\psi)=0\). The proof works with an arbitrary one-vertex cellular model and includes the trivial quotient \(A/\langle d\rangle\).

## One vertex and the detecting minors

Set \(O=\mathbb Z_{(p)}\). Integral \(H_1(X;\mathbb Z)\) is finitely generated, and its finite localization at \(p\) identifies with its \(p\)-primary subgroup. The quotient homomorphism from \(\pi_1(X)\) to \(A\) is consequently onto. The characters of \(A\) give rank-one finite local systems on \(X\) by this map, and they separate points of \(A\). In particular at least one character detects \(d\).

Collapse a maximal tree in the one-skeleton so that \(X\) has a single vertex. This homotopy equivalence preserves the fundamental-group quotient, its covered chains up to homotopy, and the twisted homology. Use the ordinary cellular chain complex of the \(A\)-cover over \(R=O[A]\). Its degree-zero free module has rank one, and let \(n\) be the number of degree-one generators. The first differential augments to zero because each edge is a loop in this model. Let \(D\) be the \(n\)-row second differential. At every character detecting \(d\), specializing via \(R\to\mathbb C\) computes the prescribed twisted homology. Connectedness and nontrivial holonomy give twisted \(H_0=0\), so the first differential has rank one. The case \(n=0\) cannot have \(d\), and for \(n=1\) the twisted first homology vanishes for every detecting character.

Suppose \(n\ge2\) and \(H_1(X;\mathbb C_\psi)\ne0\) for every detector. Then \(\operatorname{rank}D(\psi)\le n-2\) at each detector, so each \((n-1)\times(n-1)\) minor \(f\in R\) vanishes there. At any complex character, \((d-1)f\) vanishes because one factor does. Fourier inversion in the finite abelian group algebra \(\mathbb C[A]\), together with \(R\hookrightarrow \mathbb C[A]\), gives \((d-1)f=0\) in \(R\). Thus the coefficients of \(f\) are constant on cosets of \(\langle d\rangle\). Project to \(R_B=O[B]\), where \(B=A/\langle d\rangle\). Each coefficient of the projected \(f\) is a sum of \(p\) equal coefficients, so it is in \(pO\). Coefficients in the localized group ring can have denominators prime to \(p\) throughout this calculation.

## Attach a loop and compare the exact index

Choose a based loop in \(X\) whose \(A\)-class is \(d\), which exists by surjectivity of the quotient map. Its attaching path can be taken in the one-skeleton. Attach one two-cell along that loop and call the result \(X'\). Its localized first homology is exactly \(B\) by the relative cellular homology sequence. The quotient to \(B\) on \(\pi_1(X)\) extends to \(X'\) because the loop dies there. The \(B\)-cover of \(X'\) therefore has second differential
\[
 Q=[\,D_B\mid c\,]
\]
over \(R_B\), where \(D_B\) is the projected old differential and \(c\) is the boundary column for one chosen lift of the new cell. There are \(n\) rows and there is no new zero- or one-cell. Expanding any \(n\)-row maximal minor along the new column, or along an old column if the new one is absent, shows that every such minor \(g\) is in \(pR_B\).

There is a separate restriction on this same \(g\). At every nontrivial complex character of \(B\), the first differential for \(X'\) has rank one, since the \(B\)-quotient is onto. The chain equation puts the image of the specialized second differential in its \((n-1)\)-dimensional kernel. Thus \(g\) vanishes on every nontrivial character of \(B\). By Fourier inversion, \(g=c_g\sum_{b\in B}b\), with \(c_g\in O\) because it is any coefficient of \(g\). Since each coefficient is in \(pO\), all augmented maximal minors lie in \(p\lvert B\rvert O\). For \(B=1\), the norm is \(1\) and the same conclusion says each augmented minor lies in \(pO\), with no nontrivial-character condition needed.

Augmentation gives the ordinary cellular chains of \(X'\) over \(O\). Its first differential is zero and the cokernel of the augmented second differential is \(B\). Over the principal ideal domain \(O\), this \(n\)-row matrix has full row rank, and its maximal minors generate \(\lvert B\rvert O\). Indeed its Smith factors are units times powers \(p^{e_i}\), with \(\sum_i e_i=\log_p\lvert B\rvert\). Their product generates the full row-size minor ideal, which is invariant under the invertible Smith row and column operations. This contradicts the inclusion of all those minors in the proper subideal \(p\lvert B\rvert O\). Thus at least one detecting character has zero first twisted homology.

Normalization uses the full group norm, with coefficient one at each element. Dividing the norm by \(\lvert B\rvert\) before specializing would lose the index comparison. Character inversion from an opposite deck-action convention leaves the detecting set, both norms, and all divisibility assertions invariant. The argument imposes no primitivity condition on \(d\) in \(A/pA\) and allows a detecting character of order higher than \(p\). It uses the displayed one-cell attachment, Fourier separation in characteristic zero, a coefficientwise reduction at \(p\), and the exact ordinary torsion index. There is no minimality hypothesis on \(D\). Vanishing is in degree one.

## Inspected input identity

The [E91–E94 request](../research-progress/handoffs/REQUEST_E91_E94_CHARACTER_DETECTION_20261201.md) has SHA-256 prefix `fd182927005d4c21`.

## Producer comparison

The [E91 derivation](../notes/E91_ACYCLIC_CHARACTER.md), read after reconstruction, agrees at SHA-256 prefix `7d33ac2305bc5a6e`. Its finite integral first homology hypothesis is equivalent to finiteness of the localized group here, by finite generation. The localization, loop realization, two uses of Fourier inversion and Smith index all agree. The signed filling application requires its separately audited geometric inputs.
