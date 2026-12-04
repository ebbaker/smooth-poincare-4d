# SP4-M2C E100 · Product quotients on the common drilled exterior

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, base checkout `cdedd8e58a0addc51970a9662977857fe6cfced5`. This fixed E review uses the packet's selected Sol 6.2/ultra reader. Independent serving and realized-effort telemetry were unavailable. The input is the smooth oriented outward minus index-two Miller–Schupp specimen, with the untied B43 bands and only station four drilled. The two bases are positive meridian followed by framed longitude on the knot torus, and positive linking meridian followed by disk longitude on the drilling torus. [E100 request](REQUEST_M2C_E100_DRILLED_PRODUCT_20261203.md) · [Frozen marking](REQUEST_M2C_E96_E98_SEVEN_20261203.md)

## Four surjections on the drilled group

Let \(P=E_0\smallsetminus\operatorname{int}\nu C_4\) be the common drilled exterior, \(S=A_5\), and \(h=(2\,3\,4)\). Pull the four listed surjections back along the surjections from \(\pi_1(P)\) to the corresponding filled groups. The fourth drilling meridian in a restriction from filling index \(n\) is the inverse \(n\)-th power of its drilling longitude. The table uses zero-based one-line permutations, composed right to left. E100 read the six source assignments on their own marked movies, including both physical hole words and the oriented zero-framed knot longitude. [Signed collar and common quotient](../../notes/M2C_STATION_FOUR_TWIST_20261203.md#complete-presentation-and-three-different-peripheral-measurements) · [E93 restoration](../../numerics/m2c_e93_replay.json) · [Formal restoration](../../../../formalization/investigations-2/numerics/M2FC_R16_EARLIER_FIBER_20261203.json) · [E97](../../numerics/m2c_e97_seven.json) · [E99](../../numerics/m2c_e99_odd_pair.json)

| Factor | Source filling | Lift SHA-256 prefix | Knot \((\mu_K,\lambda_K)\) | Drilling \((\mu_4,\lambda_4)\) |
| --- | --- | --- | --- | --- |
| \(e_1\), E93 | 0 | `268c4d488819` | \(h,h^{-1}\) | `01234`, `02143` |
| \(e_2\), formal | 0 | `a18c0fc6e94e` | \(h,1\) | `01234`, `41320` |
| \(o_1\), E97 | 7 | `e4a8735a87e9` | \(h,h\) | `04321`, `04321` |
| \(o_2\), E99 | 7 | `42edb116a734` | \(h,h^{-1}\) | `41320`, `41320` |

The two even maps have distinct kernels because \(\lambda_K\) is trivial only under \(e_2\). In the odd pair, \(\mu_K^{-1}\lambda_K\) is trivial under \(o_1\) and maps to \(h^{-2}=h\) under \(o_2\). For every even–odd pair \(\mu_4\) belongs to the even kernel alone.

For a nonabelian simple group \(S\), any finite list of surjections from one group to \(S\) with pairwise distinct kernels gives a surjection to the whole product. To see this, induct on the number \(k\) of factors. The image \(J\le S^{k-1}\times S\) projects onto the first product by induction. The subgroup \(\{s:(1,s)\in J\}\) is normal in the last \(S\) because \(J\) also projects onto that coordinate. If it equals \(S\), every first-coordinate tuple has every last coordinate. Otherwise it is trivial and \(J\) is the graph of a surjection \(S^{k-1}\to S\). The images of the \(k-1\) coordinate factors are normal in \(S\) and commute with each other. Exactly one of them equals \(S\), by surjectivity and nonabelian simplicity. Its restriction is an automorphism, so the last map has the kernel of an earlier map, a contradiction. The four restrictions therefore give the full quotient \(S^4\) of \(\pi_1(P)\).

## Drilling slope specialization modulo two

Order the factors \(e_1,e_2,o_1,o_2\) and let \(w_i\) be their four longitude images, each of order two. The drilling-torus image of \((p,q)\) is
\[
(w_1^q,w_2^q,w_3^{p+q},w_4^{p+q}).
\]
It is trivial precisely when \(p,q\) are both even. The image is \(C_2^2\), with kernel \(2\mathbb Z^2\). For the normal closure in \(S^4\), each nonidentity coordinate of the slope supplies the entire corresponding factor. Indeed, commuting the slope element with a suitable element supported in that coordinate gives a nontrivial commutator supported there, since \(S\) has trivial center. Its normal closure in that factor is all of \(S\). The slope and its conjugates have trivial coordinates wherever the slope image was trivial, giving exactly the product of the indicated factors.

For a primitive slope \((p,q)\), put \(s=\mu_4^p\lambda_4^q\). The actual exterior group after filling is \(\pi_1(P)/\langle\!\langle s\rangle\!\rangle\). The table gives its induced finite quotient \(S^4/\langle\!\langle\rho(s)\rangle\!\rangle\) and the kernel on the physical knot torus of that finite map. The \(00\) row is the algebraic specialization for a nonprimitive pair. [Filling convention and marking](../../notes/M2C_STATION_FOUR_TWIST_20261203.md#complete-presentation-and-three-different-peripheral-measurements)

| \((p,q)\bmod2\) | Factors retained | Finite quotient | Knot torus image | Knot torus kernel |
| --- | --- | --- | --- | --- |
| \(00\) | all four | \(S^4\) | \(C_3^2\) | \(3\mathbb Z^2\) |
| \(01\) | none | trivial | trivial | \(\mathbb Z^2\) |
| \(10\) | \(e_1,e_2\) | \(S^2\) | \(C_3^2\) | \(3\mathbb Z^2\) |
| \(11\) | \(o_1,o_2\) | \(S^2\) | \(C_3^2\) | \(3\mathbb Z^2\) |

On the knot torus, with exponents \((u,v)\) in meridian-longitude order, the even pair reads \((h^{u-v},h^u)\), and the odd pair reads \((h^{u+v},h^{u-v})\). Each exponent matrix is invertible over \(\mathbb Z/3\), and all four coordinates are powers of \(h\). This gives the images and kernels in the table. In particular every original integer station-four placement has a finite quotient detecting every primitive class of its knot torus. The trivial finite specialization at \(01\) leaves the corresponding actual filled group and its other representations undetermined.

## Separate order-five pair

E98 at \(+7\) and the formal witness at \(+2\) have knot peripheral images \((h,1)\) and \((h,h)\), respectively, and distinct kernels detected by \(\lambda_K\). Thus they give \(S^2\) on \(\pi_1(P)\) by the same proof. Their fourth longitude images are `24103` and `32410`, both of order five. Their fourth meridian images are the respective inverse squares, `40312` and `20341`, since \(7\equiv2\pmod5\). For the drilling torus the joint image is \(C_5\), with kernel \(q-2p\equiv0\pmod5\). The normal-closure specialization retains both factors at this congruence and kills both otherwise. When retained, the knot exponent map \((u,v)\mapsto(u,u+v)\bmod3\) again gives image \(C_3^2\) and kernel \(3\mathbb Z^2\). Among the original integer twists this applies at \(n\equiv2\pmod5\). [E98 exact receipt](../../numerics/m2c_e98_seven.json) · [Formal double-twist receipt](../../../../formalization/investigations-2/numerics/M2FC_R16_ORDER_FIVE_20261203.json)

## Scope in the original ambient manifold

The collar shear sends the primitive disk slope \((1,n)\) to the restoring slope \((1,0)\). Up to simultaneous sign, the original slide placements are exactly the slopes with \(|p|=1\), with \(n=q/p\). To see the necessity for the original ambient manifold after knot refilling, \(C_4\) is an unknot in its chart ball. The ball portion of its exterior has first homology generated by \(\mu_4\) and the disk longitude has class zero. Filling identifies the gluing meridian with \(p\mu_4+q\lambda_4\), imposing \(p[\mu_4]=0\), while gluing the complementary boundary sphere preserves the other two free homology generators. Thus the ambient first homology becomes \(\mathbb Z^2\oplus\mathbb Z/p\mathbb Z\), interpreting the last summand as \(\mathbb Z\) for \(p=0\). It agrees with that of the original ambient manifold only for \(|p|=1\). For other primitive pairs, the parity and order-five formulas concern the knot torus of a filling of the common drilled exterior in a changed ambient manifold. For the original integer family, a one-hit sphere would supply a meridian disk, so the finite quotients exclude a singleton on the old \(y\)-belt even when the entire framed link travels. The oriented comparison of whole native upper exteriors with its cap restriction remains open. [Signed shear and higher attachments](../../notes/M2C_STATION_FOUR_TWIST_20261203.md#the-signed-material-and-the-attaching-frame) · [Old-belt implication](../../notes/M2C_STATION_FOUR_TWIST_20261203.md#old-belt-higher-attachments-and-first-missing-map)
