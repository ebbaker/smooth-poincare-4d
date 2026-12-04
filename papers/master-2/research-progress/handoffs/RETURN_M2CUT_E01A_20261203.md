# M2CUT E01a v1 · Four faces of the trefoil regrouping

3 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. The [frozen request](REQUEST_M2CUT_E01_20261203.md)
specifies gpt-6.2-sol/ultra and input 8da5cdaf3256. Independent serving
variant and realized effort are unavailable. Shared inputs are the frozen
diagram, the PHI signed trefoil reading linked there, and Fukuda v1
with PDF SHA-256 92a72742c0d9ca57f1092c38fb822cf21045d0c7f69ac16d1d8bee5e68092ea0.
I independently recomputed the four requested products, the face
restrictions in smooth coordinates, and their outward orientation signs
for this oriented $(3,1)$ specimen. The endpoint knot labels below use
Fukuda's relative identification.

## Maps and smooth extensions

Write $P=P_1\sqcup P_2$. Take old disk coordinates $z_1,z_2$ on each
$P_i$, and use $x$ along the bands and $y\ge0$ inward on the
peripheral collar of $R$. Rescale the radii to one on the disk faces.
Write points of $A$ as $(\eta,x,z)$ and points of $B$ as $(z,x,\eta)$,
with $z\in D^2$ and $\eta\in S^1$. Ordered angles are in product
order and are modulo $2\pi$. Here $w\colon P'\to P$,
$u\colon A'\to A$, and $v\colon B\to B'$, with the identity on $R$.
The maps from the old twisted filling to the regrouped filling are
\[
\begin{aligned}
w^{-1}(z_1,z_2)&=(\overline{z_2},z_1),\\
u^{-1}(\eta,x,z)&=(\eta\overline{z},x,\eta),\\
v(z,x,\eta)&=(\overline\eta,x,\eta z).
\end{aligned}
\]
Their inverses are $w(z_1',z_2')=(z_2',\overline{z_1'})$,
$u(z',x,\eta')=(\eta',x,\eta'\overline{z'})$, and
$v^{-1}(\eta',x,z')=(\eta'z',x,\overline{\eta'})$. These formulas
extend across both zero disks of $P_i$ and across the zero disk in each
band. The old twisted end gluing $P\to B$ on $|z_2|=1$ is
$(z_1,\eta)\mapsto (\overline\eta z_1,\eta)$ at the corresponding band
endpoint. The new end gluing $P'\to A'$ on $|z'_2|=1$ is
$(z'_1,\eta')\mapsto (\eta'z'_1,\eta')$. Their inverses multiply the
disk by the inverse phase. The other end gluing is the product
identification in each presentation. The band-to-$R$ gluings occur
where both radii are positive and use the printed peripheral product
coordinates. [Fukuda v1, (3.3)–(3.7) and Figure 5, pp. 6–8](https://arxiv.org/pdf/1811.05109v1#page=6)

In the new presentation, transport the source back to its old chart,
apply the old gluing, and transport its image to the new chart.

| Old face and map | Transported face and map | Position in the new splitting |
| --- | --- | --- |
| $P\to B$, $\lvert z_2\rvert=1$, $T$ | $P'\to B'$, $\lvert z'_1\rvert=1$, $VTW=I$ | Inside $P'+B'$ away from the corners |
| $A\to R$, $\lvert z\rvert=1$, $FT$ | $A'\to R$, $\lvert z'\rvert=1$, $FTU=\begin{pmatrix}4&-1\\1&0\end{pmatrix}$ | Inside $A'+R$ away from the corners |
| $P\to A$, $\lvert z_1\rvert=1$, $I$ | $P'\to A'$, $\lvert z'_2\rvert=1$, $U^{-1}W=\begin{pmatrix}1&1\\0&1\end{pmatrix}$ | New cut at the ends |
| $B\to R$, $\lvert z\rvert=1$, $F$ | $B'\to R$, $\lvert z'\rvert=1$, $FV^{-1}=\begin{pmatrix}4&3\\1&1\end{pmatrix}$ | New cut along the band |

At either corner torus the two old paths $P\to A\to R$ and
$P\to B\to R$ give the same angular map. Transporting the square
gives the matching two new paths. In the endpoint collar, the band
coordinate $x$ agrees with the corresponding disk-radius collar up
to its endpoint sign. The Cartesian maps preserve the respective
radii after relabeling them and leave $x$ fixed. The phase formulas
and the torus maps are independent of the matching collar normals.
They extend in signed product collars, with smooth inverses there,
and allow compatible rounding of the two corners. [Fukuda v1, Figures 2–5, pp. 5–8](https://arxiv.org/pdf/1811.05109v1#page=5)

## Outward face and corner orientations

Use outward normal first and omit positive radial density factors.
Choose the $x$ direction of Figures 2–3. The old $B$ band runs
from $P_1$ to $P_2$ and the old $A$ band returns from $P_2$ to
$P_1$. Comparing the collar radial directions gives orientation
$\epsilon_i\,dr_1\wedge d\theta_1\wedge dr_2\wedge d\theta_2$ on
$P_i$, where $\epsilon_1=+1$ and $\epsilon_2=-1$. The positive
orders on $A,B,R$ are respectively $(\theta_1,x,r_2,\theta_2)$,
$(r_1,\theta_1,x,\theta_2)$, and $(\theta,x,y,h)$. The $P/A$
and $P/B$ faces acquire the sign $\epsilon_i$ on $P_i$ in the
tangential orders $(\theta_1,r_2,\theta_2)$ and
$(r_1,\theta_1,\theta_2)$, and the sign $-\epsilon_i$ on the
corresponding band endpoint. Both band outer faces have order
$(\theta_1,x,\theta_2)$ with positive sign, while the peripheral face
of $R$ has order $(\theta,x,h)$ with negative sign at $y=0$. The face
matrices preserve the ordered angular area and thus identify opposite
induced boundary orientations.

The single disk conjugation in $w^{-1}$ changes the polar-order
sign on $P'_i$ to $-\epsilon_i$. Pullback by $u^{-1}$ and $v$
gives positive orientations on $A'$ and $B'$ in their reference
orders $(r'_1,\theta'_1,x,\theta'_2)$ and
$(\theta'_1,x,r'_2,\theta'_2)$, respectively. The $P'/A'$ and
$P'/B'$ faces have sign $-\epsilon_i$ on $P'_i$ and
$+\epsilon_i$ on their band endpoints. The band outer faces and $R$
still have opposite induced signs. On the old cap boundary the two
corner orientations from $P/B$ and $A/R$ are respectively
$+\epsilon_i$ and $-\epsilon_i$ times
$d\theta_1\wedge d\theta_2$, taking the second outward normal in the
corresponding face. On the new cap boundary those from $P'/A'$ and
$B'/R$ are respectively $-\epsilon_i$ and $+\epsilon_i$ times
$d\theta'_1\wedge d\theta'_2$. The paired corner signs cancel in
both cuts. [Fukuda v1, §3.1 and Figures 2–3, pp. 4–6](https://arxiv.org/pdf/1811.05109v1#page=4)

## Image of the old cap boundary

The old marked cap $P+A$ maps to $P'+A'$, whose boundary consists
of the images of $P/B$ and $A/R$. The new cap is $P'+B'$, whose
boundary consists of $P'/A'$ and $B'/R$. In the unrounded model
the two boundaries share the two corner tori. The interior of each
old cut face goes into the interior of one of the new sides, so the
cuts are different embedded hypersurfaces. The transported old cap
core is $\{z'_1=0\}$ in the end bidisks continued by the zero disk
coordinate in $A'$. The new cap core is $\{z'_2=0\}$ continued
by the zero disk coordinate in $B'$. Their local axes meet
transversely at the two centers. In Fukuda's eventual standard
orbit model of this twisted filling, the transported old cap is a
tube of $J^{3,4}$. The regrouped cap is a tube of the transverse
companion $J^{4,3}$. These labels use the relative result for the
two spheres, in addition to Figure 5's regrouping. The frozen checks
give compatible smooth attaching maps with the predicted face
placement. [Fukuda v1, Theorem 3.2 and proof of Corollary 3.3, pp. 8–10](https://arxiv.org/pdf/1811.05109v1#page=8)
