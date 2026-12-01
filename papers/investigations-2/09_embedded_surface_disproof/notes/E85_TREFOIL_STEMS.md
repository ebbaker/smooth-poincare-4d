# Changing the conjugating stem on the signed row-1 disk

1 December 2026. For Edward B. Baker III with OpenAI Codex, selected lead retained, precise serving metadata unavailable. Working derivation on 7c644bae2097. [Frozen question](../research-progress/handoffs/REQUEST_E85_E86_CHANGED_SOURCE_20261201.md) · [Physical control and stem conventions](E81_UPPER_RETURN.md)

Let the smooth oriented three-sphere be the signed nested corner-13 B level. Use the original old material arc \(\alpha\), reverse face return \(b\), and \(W=\alpha b\). Point-pushing its terminal point along a negative-face word \(d\) gives an embedded return arc. The projection of the rounded component into a spectator exterior, after filling the trial itself, represents \(Wd\). The homotopy square defining the push gives this multiplication order. Fixed collars can be chosen by restoring the terminal germ in a small disk after the push. All tests below use the whole component. Free conjugacy is necessary even if the seam of a proposed annulus is allowed to move. [Physical point-push construction](../02_standard_sphere_recognition/numerics/codex/row1_dot_push_check/README.md)

## A free-product restriction on all conjugating stems

In the exterior retaining the trefoil and upper curve their split diagram presents \(H*\langle G\rangle\), with \(H\) the trefoil group. The signed computation gives \(W,Y\in H\setminus\{1\}\). If \(g\notin H\), the full word \(WgYg^{-1}\) cannot be conjugate into \(H\). Indeed write \(g=h_0uh_1\), where \(h_0,h_1\in H\) and the nonempty reduced middle word \(u\) begins and ends in the other factor. Conjugate the product by \(h_0^{-1}\). In
\[
(h_0^{-1}Wh_0)\,u\,(h_1Yh_1^{-1})\,u^{-1}
\]
every indicated junction is reduced, including the cyclic junction. Every positive power has unbounded reduced length, whereas powers of a fixed conjugate of an element of \(H\) have uniformly bounded length. In particular every stem to the *same single upper meridian*, in either direction, gives \(g=YZ_7\notin H\) by the upper exponent. Changing that stem alone cannot rescue this candidate. Words having zero upper exponent can also be covered when their reduced form for \(g\) leaves \(H\). The assertion concerns face words \(gYg^{-1}\). [Signed presentation](E81_UPPER_RETURN.md) · [Hatcher, §1.2, pp. 41–42, reduced words](https://pi.math.cornell.edu/~hatcher/AT/ATch1.pdf)

## Repeated turns through puncture 5

Let \(X\) run from 2 by its 11 spoke, along the reverse collar to 46, then along the spoke to 5, with the positive trefoil meridian there. Retain the old positive \(Y\) at 6. For each integer \(n\), take the point push along \(d_n=X^nYX^{-n}\). All use the original two stems and fixed endpoints. In the trefoil group use the following integral matrices with determinant one. The three positive Wirtinger relations are \(B=C^{-1}AC, A=B^{-1}CB, C=A^{-1}BA\). Direct multiplication verifies them for
\[
 A=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
 B=\begin{pmatrix}1&0\\-1&1\end{pmatrix},\qquad
 C=\begin{pmatrix}2&1\\-1&0\end{pmatrix}.
\]
The signed paths give \(X=C, Y=C^{-1}AC=B\) in this representation, and \(W=C^{-1}BA^{-1}C=\left(\begin{smallmatrix}4&1\\-5&-1\end{smallmatrix}\right)\). This also verifies nontriviality of \(W,Y\) used above. Writing \(N=C-I\) gives \(N^2=0\). Since \(C^n=I+nN\), including negative \(n\), the full trial has trace
\[
 \operatorname{tr}(WB)+n\operatorname{tr}\bigl(W(NB-BN)\bigr)
          -n^2\operatorname{tr}(WNBN)=2-3n-n^2 .
\]
Every conjugate of the positive meridian at 17 has trace 2 in this actual representation into \(SL_2(\mathbb Z)\). Equality forces \(n=0,-3\). The joint old-dot test deals with zero. [Original trefoil labels and stem reads](../02_standard_sphere_recognition/numerics/codex/row1_dot_push_check/README.md) · [Joint old-turn comparison](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md)

At \(n=-3\) retain the rim and trefoil. In the fourteen-generator signed Wirtinger presentation of E03cw the physically based \(W,Y\) and meridian at 17 are recorded separately. Here \(X=g_{22}\) and the control is a conjugate of \(g_{48}\). A representation into \(S_5\) maps \(Wg_{22}^{-3}Yg_{22}^{3}\) to the four-cycle \((1\,4\,5\,2)\), fixing 3. It maps \(g_{48}\) to \((1\,5)(2\,3\,4)\). The verifier lists all fourteen generator images, checks every original relation, checks \(WY\) against the physically based meridian, and evaluates the changed word. The old long-return certificate and the new certificate use different assignments. The exceptional placement therefore fails even under free conjugacy with the rim retained. [Original rim presentation and paths](../02_standard_sphere_recognition/numerics/codex/row1_pierced_rim/README.md) · [Exact certificate](../numerics/codex/e85_trefoil_stems.py)

Together these arguments exclude a clean one-trefoil-piercing disk for every integer in this particular face family. For \(n\ne0,-3\) the trefoil alone detects failure. At \(-3\) the certificate uses the rim. At zero the previous obstruction uses the capped old dot and the upper curve together with the rim and trefoil. The physical postband disk, the other dot material, both rails, the full seams, bands, cap slots and all handles are carried by the original ledger. No pushed disk or cancellation is inferred. [Marked ledger](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md)
