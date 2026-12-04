# M2CUT E01b v1 · Trefoil orbit weights and marked tubes

3 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The [frozen request](REQUEST_M2CUT_E01_20261203.md)
assigns gpt-6.2-sol/ultra at checkout 8da5cdaf3256. Actual serving variant
and realized effort are unavailable. The request and PHI reading share Fukuda's
arXiv v1. I checked the rendered primary pages 2–10 and verified PDF SHA-256
92a72742c0d9ca57f1092c38fb822cf21045d0c7f69ac16d1d8bee5e68092ea0.
These calculations concern one smooth oriented presentation of the positive
three-twist spin of the right-handed trefoil.
[Fukuda v1, §§2–3](https://arxiv.org/pdf/1811.05109v1#page=2) ·
[PHI signed reading](../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/handoffs/RETURN_PHI_E04_20261202.md)

## Weights and cores

Use column angles modulo \(2\pi\), write \(z_j=r_je^{i\theta_j}\), and take
positive orbit parameter \(\psi\). On the exterior charts of (3.2), the
orbit column is \(v=(1,3)^{\mathsf T}\). The map \(F\) goes from the band to
the product \(R\), with target meridian and positive orbit angle in that
order. On the reglued end faces \(T\) goes from the cap to the old
exterior, and on the band face the map is \(FT\). Direct evaluation gives
\[
Fv=(0,1)^{\mathsf T},\qquad
T^{-1}v=(4,3)^{\mathsf T},\qquad
FT(4,3)^{\mathsf T}=(0,1)^{\mathsf T}.
\]
Thus the retained exterior action is translation in the product circle of
\(R\). The action on the reglued cap extends by the smooth formula
\((z_1,z_2)\mapsto(e^{4i\psi}z_1,e^{3i\psi}z_2)\) at the two end bidisks,
and by the same rotations in the surviving circle and disk along \(A\).
[Fukuda v1, §3.1, (3.1)–(3.3), and §3.2, (3.4)](https://arxiv.org/pdf/1811.05109v1#page=4)

| Disk coordinate zero | Sphere in the reglued manifold | Stabilizer away from the two fixed ends | Label in the standard orbit model |
| --- | --- | --- | --- |
| \(z_2=0\) | Core of the replacement tube \(P+A\) | \(\mathbb Z/4\), from the surviving first weight | \(J^{3,4}\) |
| \(z_1=0\) | Transverse companion assembled from the pole disks and the core of \(B\) | \(\mathbb Z/3\), from the surviving second weight in both the cap and exterior charts | \(J^{4,3}\) |

In the untwisted sphere \(z_2=0\) had trivial stabilizer away from the ends
and gave \(J^{3,1}\). The other sphere was \(J^{1,3}\). Both coordinates zero
at the end origins give the two fixed points. In Fukuda's notation \(J^{m,n}\)
uses the order-\(n\) arc. Apply Theorem 3.2 with its parameter order
\((m,n)=(1,3)\), along \(J^{3,1}\), to track \(J^{1,3}\) to \(J^{4,3}\). The
proof of Corollary 3.3 uses the order-\(4\) arc for the replacement core
\(J^{3,4}\). Its inequivalence assertion uses odd \(m\) and nontrivial
\(J^{m,n}\), here \(m=3\) and the nontrivial trefoil spin from PHI. The
two pairs have the common exterior \(B+R\) by (3.4).
[Fukuda v1, Definition 2.1, Theorem 3.2 and Corollary 3.3](https://arxiv.org/pdf/1811.05109v1#page=8)

## Reading the exchanged chart in (3.8)

The signed exchange \(Q=W^{-1}\) takes \((\theta_1,\theta_2)\) to
\((-\theta_2,\theta_1)\), putting the old and reglued weights into the
columns \((-3,1)^{\mathsf T}\) and \((-3,4)^{\mathsf T}\) printed in the
proof. In that chart the cap-to-exterior shear is
\[
QTQ^{-1}=\begin{pmatrix}1&0\\1&1\end{pmatrix}.
\]
The shear printed for \(\widetilde\lambda\) on p. 9 is
\(L=\left(\begin{smallmatrix}1&0\\-1&1\end{smallmatrix}\right)\).
It sends the exterior weight forward to the cap weight,
\(L(-3,1)^{\mathsf T}=(-3,4)^{\mathsf T}\). Carrying it over literally in
the cap-to-exterior direction of (3.4) would instead give the pullback
\(L^{-1}(-3,1)^{\mathsf T}=(-3,-2)^{\mathsf T}\). The arithmetic agrees
with (3.4) when the printed shear is read exterior-to-cap. This is the
first direction discrepancy in a literal same-direction reading of (3.8).
Also p. 9 places the notation \(\{0\}\times I\times\partial B^2\) in a
sentence about the complement's order-\(n\) orbits. That set lies in the
replacement cap band and has order \(m+n\) in the exchanged chart. The
order-\(n\) core is the zero second disk in the complement's band, in
agreement with the two end-face orders and Figure 6.
[Fukuda v1, (3.8), Theorem 3.2 proof and Figure 6](https://arxiv.org/pdf/1811.05109v1#page=9)

## Seam images and scope

In the source regluing the marked seam is the boundary of \(P+A\), along
\(P/B\) and \(A/R\). Figure 5 compares two presentations of this reglued
manifold. In its forward direction \(P,A,B,R\) go by
\(w^{-1},u^{-1},v,\mathrm{id}\). The old seam travels to the two internal
interfaces \(P'/B'\) and \(A'/R\). The new cut is the boundary of
\(P'+B'\). Under the inverse piece maps \(w,u,v^{-1},\mathrm{id}\), it
comes from \(P/A\) and \(B/R\), the boundary of the transverse companion
tube \(P+B\) in the reglued manifold. The transferred weight on \(P'\) is
\(W^{-1}(4,3)^{\mathsf T}=(-3,4)^{\mathsf T}\), so zero second disk on
\(P'\) gives the order-\(3\) core of the new cap. In the eventual
standard orbit model, the transported old seam bounds the exhibited tube
of \(J^{3,4}\), and the new cut bounds the exhibited tube of \(J^{4,3}\).
[Fukuda v1, (3.4)–(3.8), Figure 5 and proofs of Theorems 3.1 and 3.2](https://arxiv.org/pdf/1811.05109v1#page=6)

Figure 5 fixes the indicated product piece \(R\) in this comparison of
reglued presentations. The named standard model in Theorem 3.2 uses the
extended circle action, its orbit data with trefoil in \(S^3\), and the
Fintushel–Pao classification invoked there. The checked angular weights
specify local extensions and identify the multiplicities in those data.
The resulting comparison on reglued pieces supplies no identification
sending the marked seam of the reglued sphere onto the marked seam of the
untwisted \((3,1)\) sphere. The checked PHI obstruction concerns that
second comparison. The unchanged compact exterior in Corollary 3.3 is
shared by \(J^{3,1}\) and \(J^{3,4}\).
[Fukuda v1, Theorem 3.2 and Corollary 3.3](https://arxiv.org/pdf/1811.05109v1#page=9) ·
[PHI setwise seam comparison](../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/reviews/E05_RELATIVE_REPLAY_20261202.md)
