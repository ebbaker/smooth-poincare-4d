# NSV-E37 · A finite-image obstruction for every integer whisker

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen execution recommendation is gpt-6.2-sol/ultra. Actual serving model and effort are unavailable. The source is \(\mathtt{7d7a0b949290}\) with the second-horizon E22/E25/E26 evidence and E30. This is the unmarked rank-two comparison at the two prescribed switches on the original coordinate-framed minus sphere. [Frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Exact checker](../numerics/e37_surviving_progression.py)

An image in \(\mathrm{SL}_2(\mathbf F_{49})\) kills the actual middle word \(w_j\) for every \(j\equiv 2\pmod3\) and separates the partners up to conjugacy and inversion. The two earlier images for \(0,1\pmod3\) complete the comparison for every \(g=y^j,d=1\), including both \(j=17\) and \(j=-37\). This combines exact witnesses with the independently replayed E25/E26 full stabilizer.

## The new orbit

Use \(r=\mathtt{XyyxYYY}\), \(h=\mathtt{XyyyxYYYY}\) in \(F(x,y)\) with uppercase inverse letters. Define \(v=h\,{}^yh\), \(z=r^{-1}\,{}^y(r^{-1})\,{}^{y^2}(r^{-1})\), \(A(q)=q^{-1}x^2qx^{-2}\) and \(T(q)=qx^{-2}qx\), with \({}^q f=qfq^{-1}\). The actual middle word is \(w_j=A(v)z^jT(z)z^{-j}\). Write \(D=\rho(A(v)), U=\rho(T(z)), Z=\rho(z)\) in the finite image. The condition \(\rho(w_j)=I\) is exactly \(Z^jUZ^{-j}=D^{-1}\). [B06 middle formula](B06_THREE_BLOCK_REDUCTION.md) · [E22 finite-image criterion](E22_INTEGER_WHISKERS.md)

Let \(\mathbf F_{49}=\mathbf F_7[u]/(u^2+1)\), a field since the squares in \(\mathbf F_7\) are \(0,1,2,4\). Encode \(a+bu\) as \(a+7b\), with \(0\le a,b<7\). The following row-major tuples use that encoding. In each row the checker evaluates the exact group word and verifies determinant one.

| Word | Matrix |
| --- | --- |
| \(x\) | \((0,6,1,17)\) |
| \(y\) | \((4,13,46,24)\) |
| \(r\) | \((5,33,23,46)\) |
| \(h\) | \((29,0,3,12)\) |
| \(z\) | \((13,1,26,44)\) |
| \(A(v)\) | \((9,35,32,16)\) |
| \(T(z)\) | \((40,37,45,41)\) |

The ordered orbit \(U,ZUZ^{-1},Z^2UZ^{-2}\) is
\[
 (40,37,45,41),\quad (38,41,40,36),\quad (16,14,24,9).
\]
The entries are distinct and \(Z^3=-I\), so the period is three. The last entry is \(D^{-1}\). The checker directly evaluates the freely reduced words at \(j=2,-1,17,-37\) to \(I\), and the two other residues to nonidentity. The traces of \(r,r^{-1}\) equal \(2+6u\), and those of \(h,h^{-1}\) equal \(6+5u\). The derived subgroup contains the images of \(c=[x,y]\) and \(xcx^{-1}\). Their bracket is \((21,34,38,35)\), which certifies a nonmetabelian image.

## Complete integer coverage

The exact checker also re-evaluates the two earlier assignments in E22. The three witnesses already cover all integers modulo 3, so no enlarged modulus or entire residue sieve is required.

| \(j\bmod3\) | Field | Image of \(x\) | Image of \(y\) | Partner traces |
| ---: | --- | --- | --- | --- |
| 0 | \(\mathbf F_{17}\) | \((0,16,1,11)\) | \((0,4,4,5)\) | \(11,7\) |
| 1 | \(\mathbf F_5\) | \((0,4,1,4)\) | \((0,2,2,2)\) | \(3,4\) |
| 2 | \(\mathbf F_{49}\) | \((0,6,1,17)\) | \((4,13,46,24)\) | \(2+6u,6+5u\) |

At each index the corresponding quotient \(F/\langle\!\langle w_j\rangle\!\rangle\) therefore has partners in distinct signed conjugacy classes. The E26 stabilizer proof extends this exclusion to relative basis changes preserving the signed held class of each \(w_j\). The outer comparisons still hold for all these middle words. The obstruction applies to the prescribed middle block with \(g=y^j,d=1\). Other relative whiskers, perturbations by \(d\in N_r\cap N_h\), other switches and the smooth type remain open. [E22 assignments](E22_INTEGER_WHISKERS.md) · [E25 signed stabilizers](E25_FAMILY_STABILIZERS.md) · [E26 independent replay](../reviews/E26_FAMILY_STABILIZER_REPLAY.md)

## Search and reproducibility

The bounded search tried companion matrices over the odd primes from 23 to 109, then the fields of orders \(8,64,125,27,49\), and stopped on the full-progression witness in the last field. It chose at most one \(y\) for each trace triple \((\alpha,\beta,\gamma)=(\operatorname{tr}x,\operatorname{tr}y,\operatorname{tr}(xy))\), with \(x=\left(\begin{smallmatrix}0&-1\\1&\alpha\end{smallmatrix}\right)\). Writing \(y=(a,b,c,d)\), it takes \(d=\beta-a\), \(k=\gamma-\alpha d\), and \(b=k+c\); the determinant condition is \(c^2+kc=ad-1\). The search skipped triples with \(\alpha^2+\beta^2+\gamma^2-\alpha\beta\gamma=4\), then tested distinct partner traces and exact conjugation orbits on the constructed matrices. This search supplies a direct certificate. The prime-field trials also produced partial congruences, which are superseded by the three-row cover.

The Python checker runs directly on the literal words with optional regeneration of the successful restricted search in \(\mathbf F_{49}\). The regenerated search stopped at representative 41,019 in 15.4 seconds with Python 3.10.0 on arm64 macOS.

~~~sh
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e37_surviving_progression.py
python3 -B papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/numerics/e37_surviving_progression.py --search
~~~
