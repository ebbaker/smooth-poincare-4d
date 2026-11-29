# SP4-ESD-E53 · The simultaneous native character obstruction

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E execution of the [remote stem and native cover request](../research-progress/handoffs/REQUEST_REMOTE_STEM_20261129.md) on checkout `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`. Actual serving variant and effort unavailable. This is a conditional obstruction with independent replay pending.

**Result.** A genus-one double branched filling of the fixed native boundary has
\[
r=\dim_{\mathbb F_3}H_1(V;\mathbb F_3)\ \geq\ 3 .
\]
The bound holds on either marked axis. It also holds on the boundary-bearing piece after separating point-local summands under E47's interior connected-sum hypothesis. For either piece, write \(h_i\) for its absolute handle counts and \(\epsilon=1\) if the marked boundary generator survives modulo three, with \(\epsilon=0\) otherwise. Then
\[
h_1-h_0\geq r-1,\qquad h_3-h_4\geq r-\epsilon,\qquad h_2\geq 2+2r-\epsilon .
\]
In particular \((h_3-h_4,h_2)\) has coordinatewise lower bounds \((2,7)\) if an order-three extension exists and \((3,8)\) otherwise. Section 2 gives the integral chain argument that improves E38's single-character bound.

## 1. Marked inputs and the simultaneous covers

Retain the smooth oriented minus Miller–Schupp sphere \(\Sigma_P\), its north coordinate ball of radius \(1/16\), the outward-first boundary marking \(u\mapsto\chi((1/16)R(u))\) with \(R(u)=(-u_1,u_2,u_3,u_4)\), and the original two sphere-oriented cap belts \(Q_i=\{0\}\times S^2\) in their original cap charts. Suppose the marked knot \(K=D_+(T_{2,3},2)\#D_+(T_{2,3},2)\) bounds a connected oriented smooth properly embedded punctured torus \(F\) with the prescribed collar in this puncture \(W\). Put \(V=\Sigma_2(W,F)\) with the induced orientation and \(Y=\partial V\). The same calculation applies in an integral homology ball with this signed marked boundary. The belt condition \( |F\cap Q_i|\geq2\) for each \(i\), when transverse, remains the separate one-belt transfer test. [Native sign and belts](E02_NATIVE_DOUBLE_SUM.md#native-surface-and-sign) · [Original puncture and collars](../../07_counterexample_tests/01_examples/notes/E02_PUNCTURE_INPUT.md)

Write \(Y=Y_1\#Y_2\) in the original order and let \(e_i\) be the signed surgery meridian generator of \(H_1(Y_i)=\mathbb Z/9\). By E19/E23, in \(T=H_1(V;\mathbb Z)\) precisely one \(e_j\) maps to a generator \(d\) of a subgroup \(L\cong\mathbb Z/3\), and the other goes to zero. The two choices \(j=1,2\) are alternatives for \(V\). For either choice any character of \(T\) nontrivial on \(L\) restricts on \(Y\) to one of the two conjugate nonzero characters of that selected axis. E38 proves, for every such finite character \(\psi\), that the boundary is acyclic with those coefficients and
\[
 a_\psi=\dim_{\mathbb C}H_1(V;\mathbb C_\psi)\geq1,\qquad
 (b_\psi^+,b_\psi^-)=(a_\psi,a_\psi+3).
\]
The sign here is the outward positive-positive sign. The finite defect is \(-3\), from the \(+1\) lens term of the \(+9/2\) surgery and the two \(-2\) right-trefoil signatures. The framed capped branch surface and its negative trace line are the premise giving the positive index. [Signed subquotient](E19_RANK_TWO_FORM.md) · [Signed axis replay](../reviews/E23_NATIVE_FORM_REPLAY.md) · [Finite calculation and replay](../reviews/E38_FINITE_CHARACTER_REPLAY.md) · [Tange, Proposition 2](https://arxiv.org/pdf/1504.08202#page=12) · [Toffoli, Equation (2.5) and Propositions 2.8 and 4.30](https://doi.org/10.1017/S0013091522000153) · [Cimasoni–Florens, Example 5.3](https://www.unige.ch/~cimasoni/signature.pdf#page=25)

Take a finite quotient \(A\) of \(T\) preserving the order of \(d\). Write \(N=|A|\), use \(L\) also for its boundary subgroup and put \(B=A/L\). Let \(V_A\) be the connected unbranched regular cover of \(V\) defined by \(\pi_1(V)\to T\to A\). For \(A=T\) it detects every finite extension of either sign on the selected axis. For \(A=T_{(3)}\), the 3-primary subgroup of \(T\), it detects every three-power extension. Each has two nontrivial values on \(d\), and each value occurs in \(N/3\) characters. This count uses the fact that a character of a subgroup of a finite abelian group extends to the whole group. The \(\psi\)-isotypic homology of \(V_A\) over \(\mathbb C\) equals the corresponding twisted homology of \(V\), up to the simultaneous convention of inverting the character. To see this, project each lifted cellular chain group by the character idempotents in \(\mathbb C[A]\). For the trivial idempotent this is the ordinary rational transfer over the base. In particular \(H_1(V_A;\mathbb Q)\) contains a direct summand isomorphic to
\[
(1-e_L)\mathbb Q[A],\qquad e_L=\frac{1}{3}\sum_{\ell\in L}\ell .
\]
Indeed the rational group algebra is semisimple by averaging, and the indicated summand of its regular representation has one copy of each character nontrivial on \(L\) after complexification. All their multiplicities in first homology are at least one.

The boundary of \(V_A\) has \(N/3\) components, indexed by \(B\), each with the following connected cyclic triple cover of the marked \(Y\):
\[
\begin{array}{c|l}
j& \text{boundary component}\\ \hline
1 & (Y_1)_3\ \#\ Y_2\ \#\ Y_2\ \#\ Y_2\\
2 & Y_1\ \#\ Y_1\ \#\ Y_1\ \#\ (Y_2)_3 .
\end{array}
\]
Here \((Y_j)_3\) uses \(e_j\mapsto 1\) in \(\mathbb Z/3\). Lift the marked separating sphere to three spheres, with the three copies of the unselected punctured summand attached to the connected cover of the selected punctured summand. The components are rational homology spheres by transfer and the vanishing on \(Y\) for the two nontrivial characters of \(L\).

Over \(\mathbb Q\), for \(\widetilde Y=\partial V_A\), the pair sequence now gives
\[
0\longrightarrow H_1(V_A)\longrightarrow H_1(V_A,\widetilde Y)
 \longrightarrow \ker\bigl(\mathbb Q[B]\longrightarrow\mathbb Q\bigr)
 \longrightarrow0,\qquad H_2(V_A)\cong H_2(V_A,\widetilde Y).
\]
The first sequence splits as \(A\)-representations by averaging. Duality gives \(b_3(V_A)=b_1(V_A,\widetilde Y)\). Using \(\chi(V)=3\) and summing the signed character indices gives
\[
\begin{split}
 b_1(V_A)&\geq 2N/3,\\
 b_3(V_A)&=b_1(V_A)+N/3-1,\\
 b_2(V_A)&=2b_1(V_A)+10N/3-2,\\
 \operatorname{sign}(V_A)&=-2N .
\end{split}
\]
The signature sum uses the ordinary signature zero on \(V\) and the finite signature defect zero for characters trivial on the whole boundary. The \(2N/3\) characters with nontrivial boundary restriction contribute \(-3\) each. The rational indices on \(V_A\) are therefore at least \((4N/3-1,10N/3-1)\).

## 2. Integral obstruction from simultaneous detection

The chain argument applies to any connected finite CW complex \(X\) with finite \(A=H_1(X;\mathbb Z_{(3)})\) and a specified \(d\in A\) of order three. Suppose \(H_1(X;\mathbb C_\psi)\ne0\) for every character of \(A\) nontrivial on \(d\). Then
\[
\dim_{\mathbb F_3}H_1(X;\mathbb F_3)\geq3 .
\]
More precisely, if \(r=\dim_{\mathbb F_3}H_1(X;\mathbb F_3)\), at least one character detecting \(d\) has twisted first Betti number at most \(r-2\).

Let \(O=\mathbb Z_{(3)}\), \(R=O[A]\), \(R'=O[B]\) for \(B=A/\langle d\rangle\), and let \(\pi:R\to R'\) be projection. The local ring \(R\) has maximal ideal given by reduction modulo three after augmentation. In fact the augmentation ideal in \(\mathbb F_3[A]\) is generated by finitely many nilpotent elements \(g-1\), since \(A\) is a finite abelian 3-group. The ideal is nilpotent. An element with nonzero residual augmentation is invertible in \(\mathbb F_3[A]\). Its multiplication matrix over \(O\) then has unit determinant, giving an inverse already over \(O[A]\).

Use the cellular chains of \(X_A\) over \(R\) and take one vertex by contracting a maximal tree downstairs. Thus \(C_0=R\) and \(d_1\) augments to zero. Every unit entry in \(d_2\) can be isolated as a \(1\) by row and column operations. Its degree-one generator has \(d_1=0\), and its paired degree-two generator receives zero from \(d_3\), by the chain equations. Delete the resulting contractible pair and iterate. All operations descend to the cover with deck \(B\), to the base by augmentation, and to the complex for any character, with all pushforward maps induced by the same quotient ring maps. The reduced matrix \(d_2\) is zero over the residue field, so the remaining \(C_1\) is \(R^r\). For every character detecting \(d\), the specialized \(d_1\) has rank one because twisted \(H_0\) vanishes. Accordingly \(\dim H_1(X;\mathbb C_\psi)=r-1-\operatorname{rank}d_2(\psi)\).

Assume instead that \(\dim H_1(X;\mathbb C_\psi)=r-1\) for every character detecting \(d\). Every entry \(u\) of \(d_2\) vanishes at all those characters. Then \((d-1)u\) vanishes at every character, hence is zero by Fourier decomposition. Here \(d\) in \(R\) denotes its group-ring element. The coefficients of \(u\) are therefore constant on the cosets of \(L=\langle d\rangle\). With \(n_L=\sum_{\ell\in L}\ell\), set \(I:R'\to R\) by \(I(v)=n_L\widetilde v\) for any lift \(\widetilde v\). The map \(I\) is injective as an \(O\)-linear map, \(u=I(v)\) for a unique \(v\), and \(\pi I=3\,\mathrm{id}_{R'}\). It also satisfies \(xI(v)=I(\pi(x)v)\).

Thus \(d_2=I(M)\) entrywise. The reduced differential on \(C_1\) over \(R'\) is \(\delta=\pi(d_1)\). The chain equation \(d_1d_2=0\) implies \(I(\delta M)=0\), hence the columns of \(M\) are 1-cycles over \(R'\). Denote by \(L_A\) and \(L_B\) the respective kernels of \(O^r\to A\) and \(O^r\to B\) given by base 1-cycle classes and their images. Each augmented column of \(M\) lies in \(L_B\), since it is the pushforward of a cycle from the cover with deck \(B\). This follows on \(H_1\) from the inclusion of its fundamental group \(\ker(\pi_1(X)\to B)\), also after localizing at three. The original \(d_2\) augments to \(3\operatorname{aug}(M)\), and its augmented image is precisely \(L_A\) because \(d_1\) augments to zero and \(H_1(X;O)=A\). Consequently
\[
L_A\subseteq 3L_B,\qquad [L_B:L_A]=3,\qquad [L_B:3L_B]=3^r .
\]
The last equality holds since \(L_B\) is a finite-index submodule of \(O^r\) and is free of rank \(r\). The assumed equality for every detecting character would force \(r\leq1\). Yet there is a detecting character, and nonvanishing of its twisted first homology implies \(r\geq2\) by the rank formula. This proves the strict bound for at least one detecting character and forces \(r\geq3\). When \(r=3\) some detecting character has twisted first Betti number exactly one. This derivation uses the integral cycle lattice for the whole quotient \(B\).

For \(X=V\) the E38 nonvanishing hypothesis holds on \(A=T_{(3)}\) for every detecting character. In particular \(N\geq27\) for this cover, so \(b_1\geq18,\ b_2\geq124,\ b_3\geq26\). If the least extension order is \(3^{k+1}\), then \(d\in3^k A\) and at least one cyclic factor of \(A\) has order at least \(3^{k+1}\). Together with the rank bound this gives \(N\geq3^{k+3}\), hence \(N\geq81\) if every extension has order at least nine.

## 3. The boundary-bearing piece and handles

Under the E47 hypothesis let \(V=V_0\# Z_1\#\cdots\# Z_s\) along interior balls with each \(Z_i\) a closed oriented rational homology four-sphere and the entire marked boundary in \(V_0\). Then \(T=H_1(V_0;\mathbb Z)\oplus_i H_1(Z_i;\mathbb Z)\), with \(d\) in the first factor. **Every** detecting character of \(H_1(V_0;\mathbb Z_{(3)})\) extends by the trivial character on all \(Z_i\). The \(H_0\) map from each separating \(S^3\) into the rationally acyclic punctured summand is an isomorphism and both pieces of the comparison have zero \(H_1\) there. Mayer–Vietoris identifies twisted \(H_1(V_0)\) with twisted \(H_1(V)\) for each such extension. Section 2 applies to \(V_0\) with its own finite abelian deck group. For either primary or full abelian deck group of \(V_0\), the cover of \(V\) pulled back from it attaches a copy of each punctured \(Z_i\) at each lift of the attaching ball. These connected sums preserve the rational homology and the intersection form of the cover of \(V_0\), so the formulas in Section 1 apply to that cover. The point-local operation of E47 has this form because the cover of the standard disk ball is a ball and the closed double branch cover of the local two-knot is a rational homology sphere. E47's more general seam variant for a single compatible character need not give all the detecting characters required here. [Local replacement hypotheses and replay](../reviews/E47_LOCAL_TORSION_REPLAY.md#characters-through-local-replacements)

For \(X=V\) or this \(V_0\), the rational homology and the connected boundary give \(\chi(X)=3\). Put \(T_X=H_1(X;\mathbb Z)\) and let \(\epsilon=\dim_{\mathbb F_3}\langle d+3T_X\rangle\). The integral pair sequence gives \(H_1(X,Y;\mathbb Z)=T_X/\langle d\rangle\). Duality and the universal coefficient theorem give \(H_3(X;\mathbb Z)=0\) and identify \(\operatorname{Tor}H_2(X;\mathbb Z)\) with the finite dual of \(T_X/\langle d\rangle\). Reducing in the pair and applying duality over \(\mathbb F_3\) gives the exact dimensions
\[
b_1(X,Y;\mathbb F_3)=b_3(X;\mathbb F_3)=r-\epsilon,\qquad
b_2(X;\mathbb F_3)=2+2r-\epsilon .
\]
The absolute handle chain in degree one has a differential of rank \(h_0-1\), and the absolute degree-four differential is injective, since the oriented manifold has nonempty boundary. The three displayed handle bounds follow. For a handle decomposition relative to the whole boundary, reversing handles gives \(h_1^{\mathrm{rel}}-h_0^{\mathrm{rel}}\geq r-\epsilon,\ h_3^{\mathrm{rel}}-h_4^{\mathrm{rel}}\geq r-1\), and the same bound in degree two. The equivalence of \(\epsilon=1\) with an order-three extension follows by testing whether a character of \(T_X/3T_X\) detects \(d\). [Integral pair and extension-order replay](../reviews/E47_LOCAL_TORSION_REPLAY.md#exact-required-degree-three-homology)

These restrictions concern the actual double branched filling and, when available, its specified boundary-bearing piece. Translating them to a switch count, base handle count or belt-incidence improvement would require a marked lifting of the corresponding base handles. Existence of a native genus-one surface remains open under this test.

## Input versions

SHA-256 prefixes on inspection were `a25a3cdd35fddf0f` for the remote request, `3d08384500077f43` for E02, `d12bb07061fd9f0f` for E19, `fde03917d127acc9` for E35, `c7c03e66e0d7508a` for E38, `82a35749816a3703` for E42, `e21f3091ee57e5ee` for E47 and `f1e6e75d0af37e82` for WEX-E02. The finite signature and cap calculations are inherited from their replays. The simultaneous-cover and relative calculations, the chain obstruction, and the improved handle bounds are derived here.
