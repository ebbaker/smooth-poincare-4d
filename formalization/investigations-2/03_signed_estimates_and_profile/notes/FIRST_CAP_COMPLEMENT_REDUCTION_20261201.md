# M2F-03 E · Complementary energy on the marked first-cap corner

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout 726be8d23549b549f8fafc3fc5456986183eab08. Selected lead GPT-6.2 Astra/ultra. Configured bounded execution GPT-6.2 Sol/ultra. Independent serving telemetry is unavailable. This packet uses the same oriented smooth Riemannian minus Miller–Schupp puncture, the compact-frame negative-chiral unit input $u_1=(dy^{12}-dy^{34})/\sqrt2$, the original $A$, and its original correction $b_0$ at weight $-3/2$. It extends the fixed two-direction Gram projection by one smooth compact exterior direction. [Continuation](../../continuation-notes/WHOLE_FORMALIZATION_AFTER_SINGLE_WEIGHT_20261201.md) · [Baseline corner calculation](FIRST_CAP_SIGNED_SAMPLE_20261201.md) · [Sole register](../research-progress/REGISTER.md)

The added direction removes more than $1/500000$ from the squared source complement and more than $1/31250$ from the squared corner error radius, relative to the same $C,D$ trial with its exact Gram matrix. The projected centre is still negative, with magnitude below $1/4000$ at the original corner. The improved radius there still exceeds $1/25$.

## A compact direction in the planar transition

Write $g$ for the compact metric, $h$ for its marked conformal blow-up, $r=P_h^-dA$, and $w_y=Tk_y$ for the transferred retained kernel at a face point $y$. The observation of the given correction is $F_{319}(y)=-\langle w_y,r\rangle_{L^2(h)}$. The inner products below use real physical $L^2(h)$. All local two-form energies are computed in $g$ by conformal invariance. [Original transfer and marked observation](FIRST_CAP_INTERFACE_20261201.md)

On the retained disk-first product exterior, let $\rho,\theta$ be planar polar coordinates and $\phi,\psi$ the spherical colatitude and longitude, with both angles of period $2\pi$. Put $x=\rho^2$, $z=1-\cos\phi$, and $D_{\rm ch}=x+2z$. Use the annular rectangle
$$
\mathcal B=\{5/32\le\rho\le11/64,\quad 1/24\le z\le1/16\}
$$
with both angles unrestricted. Its angular variables stay away from their axes. It lies in the product face with $g=d\rho^2+\rho^2d\theta^2+d\phi^2+\sin^2\phi\,d\psi^2$. In fact $\phi<1/2$ by $1-\cos(1/2)\ge47/384>1/16$. The attaching tubes through the original bands have $\phi\ge\pi/3-5/64>1/2$, and $\rho>1/16$ excludes the marked $r_{\rm inv}\ge16$ pole blend. The planar support is interior to the original rounded face. In $\mathcal B$ the original form is
$$
A=\frac{\chi(\rho)}{2\sqrt2 D_{\rm ch}^{\,2}}
    \bigl(x\,d\theta-(2z-z^2)\,d\psi\bigr),
\qquad \chi(\rho)=1-S(8\rho-1),
$$
where $S$ is the smooth normalized step in the frozen trial. The old trial potentials $C,D$ have no derivative support here. The unused north rectangle $J$ from the previous corner proof has $\rho\le1/8$ and is disjoint from this band. [Original chordal form and pole blend](../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#matching-the-incoming-field) · [Regular product region and bands](../../../../papers/master-2/notes/E23_COUPLED_COMPACT_20261129.md)

For an interval $[a,b]$ of width $\ell=b-a$, set
$$
\eta_{[a,b]}(u)=S\bigl(4(u-a)/\ell\bigr)S\bigl(4(b-u)/\ell\bigr).
$$
The two transitions have disjoint interiors of length $\ell/4$. The bump is one on the middle half and zero outside $[a,b]$, with smooth flat jets at its ends. Take $\eta_\rho=\eta_{[5/32,\,11/64]}$, $\eta_z=\eta_{[1/24,\,1/16]}$, and $\Psi=\eta_\rho(\rho)\eta_z(z)$. Define $C_{\mathrm{ext}}=\Psi\,d\theta$ on $\mathcal B$ and extend by zero. This is an explicit smooth compact one-form. Let $t=P_h^-dC_{\mathrm{ext}}$, $\mathcal I=\langle r,t\rangle$, and $c_{\mathrm{ext}}=\|t\|_2^2$.

## A signed pairing and a quantitative norm bound

For the uncut coefficient $a_\theta=x/(2\sqrt2 D_{\rm ch}^2)$, the planar angular component of the adjoint for $dA$ is
$$
\begin{aligned}
(\delta_g dA)(\partial_\theta)
  &=-\chi L a_\theta-\chi'' a_\theta-\chi'(2\partial_\rho a_\theta-a_\theta/\rho),\\
L&=\partial_\rho^2-\rho^{-1}\partial_\rho
       +\partial_\phi^2+\cot\phi\,\partial_\phi,\\
-L a_\theta&=-2\sqrt2\,\frac{xz(x-z)}{D_{\rm ch}^4},\\
2\partial_\rho a_\theta-a_\theta/\rho&=a_\theta(3/\rho-8\rho/D_{\rm ch}).
\end{aligned}
$$
The $A_\psi$ term makes no contribution to the $\theta$ component in the diagonal product metric. In the band $z\ge1/24>121/4096\ge x$, so $-L a_\theta>0$ and $D_{\rm ch}>3x>8x/3$. The first and third terms in the product rule are nonnegative because $\chi\ge0$ and $\chi'\le0$. For $v=8\rho-1\in[1/4,3/8]$, the normalized step satisfies
$$
S'(v)\ge e^{-4/3}>1/4,\qquad
\frac{S''(v)}{S'(v)}=\frac{1-2v}{v^2(1-v)^2}\ge4.
$$
The first estimate uses $v(1-v)\ge3/16$, the normalization integral at most $e^{-4}$, and the bound $\log 2>2/3$ from the compact residual ledger. The second uses $1-2v\ge1/4$ and $v(1-v)\le1/4$. Thus $-\chi''>64$. Also $D_{\rm ch}\le633/4096<5/32$, $x\ge(5/32)^2$, and $2\sqrt2<3$ imply $a_\theta>1/3$. Consequently $(\delta_g dA)(\partial_\theta)>64/3$ throughout the band. [Uncut adjoint computation](EXTERIOR_COMPACT_DIRECTION_20261201.md#a-signed-physical-pairing-on-a-fixed-exterior-patch) · [Normalized step and its bounds](../../../../papers/master-2/notes/E23_COUPLED_COMPACT_20261129.md#scope-and-joining)

Compact integration by parts gives $\mathcal I=\tfrac12\int\langle\delta_g dA,C_{\mathrm{ext}}\rangle_g\,dV_g$. Here $\delta_g(*_g dA)=0$ and the original physical two-form pairing is conformally invariant. With $\sin\phi\,d\phi=dz$, this yields
$$
\mathcal I=2\pi^2\int_{\mathcal B}
   (\delta_g dA)(\partial_\theta)\frac{\Psi}{\rho}\,d\rho\,dz
 > \frac{2\cdot9\cdot(64/3)\cdot5}{128\cdot96}
 = \frac5{32}.
$$
In this integral and the next the two angles have already been integrated. The lower bound uses only the middle-half plateau, of widths $1/128$ and $1/96$, with $\rho^{-1}>5$ and $\pi^2>9$. The integrand is nonnegative elsewhere. In particular $t\ne0$.

The form $dC_{\mathrm{ext}}=d\Psi\wedge d\theta$ is decomposable, so its positive and negative squared pointwise norms are both $|dC_{\mathrm{ext}}|_g^2/2$. Thus
$$
c_{\mathrm{ext}}=2\pi^2\int_{\mathcal B}
        \frac{|\partial_\rho\Psi|^2+(2z-z^2)|\partial_z\Psi|^2}{\rho}
      \,d\rho\,dz.
$$
Since $0\le S'\le8$ and $\int_0^1S'=1$, $\int_0^1(S')^2\le8$. Scaling each of the two transitions gives $\int(\eta_{[a,b]}')^2\le64/\ell$, and $\int\eta_{[a,b]}^2\le\ell$. Use $\ell_\rho=1/64$, $\ell_z=1/48$, $\rho^{-1}\le32/5$, $2z-z^2\le1/8$ and $\pi^2<10$ to obtain
$$
0<c_{\mathrm{ext}}<2\cdot10\cdot\frac{32}{5}
   \left(\frac{4096}{48}+\frac{3072}{8\cdot64}\right)<12000.
$$
These analytic estimates bound the projection gain $\Gamma=\mathcal I^2/c_{\mathrm{ext}}>(5/32)^2/12000>1/500000$. They use the same $A$ that defines $r$. [Checked rational comparisons](../../../SmoothPoincare/MasterTwo/FirstCapComplementReduction.lean)

## Exact change to the previous projection

Let $P$ project onto the original pair $v_C=P_h^-dC,\ v_D=P_h^-dD$. Disjoint derivative supports give $t\perp v_C,v_D$. The original transfer gives $\langle w_y,t\rangle=\langle k_y,P_h^+dC_{\mathrm{ext}}\rangle=0$ for each centre on the two closed faces, since the whole kernel support lies in the first cap. The projection onto the enlarged span sends $w_y$ to $Pw_y$ and $r$ to $Pr+(\mathcal I/c_{\mathrm{ext}})t$. Keeping the same Gram data $a,b,c,\Delta$ for $C,D$, put $K_y=\|w_y-Pw_y\|_2$. The centre and the improved radius satisfy
$$
\begin{aligned}
m(y)&=-\langle Pw_y,Pr\rangle=q(y)Ib/\Delta,\\
r_{\perp,\mathrm{new}}&=r-Pr-(\mathcal I/c_{\mathrm{ext}})t,\\
\|r_{\perp,\mathrm{new}}\|_2^2
   &=\|r-Pr\|_2^2-\Gamma=E^2-I^2a/\Delta-\Gamma,\\
|F_{319}(y)-m(y)| &\le e_{\mathrm{new}}(y)
      =K_y\sqrt{E^2-I^2a/\Delta-\Gamma},\\
e_{\mathrm{old}}(y)^2-e_{\mathrm{new}}(y)^2&=K_y^2\Gamma .
\end{aligned}
$$
The old Gram pairing is $I=\langle r,v_D\rangle$. At the original $z_*=((-1/8,0),(p_0+\sqrt3p_1)/2)$, the earlier estimate has $K_{z_*}>4$, so the squared radius decreases by more than $16/500000=1/31250$. This compares exact enclosures using the same $E$ and kernel norm. The reduction also applies to the squared source factor when using the preceding outward bound $(1415000000)^2$ for $E^2$. [Original Gram data and corner estimates](FIRST_CAP_SIGNED_SAMPLE_20261201.md)

On both closed faces the inherited degree-one sample is $q(y)=\sqrt2e^{\sqrt2\zeta_1}(p_0\cdot n)$ for $y=(\zeta,n)$, with $1/2<q(y)<2$. For the upper bound, use $\sqrt2<3/2$, $\sqrt2/8<1/4$ and $e^v\le(1-v)^{-1}$ for $0\le v<1$. The earlier $C_*^2>19$ and $a-b^2/c>1$ imply $K_y^2=C_*^2-q(y)^2/(a-b^2/c)>15$. Thus the squared radius decreases by more than $15/500000$ on both faces. The centre bound with $q(y)<2$ is $|m(y)|<1/2000$. The earlier whole north rectangle $J$ still has source energy $>10^{-4}$, since each of the three trial derivatives vanishes there. Therefore $\|r_{\perp,\mathrm{new}}\|_2>1/100$. The exact interval still crosses zero at the corner with $e_{\mathrm{new}}(z_*)>1/25$, and on both faces with $e_{\mathrm{new}}(y)>3/100$. This concerns this enlarged span on this marked member. [Original untouched rectangle and centre bounds](FIRST_CAP_SIGNED_SAMPLE_20261201.md)

## Face interpolation and verification

The disk face $\partial D_{1/8}\times\bar V$, angular face $\overline D_{1/8}\times\partial V$, and their common corner still use the same marked $V=\{n:p_0\cdot n>1/2\}$. Degree zero vanishes. At the corner the tangential coefficients equal the same scalar $f/\sqrt2$. The original strict discarded allowance is $|f-F_{319}|<1/256$. With a common sign $\varepsilon$, verified complete-face signed sample minima $m_d,m_a$, one-sided errors $e_d,e_a$, and distinct covering radii $\eta_d,\eta_a$, the inherited full-patch threshold is
$$
\varepsilon f>\min_{i=d,a}\bigl(m_i-e_i-53000E\eta_i\bigr)-\frac1{256}.
$$
The common corner uses one retained observation and one discarded allowance. For this trial the exact radius already exceeds the magnitude of the centre before either interpolation charge. The sign of the original compact pole component and the positive common floor remain open. [Closed-face propagation and strict tail](FIRST_CAP_INTERFACE_20261201.md#face-interpolation-and-discarded-modes)

Lean checks the real projection subtraction, the same-centre error, the rational thresholds and the strict decrease given the two physical estimates. The original geometry, product derivatives, compact Stokes application and integral bounds are written calculations. The targeted `lake build SmoothPoincare.MasterTwo.FirstCapComplementReduction` passed. A separate import checked the six public types and found only `propext`, `Classical.choice` and `Quot.sound` for each declaration. The Lean pins are v4.35.0-rc3, mathlib c55e6e786f49471c72fbddbec5415808896aec1e, and DifferentialGeometry 788efe97894474c032de6dfb1289d515f613d15a. [Module](../../../SmoothPoincare/MasterTwo/FirstCapComplementReduction.lean) · [Pins](../../../lake-manifest.json)
