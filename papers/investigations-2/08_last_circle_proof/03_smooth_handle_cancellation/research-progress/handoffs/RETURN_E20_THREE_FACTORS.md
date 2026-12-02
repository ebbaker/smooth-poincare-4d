# SP4-SHC-E20 · A three-factor identity in the fixed complement

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, launcher-configured GPT-6.2 Sol with ultra effort. Serving details beyond the launch configuration are unavailable. Bounded execution under [E20](REQUEST_E20_THREE_FACTORS.md), SHA-256 prefix 2a18eac7176c6ba6, on repository baseline 63512a30ce67 and [E17](../../notes/E17_FINAL_DUAL.md), SHA-256 prefix e1174e5379714f23. The complement and its marked meridians are the E17 input in the smooth oriented setting.

## Exact witness

Write \(Q=\langle x,y\mid yx^2y^{-1}=x^3\rangle\), with \(m=x^{-1}y^2xy^{-3}\). The ordered signs are \((+1,-1,-1)\), and the conjugating words are \(x^{-1},x^2yx,x^{-3}\), of lengths \(1,4,3\). The identity in \(Q\) is
\[
m=(x^{-1}yx)\,\big((x^2yx)y^{-1}(x^2yx)^{-1}\big)\,(x^{-3}y^{-1}x^3).
\]
For a direct check, expand and freely cancel to get the first line below. Apply \(x^3y=yx^2\) on the second line, \(y^{-1}x^3=x^2y^{-1}\) on the third, and \(y^{-1}x^{-3}=x^{-2}y^{-1}\) at each of the final two steps.
\[
\begin{aligned}
\text{product}
&=x^{-1}y x^3 y x y^{-1}x^{-1}y^{-1}x^{-5}y^{-1}x^3\\
&=x^{-1}y^2 x^3 y^{-1}x^{-1}y^{-1}x^{-5}y^{-1}x^3\\
&=x^{-1}y^2 x^3 y^{-1}x^{-1}y^{-1}x^{-3}y^{-1}\\
&=x^{-1}y^2 x^3 y^{-1}x^{-3}y^{-2}\\
&=x^{-1}y^2 x y^{-3}=m.
\end{aligned}
\]
Each equality retains the literal based word in \(Q\). A second exact free-word check applied the same four substitutions and reproduced the spelling \(\mathtt{XyyxYYY}\), with capitals denoting inverses.

The discovery enumerated freely reduced conjugators of length at most four and pruned by the affine representation \(x:z\mapsto z+1,\ y:z\mapsto 3z/2\) on \(\mathbb Q\). For each ordered choice of the first two conjugators in sign order \((+,-,-)\), the affine translation coordinate fixed the required third translation. Direct Britton reduction of the candidate product times \(m^{-1}\) checked each surviving triple. The search stopped at the first witness, on the 400th exact check. The displayed substitution sequence verifies it independently of the search.

## Consequence and scope

The height homomorphism \(x\mapsto0,\ y\mapsto1\) makes the signed factor count equal to \(-1\) and the unsigned count odd. The E17 cyclic-length comparison excludes one factor, so three is the exact minimum for this signed meridian factorization in \(Q\). In E17's drilled complement, the identity provides a relation for a four-boundary planar map with boundary words \(m^{-1},y,y^{-1},y^{-1}\) and the displayed conjugating paths. Capping its boundaries with normal fiber disks yields a sphere map with one positive crossing at \(A\) and three crossings at \(T\) of signs \(-,+,+\), using E17's positive meridian orientations and the opposite orientations on the cap and planar boundaries. The next geometric question would require an embedded framed attaching sphere with the required relative data. [E17, fixed peripheral identifications and the length obstruction](../../notes/E17_FINAL_DUAL.md)
