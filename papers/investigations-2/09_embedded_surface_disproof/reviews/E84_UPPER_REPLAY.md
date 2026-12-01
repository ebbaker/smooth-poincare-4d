# E84a · Independent replay of the upper-puncture return

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex at `7c644bae2097`. The frozen request specified a bounded `gpt-6.2-sol`/ultra reader. Actual serving telemetry was unavailable. The comparison uses the oriented smooth regular three-sphere of signed #75, with the row-1 disk, the nested corner-13 B surgery and the carried disk oriented by the printed rim. The ordinary-precision qualification on the original exterior identification applies. [Frozen request](../research-progress/handoffs/REQUEST_E81_UPPER_PUNCTURE_20261201.md) · [Signed transport and handle ledger](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md)

The whole new rounded return has cyclically reduced length four in the free product of the trefoil group and the upper meridian group. The actual positive meridian at 17 lies in a conjugate of the trefoil factor. A transverse spanning disk for this return with the upper saddle clear needs at least three trefoil piercings. Under a single push retaining the original punctures, this means at least eight trefoil hits on the pushed disk.

## Signed read of the stem and the old access

Use travel order for path products and use $j=o^{-s}io^s$ for an undercrossing with printed sign $s$. I read the four oriented cycles and opposite-strand mates directly from the move-4 signed PD. For the projection retaining only $m,\gamma_u$, write $A,B,C$ for the positive trefoil meridians on arcs starting at the underpasses 16, 10 and 21. The three positive self-crossings give $A=B^{-1}CB$, $B=C^{-1}AC$ and $C=A^{-1}BA$. The upper component has no mixed crossing with $m$ and no self-crossing in this reduced chart. Its one positive meridian $G$ is a free generator. Thus the reduced exterior group is $H*\langle G\rangle$, where $H$ is the trefoil group on $A,B,C$. [Move-4 signed chart, SHA-256 `0c3df4ff655b9d17`](../02_standard_sphere_recognition/numerics/codex/row1_move4_face_replay/receipt.json) · [Wirtinger presentation, Przytycki, Theorem 3.9](https://arxiv.org/pdf/math/0608172#page=17)

The arc $\alpha$ goes from $2^-$ to $3^+$ on the old printed material, and $b$ runs back along the reverse inner collar. The $Y$ and $Z_7$ stems share the spoke from 2 to the rim at `11.1`. Reading a sufficiently close collar copy and its connections to the punctures gives the following underpasses.

| Path | Ordered underpasses among $m,\gamma_u$ | Word |
| --- | --- | --- |
| $\alpha$, between the spokes at 11 and 4 | $18.0^-,17.0^+$ | $C^{-1}B$ |
| $b$, reverse from 4 to 11 | $20.0^-,2.0^+$ | $A^{-1}C$ |
| Stem to 6, forward to `3.3`, then inward | $2.0^-$ | $C^{-1}$ |
| Stem to 7, forward to `41.1`, then inward | $2.0^-,20.0^+$ | $h=C^{-1}A$ |

The signs in the table are for travel direction. The forward rim is over the upper saddle at `44.1`, `43.3` and `41.1`. The last spoke uses the inward half of the open directed upper edge `42.3→41.0`, from its 41 end to its midpoint. The upper height runs from $+1$ at 42 to $-1$ at 41. This is the up-normal lobe, and the printed intersection at 7 has sign $-1$. The spoke lies above the upper strand until it reaches the puncture. It adds no approach crossing. Small normal offsets at the rim and rounding within the lobe preserve the framed-strand height orders. The branch at 6 similarly approaches the positive trefoil meridian on the $A$-arc. Therefore
\[
Y=C^{-1}AC,\qquad Z_7=hG^\epsilon h^{-1},\qquad \epsilon\in\{1,-1\}.
\]
Here $\epsilon=+1$ uses the positive meridian of $\gamma_u$, which is the negatively oriented turn on $D$ at $7^-$. The result is independent of the sign chosen for the upper turn. [Two-lobe signed heights, SHA-256 `9ff4512c258daf05`](../02_standard_sphere_recognition/numerics/codex/row1_cap2_upper_disk/receipt.json) · [Chart-to-surgery transport, SHA-256 `9dbb1f4247b31be`](../02_standard_sphere_recognition/numerics/codex/row1_dot_curtain_check/receipt.json)

The terminal mark 7 is still the midpoint of `42.3→41.0` on $\gamma_u$. The terminal marks 2 and 3 are at $1/2$ on `18.2→5.3` and $1/3$ on `64.2→36.0`, respectively. Terminal 6 is the midpoint of `37.2→96.1` on $m$. These entries track the points on the same disk under the archived ambient extension, so its thin collar and spoke paths transport with it. The fixed lower surgery is supported away from this disk and the selected old arc. A point push of 2 along $Y[Z_7,Y]$ on the abstract disk, fixing the other punctures and the endpoint germs at the final time, gives a simple new return $b'$. The endpoint homotopy gives $b'\simeq bY[Z_7,Y]$ with 3 fixed. The physical loop $K_7$ uses $\alpha$ and this simple return rounded on the negative face. Its reduced group class follows from that homotopy, using a thin collar and spectator-free endpoint neighborhoods. [Point-push convention](../02_standard_sphere_recognition/numerics/codex/row1_dot_push_check/README.md) · [Lower surgery, SHA-256 `ae12a8c785b4bf6c`](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

The positive normal meridian in the specified old access ball at 17 uses the overstrand `17.3` of $m$, on $P=6^+\to5^-$, hence the $B$-arc. The terminal signed chart also has the old material under at `17.0` and sign $+1$. The adjacent old access follows $\alpha$ to just before 17 and passes under $m$ only at 18 in the starting chart. The projected based control is $M=C^{-1}BC$. Deleting the rim generator from the drilled access prefix $g_{42}^{-1}g_{46}^{-1}$ leaves $g_{46}^{-1}$, which becomes $C^{-1}$ on the overstrand at 18. The extra split over-arc at 17 still reads the same $B$ after the tunnel is filled. Indeed $\alpha bY=C^{-1}BC=M$. [Old access and splits, SHA-256 `c467e4128661ab67`](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_rim/receipt.json)

## Whole-loop conjugacy and scope

In the reduced exterior $K_7=M[Z_7,Y]$ with $[Z_7,Y]=Z_7YZ_7^{-1}Y^{-1}$. Conjugate by $C$ to obtain $BA G^\epsilon A G^{-\epsilon}A^{-2}$. Moving the final $A^{-2}$ to the front gives the cyclic representative
\[
(A^{-2}BA)G^\epsilon A G^{-\epsilon}.
\]
The meridional exponent of $A$ is one, so $A$ is nonidentity. The equation $A^{-2}BA=1$ would imply $B=A$, contrary to the quotient with $A=(12),B=(23),C=(13)$. Free product reduction therefore gives cyclically reduced length four. As a separate finite check, assign $G=(14)$ with the same trefoil images in $S_4$. The actual based control is then $(12)$, and the actual based trial is $(1243)$, taking the rightmost factor first. Both signs of the upper turn yield those cycle types.

Changing the base path, changing where the core loop is read, or sliding a small normal meridian along the same trefoil changes only conjugacy. Peripheral changes of the path within the trefoil torus centralize its meridian. The positive sign of the meridian follows from the total $m$-exponent $+1$. A transverse local normal disk has zero longitudinal winding. On the trial tube a peripheral change of the normal framing adds powers of the trial meridian, which vanish when that tube is filled. Thus a marked annulus, or the annulus obtained by deleting the unique trefoil hit from a transverse once-pierced disk, would force conjugacy in this reduced group. The mixed word excludes even conjugacy into the entire trefoil factor. The endpoint point push has upper exponent zero. A disk with one trefoil hit and transverse upper intersections must therefore have at least two upper hits of opposite signs. A single ordinary push adding the pairs and retaining the incoming upper hit would give at least five upper hits.

The exclusion concerns this stem, this return, and the prescribed meridian control. An upper-clear comparison already fails with the rim, capped dot, other dotted material and lower saddle forgotten. A different stem or a different disk operation requires its own comparison. The auxiliary loop changes no handle data, and this calculation gives no disk realizing either lower bound.

## Comparison with E81a

I reconstructed the stem, access and cyclic test before reading E81a. E81a chooses a positively oriented turn in $D$, which is $\epsilon=-1$ in the convention above. For that choice the exact stem, whole-loop word, positive meridian at 17, transported endpoint and three-piercing bound agree. E81a detects the same four syllables in $S_3*C_2$. The unreduced exterior word and the finite $S_4$ cycle-type discrepancy above both verify the obstruction for that same trial. [E81a derivation](../notes/E81_UPPER_RETURN.md)
