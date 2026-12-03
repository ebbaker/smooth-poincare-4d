# SP4-ACP-E01 · The proposed midpoint \((Hx,xHx)\)

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra, ultra. Requested bounded helper GPT-6.2 Sol, ultra. The helper inherited the active Codex route. The runtime identifies the GPT-6 family, with the independently served variant, effort and tier unavailable. Base checkout 25a39d80f080d30d889651fe044e2356d4992442. The [frozen request](../research-progress/handoffs/B02_CONTEST_AND_CERT_REQUEST_20261202.md) has SHA-256 b557f9f178161cbb05806d3760ea18f9a27266b63813e8958a81fde693abe758. The [R01 register](../research-progress/REGISTER.md#r01--2-december-2026--exact-cost-for-a-held-relator) and [D05](../reviews/D05_HELD_RELATOR_AND_FAMILY_20261202.md) and [D06](../reviews/D06_MANUSCRIPT_COMPARISON_20261202.md) supplied the normalization and projected edge-chain method. All new calculations below are by hand.

**Result.** After \((Hx,xHx)\), the second product in the \(x\)-slot fails for every whisker, even before testing restoration of the \(H\)-slot. A projected edge count excludes any two-product change from \(x\) to \(V\) with \(K=Hx\) held, including an arbitrary first whisker for the \(x\)-slot product. The variable-midpoint equations below retain arbitrary first whiskers in both slots.

## Ordered itinerary

In the fixed marked free group \(F(x,y)\), write \({}^{a}w=awa^{-1}\) and \([u,v]=uvu^{-1}v^{-1}\). Set
\[
H=xyxy^{-1}x^{-1}y^{-1},\qquad V=x[H,y]^3.
\]
Start at \((H,x)\) and seek \((H,V)\) in the same order. Independent inversions and conjugations are free. A normalized product right-multiplies one word by a signed conjugate of the current other word. This uses the inversion, multiplication and conjugation operations of Andrews–Curtis, §1, pp. 192–193. [Original printing](https://scispace.com/pdf/free-groups-and-handlebodies-1ftppv9dqq.pdf#page=1)

For the schedule \(A,B,B,A\), let \(e,f\) be the signs of the initial products in \(A,B\). The exponent rows \(h=(1,-1)\), \(u=(1,0)\) are independent. If the third product has sign \(g\), the final \(B\)-row is \(u+(f+g)(h+eu)\). Its equality to \(\pm u\) forces \(g=-f\) and the positive terminal sign. If the last product has sign \(i\), the final \(A\)-row is \(h+(e+i)u\), forcing \(i=-e\) and the positive terminal sign. This allows arbitrary conjugations and orientations before normalizing, as in [D06](../reviews/D06_MANUSCRIPT_COMPARISON_20261202.md#cost-schedules-and-marking).

## Failure at the second product in \(B\)

The named initial products give \((H,x)\to(K,x)\to(K,L)\) with \(K=Hx\), \(L=xK=xHx\). The requested third move from \((K,L)\) gives \((K,xK\,{}^{c}K^{-1})\) for \(c\in F\). A necessary endpoint condition is \(xK\,{}^{c}K^{-1}={}^{p}V\) for some \(p\in F\). The stronger two-product test allows \(x\,{}^{b}K\,{}^{c}K^{-1}\) on the left for arbitrary \(b,c\). It is the two-face case of the fixed-\(K\) signed annular area criterion. [D05](../reviews/D05_HELD_RELATOR_AND_FAMILY_20261202.md#the-exact-cost-formula) · [Gillis–Riley, First View, §§2.2–2.3](https://doi.org/10.1017/S1446788726101724)

Map \(F\) to \(G=C_7\rtimes C_3\) by using \(x,s\) in \(G\) with \(x^3=s^7=1\), \(x^{-1}sx=s^2\), and \(y=x^{-1}s\). The action is well defined because \(2^3\equiv1\bmod 7\). Here \((xy)^2=s^2=yx\), so \(yxy=x^{-1}yx=x^2yx\). This gives \(xyx=x^{-1}(yxy)\), whence \(H=x^{-1}\) and \(K=1\) in \(G\). Also
\[
[H,y]=[x^{-1},x^{-1}s]=x^{-1}[x^{-1},s]x=s^2,\qquad V=xs^6
\]
in \(G\). In particular, the image of \(V\) is conjugate to \(x\) and the chain count supplies the additional obstruction.

An orbit under left multiplication by \(\langle x\rangle\) is specified by \(j\in\mathbb Z/7\), the exponent in the normal form \(x^m s^j\). Right \(x,x^{-1},y,y^{-1}\) act on these indices by \(2j,4j,4j+1,2j-2\), respectively. For a word path, count \(y\)-edges in the orbit of their positive starts, adding \(E_j\) for a positive traversal from \(j\) and subtracting \(E_j\) for a negative traversal ending at \(j\). The \(E_j\) form the standard basis of \(\mathbb Z^7\). Free cancellation preserves this vector.

The projected \(y\)-chain of \(H\), or of \(K\), from orbit \(j\) is
\[
F(j)=E_{2j}-E_{4j+2}-E_{4j}.
\]
Indeed the orbit sequence for \(K\) is
\[
j\longrightarrow 2j\longrightarrow j+1\longrightarrow 2j+2
\longrightarrow 4j+2\longrightarrow 2j+1\longrightarrow 4j\longrightarrow j .
\]
Define \(\lambda(C)=C_0-C_3\). The values of \(\lambda(F(j))\) for \(j=0,\ldots,6\) are \(0,0,1,-1,0,-1,1\). On a conjugate of \(K^{\pm1}\) the whisker retraces its projected path because \(K\) maps to \(1\). The remaining contribution is \(\pm F(j)\) for its orbit \(j\), with \(\lambda\) of absolute value at most one. The leading \(x\) has no \(y\)-edges. Thus the left side of the necessary endpoint equation has \(|\lambda|\le2\).

For the right side write \(\bar p=x^m s^j\) for the image of \(p\). Its group image must be \(x\), so \(\bar p V=x\bar p\) in \(G\). The left side of the latter equality has orbit \(2j+6\) and the right side has orbit \(j\). This forces \(j=1\). The segments \(p,p^{-1}\) in \({}^{p}V\) cancel in the projected \(y\)-chain because \(V\) ends at \(x\bar p\), in the same orbit as \(\bar p\). To compute the remaining path, \(x\) at orbit \(1\) reaches orbit \(2\), and each \([H,y]\) takes its starting orbit \(j\) to \(j+2\). From orbit \(j\), its projected \(y\)-chain is
\[
F(j)+E_{4j}-F(4j+2)-E_{j+2}.
\]
Here the \(H^{-1}\) traversal from \(2j+1\) reverses the \(H\) traversal from \(4j+2\). The three repetitions therefore give

| Starting orbit | Projected \(y\)-chain of \([H,y]\) |
| --- | --- |
| \(2\) | \(E_0+E_5-E_3-E_6\) |
| \(4\) | \(E_2-E_6\) |
| \(6\) | \(E_6-E_3\) |

Their sum \(E_0+E_2+E_5-2E_3-E_6\) has \(\lambda=3\). This is incompatible with the bound of two. In the named itinerary the first \(B\)-whisker is trivial and \(\lambda(F(0))=0\), so its corresponding bound is one. In either case \((K,x\,{}^{b}K\,{}^{c}K^{-1})\) cannot be rebased to a pair with \(V\) in slot \(B\), and slot \(B\) has no further products in the schedule.

## Coupled equations for the variable midpoint

Allow all first and second whiskers and keep \(e,f\in\{1,-1\}\). In normalized based representatives put
\[
\begin{aligned}
K &= H\,{}^{a}x^e,& L &= x\,{}^{b}K^f,\\
M &= L\,{}^{c}K^{-f},& N &= K\,{}^{d}M^{-e}.
\end{aligned}
\]
The terminal constraints are \(M={}^{p}V,\ N={}^{q}H\). Equivalently, with \(r=cb^{-1}\) and \(t=dp\), the two equations are
\[
x^{-1}{}^{p}V=[{}^{b}(H\,{}^{a}x^e)^f,r],\qquad
H\,{}^{a}x^e={}^{q}H\,{}^{t}V^e .
\]
The same \(a\) and sign \(e\) occur in both equations. The first follows from \({}^{c}K^{-f}={}^{r}({}^{b}K^f)^{-1}\). The second follows from \(K\,{}^{dp}V^{-e}={}^{q}H\). A solution of these equations yields the ledger with \(c=rb,\ d=tp^{-1}\) and endpoint rebasings \(q^{-1},p^{-1}\) in \(A,B\). To replay in reverse, first conjugate the terminal words by \(q,p\). Then apply the products with signs \(e,f,-f,-e\) and whiskers \(d,c,b,a\), in that order. They return \((N,M)\to(K,M)\to(K,L)\to(K,x)\to(H,x)\). Each normalized product can be realized by temporarily conjugating and orienting the other slot and restoring its based word after multiplication.

The first equation supplies a genus-one necessary condition on the two oriented boundary words \(V,x^{-1}\) by expressing their based product, after conjugating by \(x\), as one commutator. The second requires restoration using the same \(K\) in the four-product ledger. The projected count above covers the stated \(K=Hx\) and this packet leaves the variable \(K\) equations for B02.
