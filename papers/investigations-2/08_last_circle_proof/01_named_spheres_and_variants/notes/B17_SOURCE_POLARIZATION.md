# NSV-B08 · A source obstruction for scalar compact corrections

29 November 2026 (America/New_York). For Edward B. Baker III with OpenAI Codex assistance, serving details unavailable. Base 7d7a0b949290 and B11's compact \(u_1\) seed. All source statements use the original metric, pole, corrected end and radial seed. [Independent derivation](../reviews/E46_SOURCE_POLARIZATION_REPLAY.md).

The three independent-amplitude fits use \(\sigma=f\omega_-\) in the product source ball. There \(\omega_-\) is parallel, so \(\Delta\sigma=(\Delta f)\omega_-\) for every smooth scalar \(f\). Even infinitely many such local modes cannot cancel an ASD component perpendicular to \(\omega_-\). The size matters for this actual seed: every compatible compact correction whose Laplacian misses the mixed ASD plane throughout \(1/2\le\rho\le0.69\) has
\[
                    \|R-\Delta\sigma\|_Y^2>3/2000>22/44799>F_o/44799.
\]
The comparison concerns accuracy of the restored solve. It leaves the true full native ratio open. Arbitrary changes outside this source annulus, including to the first cap, the bridge, the output harmonic profile and the far-end cutoff, cannot circumvent this lower bound at fixed B11 source and local polarization.

Indeed, let \(u=|q|,\ v=\phi^2,\ t=\rho^2,\ J=\phi/\sin\phi,\ S=\eta(1/\sqrt{t})t^{-2}\). The component of \(R=P^-dA^0\) in the mixed unit ASD form \((e^{14}-e^{23})/\sqrt2\) of the physical product polar coframe is
\[
 \frac{u\phi}{2}\left[S'(1+(t+v)/12+J(-1+v/12))+S/6\right].
\]
On the annulus the frozen radial step gives \(S=A/t^2-c\), with the exact constants of E46. Its bracket is \(-c/6-2A U(v)/t^3\), where \(U=1+v/12-(1-v/12)J\). Here \(c>4,\ A<1.01,\ -v^2/160\le U\le0\). Squaring one component, integrating with the physical \(\operatorname{sinc}\phi\) volume and using the displayed radii gives the lower bound. This proves a limitation on a class of approximation methods even though its members can have nonzero trace and can pass or fail the native ratio at their own center.

To remove the identified component, change the local ASD direction. The mixed form
\[
 \Xi=\big(u\,du\wedge\sin^2\phi\,d\vartheta-u^2d\alpha\wedge\sin\phi\,d\phi\big)/\sqrt2
\]
is regular on the polar axes. Its planar factors are harmonic one-forms with linear Cartesian coefficients; its sphere factors are \(d(-\cos\phi)\) and its spherical star, both of Hodge eigenvalue 2. Product separation gives \(\Delta\Xi=2\Xi\). The compact correction \(-c\chi\Xi/24\) with \(\chi=1\) on the annulus cancels the dominant term there. Its new mixed energy there is below \(10^{-4}\). The two transition collars introduce derivative costs elsewhere, so local cancellation and global minimization must be evaluated separately. [Concrete compact correction](E47_MIXED_SOURCE_CORRECTION.md) · [Independent reconstruction](../reviews/E48_MIXED_SOURCE_REPLAY.md).

The full signed source coupling is in \((.83254,.83784)\), with squared mode norm in \((7933.46,8052.75)\). The optimal multiplier is in \((.00010338,.00010561)\), giving a global squared-residual decrease in \((.00008607,.00008849)\). At unit multiplier the global squared residual increases by more than 7931.79. Pointwise mixed/scalar orthogonality on the support leaves the E41 normal equations and cradle response unchanged. By B12 the gain gives \(F_o<21.88589\), and \(|m_j^{\rm native}|<c_0\sqrt{21.88589}\) for the E41/E32 matched native trial including end error. Its shell allowance is zero. [E47](E47_MIXED_SOURCE_CORRECTION.md) · [E48](../reviews/E48_MIXED_SOURCE_REPLAY.md).
