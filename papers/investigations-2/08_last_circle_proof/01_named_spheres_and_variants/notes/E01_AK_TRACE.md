# NSV-E01a · One-switch obstruction for the exact AK(3) endpoint

29 November 2026, prepared for Edward B. Baker III with OpenAI Codex assistance. The issued packet records `gpt-6.2-sol` with ultra effort. Serving metadata are unavailable. Input revision `fe5ddadc280501b96af2b4d930a818c9c1528fdf`. Working exact argument and explicit controls for rank two without stabilization, awaiting E04 replay. [Frozen request](../research-progress/handoffs/REQUEST_R01_R02_20261129.md)

Both choices of final held relator are obstructed for either choice of initial held relator, uniformly over all simultaneous free-basis changes and all block lengths.

## Endpoints and necessary comparison

Use the free group $F=F(x,y)$, with capitals denoting inverses and $[u,v]=uvu^{-1}v^{-1}$. The native coordinate-framed smooth boundary in CERT-E06 starts at `(XyyxYYY,XyxxYXX)`. The simultaneous substitution $y\mapsto Y$ sends these words to `(XYYxyyy,XYxxyXX)`. The first is a cyclic rotation of the inverse of `XyyxYYY`, and the second rotates to `YxxyXXX`. Thus the symmetric start $P_1$ consists of
$$
r=XyyxYYY,qquad r'=YxxyXXX.
$$
The swap $x\leftrightarrow y$ sends $r$ exactly to $r'$. The target pair is $(b,c)=(\mathtt{xyxYXY},\mathtt{xxxYYYY})$, where $b=(xyx)(yxy)^{-1}$ and $c=x^3y^{-4}$. The source sign agrees with the first $n=2$ family in Shehper et al. §3.3. Carreras's Corollary 5 uses its equivalence to AK(3) as a hypothesis. [Coordinate handle data](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Gate 3 endpoint derivation](../../../../master-2/brainstorm/notes/GATE3_REASSESSMENT_20261129.md) · [Shehper et al., §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3) · [Carreras, Corollary 5](https://arxiv.org/html/2607.23611v1#S4)

A block tracks one held signed conjugacy class. In a fixed basis, multiplication of the partner by any conjugate of the held word or its inverse leaves the partner's image unchanged in the quotient by the normal closure of the held word. Partner conjugations and inversions preserve its signed conjugacy class in that quotient. A simultaneous basis change carries the held normal closure to the normal closure of its image and induces an isomorphism of the quotients. Equivalently, a basis change can pass through each block operation by applying it to every word and whisker in that operation.

In a path with one switch, the initial held class becomes the partner at the start of the final block. In the exact terminal basis it is the signed conjugacy class of $\alpha(r_i)$ for some $r_i\in\{r,r'\}$ and $\alpha\in\operatorname{Aut}(F)$. If $h\in\{b,c\}$ is held last and $s$ is the other target word, the image of $\alpha(r_i)$ must be conjugate to the image of $s$ or $s^{-1}$ in $Q_h=F/\langle\!\langle h\rangle\!\rangle$. The same necessary comparison applies to a single block by allowing a zero-length initial block. For a representation of $Q_h$ into $\mathrm{SL}_2(R)$ over a commutative ring $R$, this forces equality of traces, since $\operatorname{tr} M^{-1}=\operatorname{tr}M$. The 66-move CERT-E31 native ledger has a different endpoint. [Ordered native ledger](../../../05_certificates/numerics/e31_ordered_classical_ledger.json)

## Trace identity in every free basis

Let $x,y$ have images $A,B\in\mathrm{SL}_2(R)$. Set $t=\operatorname{tr}B$, $k=\operatorname{tr}[A,B]$, $U=A^{-1}BA$ and $V=B$. Then $\operatorname{tr}U=\operatorname{tr}V=t$, and $UV^{-1}=A^{-1}[A,B]^{-1}A$ has trace $k$. The determinant-one Cayley–Hamilton identity gives
$$
U^2=tU-I,qquad V^{-3}=(t^2-1)V^{-1}-tI.
$$
Taking the trace of the product yields
$$
\operatorname{tr}r(A,B)
=t(t^2-1)k-t^3-t(t^2-1)+2t
=t\bigl((k-2)(t^2-1)+1\bigr).
$$
The free-group commutator's signed conjugacy class is invariant under every simultaneous free-basis change. For the generators of $\operatorname{Aut}(F)$, swapping $x,y$ inverts the commutator, inverting $x$ gives $[x^{-1},y]=x^{-1}[x,y]^{-1}x$, and replacing $x$ by $xy$ fixes $[x,y]$. These three generating automorphisms are $E,O,\widetilde D$ in Kassel–Reutenauer, equation (1.1) and the opening of the proof of Theorem 1.8. Consequently $k$ is unchanged for every $\alpha$. At $k=3$, the trace of $\alpha(r)$ is the cube of the trace of $\alpha(y)$ in the representation. The same rule for $\alpha(r')$ follows by composing $\alpha$ with the swap. [Kassel–Reutenauer, arXiv:math/0507219v1, pp. 3 and 8](https://arxiv.org/pdf/math/0507219#page=8) · [Canonical import record](../../../05_certificates/notes/IMPORT_LEDGER.md)

## Braid held

Over $\mathbb Z$ take
$$
A=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
B=\begin{pmatrix}1&0\\-1&1\end{pmatrix}.
$$
Both determinants are one. Directly,
$$
ABA=BAB=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
[A,B]=\begin{pmatrix}1&1\\1&2\end{pmatrix},\qquad
A^3B^{-4}=\begin{pmatrix}13&3\\4&1\end{pmatrix}.
$$
Thus $b$ maps to $I$, the commutator trace is $3$, and the partner $c$ has trace $14$. The full native trace image under changes of basis is $\{m^3:m\in\mathbb Z\}$ for either $r_i$. The upper inclusion follows from the identity. For the reverse inclusion the bases $(x,x^n y)$ give $\operatorname{tr}(A^nB)=2-n$ for every integer $n$, and composition with the swap handles $r'$. Since $8<14<27$, the quotient comparison fails for both native held choices.

## Power relation held

Use the following integral matrices and reduce them in $\mathbb F_7$.
$$
A=\begin{pmatrix}0&-1\\1&-1\end{pmatrix},\qquad
B=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
$$
Already over $\mathbb Z$ both determinants are one and
$$
A^3=B^4=I,qquad
[A,B]=\begin{pmatrix}1&1\\1&2\end{pmatrix},\qquad
ABA(BAB)^{-1}=\begin{pmatrix}1&1\\2&3\end{pmatrix}.
$$
Thus $c$ maps to $I$, the commutator trace is $3$, and the partner $b$ has trace $4$ in $\mathbb F_7$. All cubes in $\mathbb F_7$ form $\{0,1,6\}$. The identity basis, the swapped basis, and the basis $(x,x^{-1}y)$ give second-generator traces $0,-1,2$, respectively, so every listed cube is attained. Composition with the swap gives the same full image for $r'$. The native trace image excludes $4$ for both choices. The primes $2,3,5$ have surjective cube maps, so $7$ is the first permitted prime at which a nonmembership witness with $k=3$ can occur.

## Exact positive controls and scope

The control compares a distinct starting pair with the same literal AK(3) endpoint in each held row. Set $\beta(x)=xy$, $\beta(y)=y$. The starting pair is $\beta(b,cb)$ for the braid row and $\beta(bc,c)$ for the power row. The held class is the class of $\beta(h)$ and is transported by the first move back to that of $h$. The remaining moves are inversions of the held word and one right multiplication on the partner by the other live relator.

| Operation | Braid held, ordered pair | Power relation held, ordered pair |
| --- | --- | --- |
| Start | `(xyyxYXY,xyxyxYYYxyyxYXY)` | `(xyyxYXYxyxyxYYY,xyxyxYYY)` |
| Apply $\beta^{-1}$ simultaneously | `(xyxYXY,xxxYYYYxyxYXY)` | `(xyxYXYxxxYYYY,xxxYYYY)` |
| Invert held | `(yxyXYX,xxxYYYYxyxYXY)` | `(xyxYXYxxxYYYY,yyyyXXX)` |
| Right multiply partner | `(yxyXYX,xxxYYYY)` | `(xyxYXY,yyyyXXX)` |
| Invert held | `(xyxYXY,xxxYYYY)` | `(xyxYXY,xxxYYYY)` |

At the start use the pullback of the displayed representation by $\beta^{-1}$, so transport returns the terminal representation. The partners are literally equal in $Q_b$ or $Q_c$ after basis transport, giving matching traces $14$ and $4$, respectively. The table and matrix products were checked by free reduction and exact integer arithmetic with Python 3.10.0.

The two witnesses exclude every rank-two path from $P_1$ to the exact AK(3) endpoint with at most one switch of held class. More switches or a different endpoint require a new comparison. A full chain would support the conditional smooth unmarked identification of the original oriented boundary via its five-dimensional thickening. The native recognition and transport of its geometric markings remain open. [Gate 3 conditional inference](../../../../master-2/brainstorm/notes/GATE3_REASSESSMENT_20261129.md) · [Gabai, Remark 13.5(ii)](https://arxiv.org/pdf/2212.02004v2#page=62)
