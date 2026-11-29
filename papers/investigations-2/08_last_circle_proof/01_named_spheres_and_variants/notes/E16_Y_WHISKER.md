# NSV-E16 · The \(g=y\) common partner and its middle obstruction

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request specifies gpt-6.2-sol/ultra. Actual serving model and effort are unavailable. Inputs are branch base fe5ddadc2805, the first-horizon returns in checkout 7d7a0b949290 and the renewed R10/R11 request. The calculation concerns the prescribed rank-two blocks on the native coordinate-framed minus source, in the fixed symmetric \(x,y\) basis. The ledgers and finite obstruction await a non-author replay. [Frozen request](../research-progress/handoffs/REQUEST_R10_R11_20261129.md) · [Exact checker](../numerics/e16_y_whisker.py)

Both outer paths reach the 137-letter based partner for \(g=y,d=1\). Its middle quotient separates the proposed partners in \(\mathrm{SL}_2(\mathbf F_5)\). The signed stabilizer in \(\operatorname{Out}(F_2)\) is trivial, so the witness excludes the middle comparison allowing relative basis changes that preserve this signed class.

## The based outer paths

Use uppercase for inverses. The source is \((r,s)=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\), and \(h=\mathtt{XyyyxYYYY}\), \(t=\mathtt{yXXyx}\). The ordered K3 seed is \((h,t^{-1})\). With \({}^{g}f=gfg^{-1}\), form the signed product
\[
 L=r^{-1}h\,{}^{y}(r^{-1})\,{}^{y}h\,{}^{y^2}(r^{-1}),
 \quad v=h\,{}^{y}h,\quad
 z=r^{-1}\,{}^{y}(r^{-1})\,{}^{y^2}(r^{-1}).
\]
The word \(L\) reduces to the single based letter \(y\). Write \(A(q)=q^{-1}x^2qx^{-2}\), \(B(q)=qx^{-2}qx^2\) and \(Q(q)=qB(q)x^{-1}q^{-1}\). Then \(Q(y)=yty^{-1}\), and the B06 substitution at \(g=y\) gives
\[
 w_y=A(v)Q(z)=A(v)z^2x^{-2}zxz^{-1}.
\]
Its exact reduced based spelling is

`yyyyyXYYYxyyyXYYYxxyyyxYYYXyyyxYYYYYXXyyyXYYxyyyyXYYxyyyyXYYxyXYYxyyyyXYYxyyyyXYYxYYXXyyyXYYxyyyyXYYxyyyyXYYxYYxyyXyyxYYYYXyyxYYYYXyyxYYY`

The word has exponent row \((-1,6)\) and cyclic length 131. Modulo the normal closure of \(r\), its image is \(A(y)x^{-1}=s\). Modulo the normal closure of \(h\), its image is \(Q(y)=yty^{-1}\). [B06 substitution](B06_THREE_BLOCK_REDUCTION.md) · [E08 signed lift](E08_COMMON_PARTNER.md)

For the native ledger use the raw template \(A(L)Q(z)\). Deleting the 12 signed \(r\)-factors of \(Q(z)\) reaches \(s\). Deleting the six of \(A(L)\) reaches \(w_y\). Reverse the first set of erasures and follow the second. For the target ledger use \(A(v)Q(L)\). Deleting the eight signed \(h\)-factors of \(Q(L)\) reaches \(w_y\). Deleting the four of \(A(v)\) reaches \(yty^{-1}\). Reverse the first set of erasures and follow the second. The target ledger then conjugates by \(Y\) and inverts, recording the actual pairs
\[
 (h,\mathtt{yyXXyxY})\longrightarrow(h,\mathtt{yXXyx})
 \longrightarrow(h,\mathtt{XYxxY}).
\]
An erasure of \(gp^\sigma g^{-1}\) with current raw suffix \(D\) right-multiplies by \({}^{D^{-1}g}p^{-\sigma}\). The checker expands this as single-letter conjugations and inversions of the held word, one right multiplication of the partner and restoration of the held word. It replays each freely reduced based state with the CERT-E24 reducer. From the exact ordered K3 endpoint it also replays the 47 elementary E23 moves to \((\mathtt{xyxYXY},\mathtt{xxxYYYY})\), including the operand check at each of the five products. [E23 receipt](../../../05_certificates/numerics/e23_k3_control_receipt.json) · [E24 replay](../../../05_certificates/numerics/e24_seed_ledger_replay.py)

| Ledger | Conjugations | Inversions | Right multiplications | Peak based total / single | SHA-256 |
| --- | ---: | ---: | ---: | ---: | --- |
| \((r,s)\to(r,w_y)\) | 2,440 | 24 | 18 | 350 / 223 | `c9c7035858eceed445e1ccb6b29ee1fce2c8a3843f98e435742a1d162834cb93` |
| \((h,w_y)\to(h,t^{-1})\) | 369 | 9 | 12 | 154 / 137 | `0915b668c075ec15e2e964c8cfc6877f1d7fbdb9f348b7682c90f128b8afd961` |
| Exact K3 to exact AK(3) | 37 | 5 | 5 | 23 / 14 | `a483dc206afe28f09fdf89d6070b255b611e3e964022f6bd782db1e0acf44e41` |

The first two hashes cover the UTF-8 ledger objects with sorted keys, compact JSON separators and no terminal newline. The last covers the original E23 receipt bytes.

## A finite middle obstruction

Use the following row-major assignments in \(\mathbf F_5\).

| Word | Matrix |
| --- | --- |
| \(x\) | \((0,4,1,4)\) |
| \(y\) | \((0,2,2,2)\) |
| \(r\) | \((0,4,1,3)\) |
| \(h\) | \((3,4,3,1)\) |
| \(A(v)\) | \((4,1,4,0)\) |
| \(Q(z)\) | \((0,4,1,4)\) |

All are determinant one, and \(A(v)Q(z)\) maps to the identity. Direct evaluation of the reduced 137-letter word gives the same answer. The partner traces are \(3\) and \(4\). Inversion and conjugation preserve trace in \(\mathrm{SL}_2\), so the images of \(r,h\) cannot be conjugate up to sign in \(F(x,y)/\langle\!\langle w_y\rangle\!\rangle\).

The search took scalar or companion representatives of \(x\) up to \(\mathrm{GL}_2\)-conjugacy, and all determinant-one matrices for \(y\) in lexicographic row-major order. The two smaller fields had equal partner traces at all 18 and 120 tested pairs respectively. The first witness stopped the search at pair 728 in \(\mathbf F_5\), with 163 unequal-trace pairs tested to that point. This assignment sends E08's old partner to \((3,0,4,2)\). The E08 and E13 witnesses still kill their original partners but send \(w_y\) to \((7,6,6,10)\) over \(\mathbf F_{11}\) and \((2,25,11,22)\) over \(\mathbf F_{29}\), respectively.

## All signed stabilizers

Normalize the row with \(x\mapsto y^{-1}x^{6}\), \(y\mapsto x\). The explicit inverse sends \(x\mapsto y\), \(y\mapsto y^{6}x^{-1}\). The normalized cyclic word has row \((0,1)\), length 157, \(L_x=120\) and \(L_y=37\). Its signed class can only be preserved by a generator row matrix with rows \((\epsilon,j),(0,\delta)\), where \(\epsilon,\delta\in\{1,-1\}\), \(j\in\mathbb Z\). Test the lift \(x\mapsto x^\epsilon y^j,\ y\mapsto y^\delta\). Every other lift with those rows differs by an inner automorphism by Nielsen's abelianization kernel theorem for rank two. [Kassel–Reutenauer, v1, proof of Proposition 1.12, PDF p. 11](https://arxiv.org/pdf/math/0507219#page=11)

For successive cyclic \(x\)-letter signs \(s_0,s_1\) with intervening gap \(y^m\), the new exponent is \(\delta m+j(s_0+s_1)/2\). For opposite signs \(m\ne0\) by cyclic reduction, so the changed gap stays nonzero. A gap disappearing between equal signs leaves equal adjacent \(x\)-letters. Thus the \(x\)-letter count survives and the changed length equals \(L_x\) plus the sum of the absolute changed gap exponents. There is an equal-sign gap with \(m=0\). Preserving cyclic length therefore forces \(|j|\le37\), since this gap uses \(|j|\) of the total \(37\) allowed \(y\)-letters.

For all \(4(2\cdot37+1)=300\) lifts the checker compares the gap length with literal substitution and cyclic reduction. Only \(j=0\) preserves length for each of the four sign pairs. Exact least-rotation comparisons against both orientations give one signed-class match, \((\epsilon,\delta,j)=(1,1,0)\). The full stabilizer in the original free basis is \(\operatorname{Inn}(F_2)\). An inner transport acts by conjugation in the middle quotient, so the transported partners still have traces \(3\) and \(4\). If intermediate changes of basis occur, carry the held relator through the quotient isomorphisms. When the two ends return to the same signed class, the composite change is in this stabilizer. [E13 method](E13_FIRST_SURVIVOR.md)

## Comparison with the earlier middle classes

In the original basis the cyclic lengths at the old \(k=0\) and \(k=3\) inputs are 91 and 151, while the new cyclic length is 131. The new word is in a different signed automorphism orbit from every member \(w_1[r,h]^k\) of the earlier family. Both sides of such a comparison have normalized row \((0,1)\), so a signed-class identification would have one of the same generator row matrices. The gap argument preserves the normalized \(x\)-letter count for every lift.

For the old \(k=0\) class the normalized count is 92. For each orientation of \(C=[r,h]\), the normalized image of \(C^{\pm1}\) has the form \(PDP^{-1}\), with \(D\) cyclically reduced and containing 14 \(x\)-letters. Writing \(U\) for the normalized image of \(w_1\), the checker freely reduces \(UP\) to \(M\). The junctions of \(MD^2P^{-1}\) are all freely reduced. At \(|k|=1\) the only cyclic cancellation in \(MDP^{-1}\) is one \(X/x\) pair, giving 110 \(x\)-letters. The same free junctions and cyclic ends apply at every \(|k|\ge1\), yielding \(110+14(|k|-1)\). None of these counts equals 120. B06's other relative whiskers and intersection factors remain available, and the smooth type of the original minus sphere is open.

```sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e16_y_whisker.py
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e16_y_whisker.py --ledgers /tmp/sp4-nsv-e16-ledgers.json
```
