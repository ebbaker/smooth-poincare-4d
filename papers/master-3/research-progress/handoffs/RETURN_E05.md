# SP4-M3-E05 r1 · Marked tetrahedral and icosahedral fillings

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. The issue specifies a Sol/ultra helper. Actual helper model and effort are unavailable to this writer. Inputs are baseline 2eb438a31d7d8c23, frozen TeX 9903021e26674114, §§5–6, E39 566185d2f1c5, E70 ade2987d8bf2, E76 0684e09e90f7 and the coordinate engine 728be1ecacea. This is fixed-input E work. The geometry is a working construction with a finite group check. All manifolds and actions are smooth and oriented. The three-orbifolds have orientation-preserving local groups.

## Results

Here \(\lambda\) is the ball zero longitude and \(\mu\) its positive diagram meridian. \(D_{2r}\) has order \(2r\). The consequences use the marked spin filling and orbit criteria of §§5.2–5.5 and Galaz-García–Searle, Theorem 3.2 for smooth effective circle actions on closed simply connected four-manifolds. The remaining orbit condition is verified below. [E01 replay](RETURN_E01.md#torus-twisting-and-actions) · [Primary Theorem 3.2](https://msp.org/gt/2014/18-3/gt-v18-n3-p05-p.pdf#page=8)

| Input | Braid word | Meridian control | Computed ordinary terminal fillings | Working consequence for this weight pair |
| --- | --- | --- | --- | --- |
| \(T_{2,1}\) | 123 | \(\lvert G\rvert=144\) | \(\lambda-\mu:C_2\), \(2\lambda-\mu:D_{18}\) | Both spin closings are standard by the second slope |
| \(T_{1,5}\) | 123 | \(\lvert G\rvert=240\) | \(\lambda-\mu:C_2\) | The closing with \(\alpha(\lambda)=0\) is standard |
| \(I_3\) | 12323 | \(\lvert G\rvert=1680\) | \(\lambda-\mu:D_{30}\) | The closing with \(\alpha(\lambda)=0\) is standard |
| \(I_5\) | 123123123 | \(\lvert G\rvert=1680\) | Every nonmeridional enumeration hit the cap | Both spin closings remain unresolved |
| \(I'_5\) | 123 | \(\lvert G\rvert=1680\) | \(\lambda-\mu:C_2\), \(2\lambda-\mu:D_{14}\) | Both spin closings are standard by the second slope |

The labels are defined by the new marked charts, with no comparison to earlier even and odd framings. The opposite spins on \(T_{1,5}\) and \(I_3\) remain unresolved by this search. Cap hits record unfinished enumerations of explicit presentations.

## Tool control

Before applying the coordinate engine I predicted eight negative crossings and the two E70 words \(c^{-1}b^{-1}L^{-1}\) and \(b_1^{-1}F^{-1}\). The bare control returned eight crossings, each with sign \(-1\), and \(m0^{-1}p0^{-1}L1^{-1}\) based at \(F2\) and \(p1^{-1}F2^{-1}\) based at \(L1\). The letters are translated in E70 §3. This calibrates the sign and based word order. The prism ring and closings were outside this replay. [Known diagram and table](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E70_EQUIVARIANT_SURGERY.md#3-an-eight-crossing-projection-and-its-group) · [Original engine and bare control](../../../master-2/numerics/claude/program_review_20261203/)

## Hopf quotient and cap markings

Use \(x\mapsto xix^{-1}\) on \(S^3\). The subgroup \(H\) with right factor in \(S^1\) is \(K\), is free, and has index two in each \(G\). The even quotient is Seifert fibred over the spherical base with rotation group \(P=A_4\) or \(A_5\). The odd coset acts on the base by \(-\operatorname{Ad}(l)\) and reverses the fibre. Its extended group is the full tetrahedral or icosahedral reflection group. The base of the even quotient is the mirror double of a spherical triangle with angles \(\pi/3,\pi/3,\pi/2\) or \(\pi/3,\pi/5,\pi/2\). Use the following unit quaternion lifts of the reflecting normals.

\[
\begin{array}{ll}
T &: (i-j)/\sqrt2,\ (j-k)/\sqrt2,\ (-i-j)/\sqrt2,\\
I &: i,\ -i/2+\varphi j/2+(\varphi-1)k/2,\ -j,\qquad
\varphi=(1+\sqrt5)/2 .
\end{array}
\]

Their adjacent dot products are \(-\cos(\pi/\alpha)\). Use the negatives of the displayed \(v_i\) for the actual inward normals in \(T\), and \(v_i\) themselves in \(I\). Both ordered inward triples then have positive determinant. Thus \(v_i v_{i+1}\) rotates positively about the actual corner axis, including the wrap from 3 to 1. The signs of individual normals do not affect their reflections. The tetrahedral group preserves the four vertices with coordinate sign product \(+1\) and permutes them. In the icosahedral case the products of adjacent reflections have orders \(3,5,2\). This is the rotation tessellation of the sphere with 120 reflected faces and gives an \(SO(3)\)-conjugate of the usual projected \(I^*\).

Remove small invariant vertex disks from the even base. The half \(B\) is a truncated triangle, with alternating mirror edges and half-cap boundaries. Label the mirror edges \(1,2,3\) in positive boundary order. Along each of the three disjoint mirror intervals choose one of the two fixed phases and extend the section over the disk \(B\). Horizontal reflection in a collar makes its double smooth. The involution in this trivialization is \((x,\theta)\mapsto(\bar x,-\theta)\), with fibre phase \(\theta\) in turns. The physical angular length of a regular turn is \(\pi/N\) for \(N=3,5,7\) on \(T_{2,1},T_{1,5},I^*\times C_7\), respectively. On the twisted tetrahedral input the order-three right cyclic factor combines with the central sign to give the six pure right rotations. With the action \(x\mapsto lxr^{-1}\), a positive physical Hopf turn is represented by \((1,e^{-i\pi/N})\).

At a cone of order \(\alpha\) write \(d\) for the positive base loop and \(f\) for a positive fibre. Choose the section so its restoring meridian is \(\alpha d-kf\). The fractional phase advance of the positive base loop is \(N/\alpha\) modulo one on the product inputs. A left unit fixing the axis and rotating it through \(2\pi/\alpha\) advances the Hopf angle by \(\pi/\alpha\). On \(T_{2,1}\), \(v_1v_2=\omega\) and \(v_2v_3\) is \(T^*\)-conjugate to \(\omega^{-1}\). Their paired right factors are \(e^{2\pi i/9},e^{-2\pi i/9}\) modulo pure right rotations. The advance is respectively \(\pi/3-2\pi/9\) and \(\pi/3+2\pi/9\), giving fractions \(1/3,2/3\). The order-two corner has fraction \(1/2\).

The Hopf connection \(\langle x^{-1}dx,i\rangle\) has curvature minus one half the area form of the unit sphere. At the identity, on \(j,k\) its curvature is \(-2\) and the base area on their projected directions is \(4\). Stokes on the punctured base uses the negatives of the positive cap loops. It gives \(\sum k/\alpha=2N/|P|\) since the base area is \(4\pi/|P|\). The section can be changed by a circle-valued gauge on \(B\) whose real lift takes chosen half-integers on the three mirror intervals. At each cone the winding changes by twice the difference on its two adjacent intervals, with sign from the positive base loop. These differences realize every triple of integer changes that sums to zero. The selected orders and charges in edge-pair order \((1,2),(2,3),(3,1)\) are

| Input | Orders \(\alpha\) | Charges \(k\) | Sum \(k/\alpha\) |
| --- | --- | --- | --- |
| \(T_{2,1}\) | \(3,3,2\) | \(1,2,-1\) | \(1/2\) |
| \(T_{1,5}\) | \(3,3,2\) | \(2,2,-1\) | \(5/6\) |
| \(I^*\times C_7\) | \(3,5,2\) | \(1,2,-1\) | \(7/30\) |

Each even cap is a solid torus. The local model identifies \((U,\phi)\) with \((e^{2\pi i/\alpha}U,\phi+k/\alpha)\), with involution \((U,\phi)\mapsto(\bar U,-\phi)\). Choose phase zero at the first mirror end so it agrees with the section. Straighten the boundary phase to \(kx/\alpha+\theta\) with \(x\) the positive base turn from that end. Choose integers \(r,s\) with \(\alpha s-rk=1\). Smooth solid-torus coordinates are \(Ue^{2\pi i r\phi}\) and \(e^{2\pi i\alpha\phi}\), whose boundary angles are \(sx+r\theta,\ kx+\alpha\theta\). Both angles are negated by the involution. This gives a rational tangle with primitive kernel \((\alpha,-k)\) on translations and with its endpoint half-turn extending. The cap relation is \(d^\alpha f^{-k}=1\). [E70 pillowcase marking](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E70_EQUIVARIANT_SURGERY.md#3-an-eight-crossing-projection-and-its-group)

As a deck sign check on the meridional restoration, take \(b_i=(v_i,e^{i\eta_i}j)\), \(c_i=fb_i\) with \(f=(1,e^{-i\pi/N})\). In the order \(T_{2,1},T_{1,5},I^*\times C_7\), possible triples \(\eta_i/\pi\) are \((-4/9,1/3,11/9)\), \((0,4/5,8/5)\), and \((0,5/7,11/7)\). In \(T_{2,1}\), the three classes of \(((1+i)/\sqrt2)^{-1}v_i\) modulo \(Q_8\) are the powers \(2,0,2\) of \(\omega\). The listed phases therefore put the three pairs in its odd coset, just as the product phases do on the other inputs. Since \((v_i v_j)^\alpha=-1\), the equation \((b_i b_j)^\alpha=f^k\) is exactly \(\alpha(\eta_i-\eta_j)+k\pi/N+(\alpha+1)\pi\equiv0\pmod{2\pi}\). Substitution gives \(2\pi,2\pi,6\pi\) for all three triples. These pairs generate \(G\), since their base images generate the extended reflection group and their products with \(c_i\) include the full pure right group. This check agrees with the geometric marking, using the physical positive sign of the right Hopf phase.

## Six strands and the marked braid

Cut the central quotient into two copies of the ball \(B\times[0,1/2]\). Their common surface consists of the top and bottom \(B\) faces and the three mirror rectangles joining them. It is a sphere with the interiors of three half-cap rectangles removed. Doubling along this planar surface gives \(S^3\) with three open balls removed, whose boundary spheres are doubles of the half-cap rectangles. The six singular arcs are seams on the common surface. Call the top and bottom seams of mirror rectangle \(i\) \(b_i,c_i\). Both join its two consecutive cap spheres and have isotropy two.

An embedded strip crosses these six seams once each by following the dual path from the top face through \(b_1,c_1\) to the bottom face, through \(c_2,b_2\) back to the top face, and through \(b_3,c_3\) to the bottom face. In each face there is at most one segment connecting two boundary points and one terminal segment. Place the terminal point and segment on one side of the other segment. This makes the path simple. Flatten the strip with its six seams at \(x=0,\ldots,5\) in the order \(b_1,c_1,c_2,b_2,b_3,c_3\). Let \(t\) be the other projection coordinate and \(Y>0\) the front side, where \(\theta>0\) near the top face. Orient \((x,t)\) so it agrees with the base orientation on that face. Seams 1 and 3 point up and seams 2 point down in the cyclic edge orientation. The top face is to the left of the upward \(b_1,b_3\) and to the right of the upward \(b_2\).

In the ball box \((x,t,Y)\), the moving ordinary strand strictly increases \(t\) and its transverse point \((x,Y)\) circles \(b_i\) for each letter \(i\), based at \((-1,1)\). The return runs at \(x=-2\) and \(Y=1\). The integer-step \(t\) coordinates and the transverse polygon for each circuit are in the diagram script. The moving graph and its disjoint return give one embedded knot even when the braid word is a power. The full lift to \(S^3\) is a disjoint union of \(|G|/\operatorname{ord}(g_L)\) circles, each covering this knot \(\operatorname{ord}(g_L)\) times, where \(g_L\) is its deck monodromy. Forgetting the branch strands, the moving graph can be straightened, so this knot is an unknot in the ball. [Coordinates and crossings](../../numerics/e05/diagram.py) · [Drawn front projections](../../numerics/e05/marked_diagrams.svg)

At the corner between \(i,i+1\) the positive base loop runs through \(B\) from the outgoing edge \(i+1\) to the incoming edge \(i\). These are \(x_0=0,1/2\) on the cap contribution from \(B\). Base the meridians through the common front ball. Its front rectangle \(0<x_0,\theta<1/2\) bases all four endpoint half-turns. Write them \(B_s,C_s,B_e,C_e\) in positions \((0,0),(0,1/2),(1/2,0),(1/2,1/2)\). Composition gives \(d=B_eB_s,\ f=C_sB_s\), and the pillowcase relation is \(B_sC_sC_eB_e=1\). The subscripts mean the start and end of the positive base loop, so \(B_s,C_s\) read the outgoing seam's initial letters in the cyclic edge orientation, and \(B_e,C_e\) read the incoming seam's final letters. These are chosen from the bottom or top Wirtinger letters by the up/down rule. The endpoint paths pass through the same front ball, so a final letter uses the actual crossing transports in the box.

## Lift to the indicated weight class

Restoring the ordinary tube sets \(\mu=1\). Each moving circuit around \(b_i\) contributes \(b_i^{-1}=b_i\) to the longitude and each old strand has unchanged initial and final letter. The core therefore maps to the stated word in the original group. Its base action is the corresponding product of \(-\operatorname{Ad}(v_i)\) since either fixed fibre phase on a given mirror interval has this base action. The left factor is the displayed word in the \(v_i\) up to sign. Direct multiplication gives \(\operatorname{Re}(v_1v_2v_3)=1/\sqrt2\) on \(T\). On \(I\) it gives \(\operatorname{Re}(v_1v_2v_3)=-(\varphi-1)/2\), \(\operatorname{Re}(v_1(v_2v_3)^2)=-1/2\), and \(\operatorname{Re}((v_1v_2v_3)^3)=\varphi/2\). The right factor lies in the odd coset for all five words and squares to \(-1\) before dividing by the common sign. Absolute real part selects the free pairs in §6, distinguishing the two fifth-order angles. Taking pair powers modulo the simultaneous sign gives orders \(8,8,12,20,20\) in table order. The full preimages therefore have 18, 30, 140, 84 and 84 components, respectively.

Lift one traversal of the oriented knot to a path \(x(t)\) in \(S^3\) ending at \(g_Lx(0)\). In \(W=(S^3\times\mathbb R)/\widetilde G\) take the real coordinate to advance by \(1/2=\chi(g_L)\). This gives a degree-one section closing smoothly after a local smoothing preserving the embedding. The projection travels once around the embedded knot. The normalizer map \((1,i)\) preserves the character and exchanges the signs in §6, and right conjugacies from \(K\) account for the other phases there. A tetrahedral host group is solvable and its quotient by a degree-one element is perfect, hence trivial. In an icosahedral input the image of the selected left factor is nontrivial in simple \(A_5\). Its commutators normally generate \(A_5\) downstairs. Their normal closure in perfect \(I^*\) gives a quotient with order at most two, so the quotient is trivial. The odd element inverts \(C_7\) and its commutators kill \(C_7\) in the weight quotient. This supplies the weight property of all five sections. [Case and group conventions](../../manuscript/homotopy_four_spheres_by_cases.tex)

## Peripheral words and bounded tests

The moving strand is a graph over \(t\), and its return lies beyond all six fixed strands. Its diagram has no ordinary self-crossings, so its blackboard push-off is the zero ball framing. This also equals the disk longitude after forgetting the branch arcs. The main chart uses \(a=\lambda\). The unit-shifted chart \(a'=\lambda-\mu\) uses the word \(\lambda\mu^{-1}\), and the pair \((p,q')\) there corresponds to \((p,q'-p)\) in the main chart. Its spin label is \(\alpha(a')=1+\alpha(a)\) modulo two. These are chart longitudes. A native geodesic framing is unavailable for these deliberately chosen braid models.

Start the longitude at the ordinary meridian below the first circuit. The crossing counts are 20, 38 and 60 on the words \(123,12323,123123123\), respectively. In the following words the six old meridians are involutions, \(m=\mu\), and \(w=b_1b_2b_3\).

\[
\begin{array}{c|l}
123 & w\\
12323 & m w b_1 m^{-1} b_1b_2b_3\\
123123123 & m^2 w m^{-1}w m^{-1}w .
\end{array}
\]

At each crossing with signed over-meridian \(v\), update the under-letter \(u\) to \(v^{-1}uv\). Append \(v\) to the longitude when the ordinary component passes underneath. The presentation uses the closure of the ordinary meridian, the six square relations, the three pillowcase relations, and the three corner restoring relations. For each \((p,q)\) the ordinary filling adds \(\lambda^p\mu^q\). On meridian filling the lower and upper branch letters identify. The pillowcase equalities identify \(f=c_i b_i\) for all \(i\), and the cone restoring relations become \((b_i b_{i+1})^{\alpha_i}=f^{k_i}\). The marked cap reconstruction identifies this group with \(G\). The separate coset orders match on every input.

The finite scan uses the 48 primitive pairs per case with \(p=0,q=1\) or \(1\le p\le6,\ |q|\le6\). Every pair is admissible for at least one spin. The rule is odd \(q\) for \(\alpha(a)=0\) and odd \(p+q\) for \(\alpha(a)=1\). Thus \(2\lambda-\mu\) serves both structures and \(\lambda-\mu\) serves just the one with \(\alpha(a)=0\). On abelianization the conjugations leave the branch letters unchanged. The caps leave the common order-two letter in \(G^{\rm ab}\), and impose no relation on \(\mu\). The unfilled abelianization is \(C_2\oplus\mathbb Z\), and the longitude has odd total branch coefficient and zero \(\mu\) coefficient. The filled abelianization has order \(2|q|\) for \(q\ne0\) and is infinite at \(q=0\). The cyclic terminal criterion using a surviving orbit of multiplicity two and the odd-dihedral criterion both require \(|q|=1\).

The enumerator processes the right cosets of the trivial subgroup. Undefined entries introduce words and forced identifications come from inverse transitions and relator scans. Its completion check verifies that the relations act trivially on every retained row of the transitive action. Thus a completed table both bounds the number of group elements above and supplies a transitive action of that size. The reduced input eliminates \(c_1,c_2\) via their respective pillowcase equations and substitutes their squares. In the table the listed dihedral witnesses are in the original \(b\) letters. The tester checks order half the group order, a nontrivial involution, and inversion under conjugation. The involution lies outside the odd cyclic subgroup.

| Input and slope | Exact order | Allocated rows | Rotation and reflection |
| --- | ---: | ---: | --- |
| \(T_{2,1},\lambda-\mu\) | 2 | 1365 | The order identifies \(C_2\) |
| \(T_{2,1},2\lambda-\mu\) | 18 | 5851 | \(b_1b_2,\ b_1\) |
| \(T_{1,5},\lambda-\mu\) | 2 | 1685 | The order identifies \(C_2\) |
| \(I_3,\lambda-\mu\) | 30 | 59414 | \(b_1b_3,\ b_1\) |
| \(I'_5,\lambda-\mu\) | 2 | 1293 | The order identifies \(C_2\) |
| \(I'_5,2\lambda-\mu\) | 14 | 3116 | \(b_1b_2,\ b_1\) |

The reduced generator order is \(b_1,b_2,b_3,c_3,\mu\), with \(\mu\) also deleted on meridian inputs. The final 600,000-row sweep closed six nonmeridional inputs and all five meridian controls. The other 229 inputs reached the cap. The lead independently verified the six positive results on raw presentations with permutation actions and a spanning-tree reduction of the full vertex stabilizer. [Coordinate and word script](../../numerics/e05/diagram.py) · [Coset enumerator](../../numerics/e05/cosets.cpp) · [Finite scope and scan](../../numerics/e05/sweep.txt) · [Lead checker](../../numerics/e05/verify_terminals.py)

Every ordinary knot tube and filling is supported away from open subarcs of the old singular strands. Any point on one of those subarcs comes from a fixed phase of the old mirror reflection. Its isotropy is exactly two since \(H\) is free and has index two. The corresponding exceptional circle orbit survives in the smooth filled host. The reverse core is a weight section for an admissible spin by the marked filling theorem. The exceptional orbit then has degree one up to inversion in each terminal row by the E01 terminal calculation. This gives the stated smooth consequences without a classification of the singular links of the filled orbifolds.

## Scope of remaining failures

The first geometric attempt was to realize the odd loop within a single cap. For \(T_{2,1},T_{1,5},I_3,I_5,I'_5\), the particular obstruction is the same. An odd transformation fixing a base point reverses its fibre and fixes some point on that fibre. The requested odd element has nonzero left real part and zero right real part, so acts freely. The local cap cannot carry that odd element. The three-mirror braid construction supplies the indicated replacement separately for every input.

In the resulting braid ansatz the first inconclusive group run for each case is \((p,q)=(1,-6)\) in scan order. Among the slopes relevant to recognition, \((1,1)\) reaches the cap in every case and \((2,-1)\) reaches it on \(T_{1,5},I_3,I_5\). On \(I_5\) the meridian check closes while \((1,-1)\) also reaches the cap. These are bounded outcomes for the written peripheral presentations. The group may be infinite or may require more coset work. The search makes no assertion about a different marked knot or a different kind of host change.
