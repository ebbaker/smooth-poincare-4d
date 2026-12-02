# SP4-SHC-E22 · Reciprocal meridian factorizations

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, launcher-configured GPT-6.2 Sol with ultra effort. Serving details beyond launch configuration are unavailable. Bounded E execution under [E22](REQUEST_E22_RECIPROCAL.md), SHA-256 prefix ffc6779d882e93b7, on repository baseline 63512a30ce67. The frozen inputs are [E17](../../notes/E17_FINAL_DUAL.md), prefix e1174e5379714f23, [E20](RETURN_E20_THREE_FACTORS.md), prefix 02d30bd73031ade5, and the [native disk record](../../../../../master-2/notes/SIGNED_N2_INNER_HELICITY_AND_NATIVE_DISKS_20261202.md#two-based-disks-using-the-native-words), prefix f9c3255cbd59. The group and peripheral conventions refer to the smooth oriented E17 level.

The least number of conjugates of \(m^{\pm1}\) with product \(y\) in \(Q=\langle x,y\mid yx^2y^{-1}=x^3\rangle\), where \(m=x^{-1}y^2xy^{-3}\), belongs to \(\{3,5,7,9\}\). The upper bound nine has an explicit word certificate. The length-four search for three conjugators and the length-three search for five conjugators both end without a witness within those bounds.

## The nine-factor certificate

Use capitals for inverses. The original based relators are \(r_1=\mathtt{XyyxYYY}=m\) and \(r_2=\mathtt{XyxxYXX}\). The free basis map \(\sigma(x)=y^{-1},\ \sigma(y)=x^{-1}\) is its own inverse. On the two oriented relators its exact action in the free group is
\[
\sigma(r_1)=y x^{-2}y^{-1}x^3=x^{-2}r_2^{-1}x^2,\qquad
\sigma(r_2)=y x^{-1}y^{-2}x y^2=y^{-2}r_1^{-1}y^2.
\]
The defining relator \(yx^2y^{-1}x^{-3}\) of \(Q\) is the rotation \(x r_2x^{-1}\). The source word replay contracts \(y\) with 25 first-relator cells and four second-relator cells. It contracts \(x\) with 50 first-relator cells and nine second-relator cells. For a chain \(w_0=x,\ldots,w_N=1\), the product of the ordered transition defects \(w_iw_{i+1}^{-1}\) is \(x\) by free cancellation. Each nonempty defect is a signed conjugate of one source relator. Applying \(\sigma\) gives a product for \(y^{-1}\), with the 50 images of first-relator cells trivial in \(Q\) and the nine images of second-relator cells signed conjugates of \(m\). Inverting and reversing their order gives a nine-factor spelling of \(y\). This uses a substitution on the source words in the free group. The peripheral elements of \(Q\) retain their original E17 meanings. [Native word replay](../../../../../master-2/numerics/verify_signed_n2_disks.py)

For the identity \(y=\prod_{j=1}^9 u_j m^{\epsilon_j}u_j^{-1}\) the following ledger, in product order, records the reversed and inverted factors from the transformed transition chain. Transition numbers start at one and include transitions with freely trivial defect.

| Source transition | \(\epsilon_j\) | \(u_j\) |
| ---: | ---: | --- |
| 49 | \(-1\) | \(\mathtt{YYYYXyyXXXXYYx}\) |
| 48 | \(+1\) | \(\mathtt{YYYY}\) |
| 35 | \(+1\) | \(\mathtt{YYXXyXXXXYY}\) |
| 34 | \(-1\) | \(\mathtt{YYXXyXXXXyxxxYYx}\) |
| 20 | \(+1\) | \(\mathtt{XXXXYY}\) |
| 19 | \(-1\) | \(\mathtt{XXXXyxxxYYx}\) |
| 6 | \(-1\) | \(\mathtt{YXyyXXXXYYx}\) |
| 5 | \(+1\) | \(\mathtt{Y}\) |
| 1 | \(-1\) | \(\mathtt{XYYx}\) |

The replay checks the literal product times \(y^{-1}\) by direct Britton reduction using \(yx^{2k}y^{-1}=x^{3k}\) and \(y^{-1}x^{3k}y=x^{2k}\). It also computes the normal form of the product, which is the normal form of \(y\). [Exact replay script](../../numerics/e22_reciprocal.py)

## Finite searches for three and five factors

The height \(x\mapsto0,\ y\mapsto1\) sends \(m\) to \(-1\), so the ordered signs have sum \(-1\). All orderings are included. For each sign the script enumerates the freely reduced words in \(x,X,y,Y\) of length at most the stated bound, including the empty word. It uses a single representative for each equal factor \(u m^{\pm1}u^{-1}\) in \(Q\). It splits the signed product into a left subproduct \(L\) and a right subproduct \(R\). It tests all allowed right subproducts against the stored normal forms of \(L^{-1}y\), with the order within each half retained.

The form stores a residue before each stable letter and an arbitrary trailing \(x\)-exponent. The residue range is \(0,1,2\) before \(y\) and \(0,1\) before \(y^{-1}\), from \(x^{3q}y=yx^{2q}\) and \(x^{2q}y^{-1}=y^{-1}x^{3q}\). An opposite pair with zero intermediate residue cancels. To see uniqueness, multiply the inverse of one normalized word by another. Any first possible pinch is at their join. It requires that their first stable signs agree and that the two first residues differ by a multiple of their shared modulus. Their ranges force the residues to agree. Cancel those equal parts and iterate. Britton's lemma excludes equality if a stable letter remains, and the base cyclic group embeds. This also verifies the equality criterion used to index the complete finite search. [McCool–Schupp, *On one relator groups and HNN extensions*, pp. 249–250, statement and reduction use of Britton's lemma](https://doi.org/10.1017/S1446788700014300)

| Count | Maximal free conjugator length | Words before grouping | Distinct signed factors per sign | Sign orders | Right tuples per order | Result |
| ---: | ---: | ---: | ---: | ---: | ---: | --- |
| 3 | 4 | 161 | 145 | 3 | 21,025 | Empty match set |
| 5 | 3 | 53 | 53 | 10 | 148,877 | Empty match set |

The three-factor split uses one left factor and two right factors, with 145 left targets per order. The five-factor split uses two left factors and three right factors, with 2,809 left targets for the four same-sign left pairs of slots and 2,757 for the six opposite-sign left pairs. The script directly tests a matched literal product by Britton reduction. Both finite comparisons had no match. The unrestricted lower bound remains three because the total count is odd and the cyclic stable-letter lengths of \(m\) and \(y\) are five and one. [E17, one-factor obstruction](../../notes/E17_FINAL_DUAL.md)

## Geometric input for the reciprocal construction

Here the outer loop word is \(y\), the \(T\) meridian, and each factor is an \(A\) meridian with its indicated sign. With induced boundary orientations, the planar relation may be read with boundary words \(y^{-1}\) followed by the nine signed \(m\)-loops with the displayed conjugations. Normal fiber caps have the opposite boundary orientations, giving one positive \(T\)-crossing and nine \(A\)-crossings, five positive and four negative, in the sphere-map sense. The bound nine is the group input to E23. Applying it to the actual framed upper isotopy class requires the reciprocal geometric realization and a shared transverse sphere \(T\) for the old and new upper spheres, with their classes and marked germs checked. [Frozen E23](REQUEST_E23_UPPER.md)
