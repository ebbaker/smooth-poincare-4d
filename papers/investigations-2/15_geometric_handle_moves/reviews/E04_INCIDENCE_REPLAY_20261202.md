# SP4-GHM E04 · Auxiliary signs and geometric incidence

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The register selects GPT-6.2 Astra at ultra effort for the lead and GPT-6.2 Sol at ultra effort for bounded E work. The examiner launch specified gpt-6.2-sol with ultra effort. The runtime identifies Codex in the GPT-6 family. The actual serving variant, effort and tier are unavailable. Checkout `f2025325bd03323e2e1ec3e1657fd425061109bc` with the frozen R01 request in the working tree (SHA-256 prefix `60a42b55c5eadf04`). Shared geometric inputs are SHC E14 (`229eb68728d3d3e0`), E23 (`f9e40e8b3c30b7fb`) and E24 (`003088ddd3a8cefc`). This review reconstructs the determinant calculation and its controls. The existence of the nine-point representative is inherited. [Frozen E04 request](../research-progress/handoffs/INITIAL_THEORY_REQUESTS_20261202.md) · [E14](../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E14_COLUMN.md) · [E23](../../08_last_circle_proof/03_smooth_handle_cancellation/notes/E23_UPPER.md) · [E24](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E24_LAST_REVIEW.md)

## Count for the specified moves

Use ordered, oriented belts as rows and ordered, oriented attaching spheres as columns in an oriented smooth four-dimensional level of a five-dimensional relative $2/3$ handle presentation. The two lists have the same finite size $r$. Assume all counted intersections are transverse. For a point $p$ in the finite set $P_{ij}$ of intersections of row $i$ and column $j$, write $\epsilon(p)\in\{\pm1\}$ for its local oriented intersection sign and $a(p)\in\{\pm1\}$ for its freely assigned auxiliary sign. Set

\[
G_{ij}=\sum_{p\in P_{ij}}\epsilon(p),\qquad
M_{ij}=\sum_{p\in P_{ij}}w(p),\qquad
w(p)=\epsilon(p)a(p),\qquad n_{ij}=|P_{ij}|.
\]

In particular $M\equiv G\pmod 2$ and $|M_{ij}|\le n_{ij}$. The marks restrict where a geometric move can occur. The matrix uses only the point data on the resulting levels.

* A clean copy slide adds a pushed-off donor row or column to the recipient, with one geometric orientation multiplier $s\in\{\pm1\}$ and one common auxiliary multiplier $t\in\{\pm1\}$ across that copy. Old incidences and tags persist. The copy has no other belt–attachment points from its band. Each copy of $p$ has geometric sign $s\epsilon(p)$ and auxiliary sign $ta(p)$, so the slide adds $st$ times the donor row or column to the recipient in $M$. A deletion of an opposite geometric pair in one entry preserves $M$ if its two auxiliary signs agree. Such a deletion can be accounted for after forming the copy. A compatible creation has the same property. Orientation changes and reorderings act by signed permutations.
* A split birth inserts the singleton of the local cancelling pair. With its two off-diagonal blocks zero, this gives $M\oplus[u]$ with $u\in\{\pm1\}$ regardless of the newborn point's tag.
* A death has a **single actual transverse pivot point** $q$, with weighted sign $u=w(q)\in\{\pm1\}$. After reordering, write $M=\begin{psmallmatrix}P&b\\c^{\mathsf T}&u\end{psmallmatrix}$. The specified column clearing uses one copy of the pivot upper sphere for each point $p$ in the pivot row on a surviving upper sphere. To pair the copied $q$ with $p$, the copy's geometric multiplier is $s=-\epsilon(p)\epsilon(q)$ and its auxiliary multiplier is $t=a(p)a(q)$. Then the copied intersection in the pivot row has geometric sign $-\epsilon(p)$ and tag $a(p)$. The clearing preserves weighted incidence at the removed pair, and the other copied incidences use the single multiplier $st=-w(p)u^{-1}$. Summing over $p$ gives $P-bu^{-1}c^{\mathsf T}$. Row clearing gives the same Schur complement. This calculation assumes that the prescribed clearances are geometric, and that transport after cancellation carries the remaining intersections and their tags with no further changes. An algebraic entry of modulus one by itself says nothing about geometric clearance or framing.

The copy operations preserve the determinant, and the births and deaths preserve its modulus. For the death, use column clearing algebraically to obtain

\[
\det M=u\,\det(P-bu^{-1}c^{\mathsf T}).
\]

Thus, in every finite sequence of these operations and compatible pair moves, $|\det M|$ stays fixed. At a rank-one endpoint with $N$ actual intersections, $N\ge |\det M_{\rm in}|$. If $r>1$ survives, the Leibniz formula gives $|\det M_{\rm fin}|\le\prod_i\sum_j n_{ij}\le (N/r)^r$ for $N=\sum_{ij}n_{ij}$. The linear bound by $N$ is specific to rank one. With the convention $\det(\varnothing)=1$, a clean sequence ending at rank zero requires initial determinant modulus one.

For the SHC E23 representative with five positive and four negative $A/B$ crossings, choose $a(p)=\epsilon(p)$ on each of the nine actual points. This gives $M=[9]$. After the local split birth choose the new point's tag to give $M={\rm diag}(9,1)$, with its geometric sign taken positive. Every rank-one endpoint in the stated class has at least nine crossings, and elimination of the added split pair attains nine. This sharpness holds on the prescribed original nine-point input even when the rank-one endpoint may lie on a changed cut. There is no auxiliary sign on the independent sphere $T$ in this matrix. [Native placement and scope](../research-overview/OVERVIEW.md#the-first-native-comparison)

## Opposite pairs with different auxiliary signs

Suppose an opposite geometric pair in entry $(i,j)$ is removed with different auxiliary signs. Its two weighted signs agree, say with value $w$. Then $M'=M-2wE_{ij}$, where $E_{ij}$ is the matrix unit, and expansion in that entry gives the exact signed change

\[
\det M'-\det M=-2w\,C_{ij}(M),\qquad
C_{ij}(M)=(-1)^{i+j}\det M_{\widehat i,\widehat j}.
\]

The complementary cofactor is the same on either side of that one change. The reverse creation has the opposite increment. For a finite sequence with these departures allowed along with the clean moves, let $S$ be the sum of the absolute cofactors evaluated at the corresponding events. If more than one pair changes, order the changes and use the matrix at each event. The reverse triangle inequality and telescoping yield

\[
\bigl|\,|\det M_{\rm fin}|-|\det M_{\rm in}|\,\bigr|\le 2S,
\qquad N_{\rm fin}\ge \max\{0,|\det M_{\rm in}|-2S\}\quad\text{in rank one}.
\]

For the native tag assignment this requires $S\ge(9-m)/2$ for a rank-one endpoint with $m\le9$ actual points. An improvement to seven or fewer requires $S\ge1$, and one actual crossing requires $S\ge4$. Complete death requires $S\ge4$ by the empty determinant convention. These are lower bounds on the cofactor sum. A bound on the number of incompatible deletions follows if their absolute cofactors have a separate upper bound. At rank one each cofactor equals one.

## Sharpness and the failure of an unweighted budget

For any odd $k\ge3$, consider two split pairs with positive geometric algebraic incidence $+1$ in each diagonal entry and respective actual counts $k$ and $3$. Take $a=\epsilon$ for every point. Then $G=I_2$ and $M={\rm diag}(k,3)$. Delete an opposite geometric pair in the second block, leaving its positive singleton. This is one incompatible event, with cofactor $k$. The matrix becomes ${\rm diag}(k,1)$ and the split unit death leaves $k$ actual points. The determinant modulus falls from $3k$ to $k$, so the loss $2k$ attains the cofactor bound. The estimate $N_{\rm fin}\ge 3k-2$ based on a cost of two per event fails.

The widened second pair can be made in a ball around a split singleton. Choose local coordinates $(x,y,z,v)$ with the belt at $z=v=0$ and the transverse attaching disk the graph $(s,0,s,t)$. Replace the graph locally by $(s,0,s+\rho(t)(f(s)-s),t)$, where $\rho=1$ near zero and has small compact support. Choose $f$ equal to $s$ near the ends of the graph patch, with three simple zeros of signs $+,-,+$. For instance, use a scaled cubic $s(s^2-\delta^2)$ near its three roots and interpolate through strictly positive values on the right and strictly negative values on the left to the function $s$. Linear interpolation in the graph coordinate yields an isotopy of the patch relative to its boundary. It keeps the surface embedded because $(x,v)=(s,t)$ still parametrizes the patch. Reversing it removes the extra pair and restores the literal split attaching sphere, with its framing transported by the isotopy. The other summand is disjoint from the ball. In particular one may use the actual nine-point SHC representative for the first pair ($k=9$) and take the enlarged configuration as the start of this control. This start already has three points in its second block.

One can also see the same failure **starting at the native numerical ledger**. From $(G,M)=(I_2,{\rm diag}(9,1))$, add row 2 to row 1, then add row 1 to row 2 three times, each with geometric and auxiliary multipliers $+1$. This gives

\[
G=\begin{pmatrix}1&1\\3&4\end{pmatrix},\qquad
M=\begin{pmatrix}9&1\\27&4\end{pmatrix}.
\]

The first entry still consists of the original nine points. One incompatible deletion there makes $M_{11}=7$ with $G$ fixed, and the cofactor is $4$, giving $\det M=1$. The actual singleton at $(1,2)$ is the copy of the original birth point. Its stipulated Schur pivot leaves the scalar geometric and weighted sums $3-4\cdot1=-1$ and $27-4\cdot7=-1$, respectively. The remaining points of auxiliary sign $+1$ have signed sum $-1$ and those of auxiliary sign $-1$ have signed sum zero. Formal deletion of opposite pairs within each auxiliary class reduces this ledger to one negative point. The corresponding unweighted estimate would demand at least seven. This last ledger only tests the combinatorial rules. It supplies neither the clearance bands nor the compatible and incompatible deletions on the native marked trace.

## Consequence for the geometric question

For a specified movie with verified copy and pivot transport, the bound rules out a strict nine-point improvement by compatible moves alone. It also tests any proposed cofactor budget. A clean movie retaining or transferring all nine points passes this test without any need to compare its cut to the original cut. A proposed actual removal of two originally opposite crossings must be checked for its geometry. Those opposite signs necessarily have different initial auxiliary signs in the assignment used here, so direct removal is outside the clean class and contributes precisely the calculated error.

The auxiliary signs depend on the initial choices and the transfer rule. The same nine-point configuration has weighted determinant $1$ if all tags are $+1$. Reversing the supported graph isotopy in the split control changes weighted determinant along a legitimate geometric move when tags differ. Thus $|\det M|$ measures the decorated move class. The first additional input needed for a stronger obstruction is a geometric reason that every proposed marked simplification admits a compatible lift, or an independent geometric upper bound on its cofactor sum. The ledger itself gives no existence of such a lift or estimate. It contains no criterion for an embedded Whitney disk, the fixed-cut framed isotopy, or the comparison of the two end maps. [E24 fixed-cut target](../../08_last_circle_proof/03_smooth_handle_cancellation/research-progress/handoffs/RETURN_E24_LAST_REVIEW.md#exact-last-pair-target-and-alternatives)
