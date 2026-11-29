# E55 · Certified bounds on the E48 wall displacement

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded non-author packet designates GPT-6.2 Sol/ultra. Actual serving variant and effort were unavailable. Working base `7d7a0b949290` plus B33 and the fixed E48 and E52 returns. This checks the maximum in the toric height coordinate with the exact bump and original positive end germs. The certificate uses exact rational arithmetic. [Frozen packet](../research-progress/handoffs/REQUEST_E54_E55_WIDTH_THRESHOLD_20261129.md) · [B33](../research-progress/REGISTER.md#follow-through-from-the-ordered-pair-test) · [E48 bump and end heights](E48_PHASE_REPLAY_20261129.md#explicit-reversed-pair-on-an-actual-collar)

**Verdict.** The certified bracket is \(0.71462<c_*<0.71522\), with width \(0.00060\). The widened annulus still obstructs every admissible outward contact graph at \(c=71/100\). At \(c=179/250\) the strict selection inequalities give a smooth toric contact graph with the original end germs.

## Exact objective and its interval bound

Use \(a=1/16\), \(b=3/4\), \(\rho(y)=\exp(-v^2/(1-v^2))\) for \(|v|<1\), \(v=16y-6\), and \(\rho=0\) otherwise. Write \(l(y)=(3+13\rho(y))/8\), and let \(A(z)=(5/4)z(1-z)\). The lower wall and outer wall are \(l(x)\) and \(u_c(x)=l(x)+1/8+c\). Direct substitution in the actual coefficients \(F,G\) gives \(F+G=t-1/4+(5/2)y\) and \(G=y(F+G)+A(y)\). Set

\[
 D(y)=l(y)-1/4+(5/2)y,\qquad s_y=y+\frac{A(y)}{D(y)}.
\]

On the closed triangle \(a\le x\le y\le b\), \(D(y)>0\), \(s_y>y\), and the B33 height excess is

\[
 H(x,y)=\frac{A(x)}{s_y-x}+\frac18-\frac52x-l(x).
\]

Thus \(c_*=\max H\) is finite with no singular diagonal. The following interval check covers the whole triangle without assuming a location of the maximum.

Use the uniform exact grid \(x_i=a+(b-a)i/N\). On any cell \([x_i,x_{i+1}]\), a lower \(\rho\) bound comes from the minimum of the two endpoint lower bounds. The upper bound is one if the cell contains \(3/8\), and otherwise the maximum of the two endpoint upper bounds. This uses monotonic increase to the bump center and decrease after it, including its flat zero tails. Let \(A_i^-\) and \(A_i^+\) be the minimum and maximum of \(A\) on the cell, computed from its endpoints and the vertex \(1/2\) if present. With \(D_i^+=l_i^+-1/4+(5/2)x_{i+1}\) and \(m_i=\min_{j\ge i}(x_j+A_j^-/D_j^+)\), every pair with \(x\) in cell \(i\) and \(y\ge x\) satisfies \(s_y\ge m_i\). All \(m_i-x_{i+1}\) are certified positive in the run. Hence

\[
 H(x,y)\le\frac{A_i^+}{m_i-x_{i+1}}+\frac18-\frac52x_i-l_i^- .
\]

For a lower bound evaluate \(H\) at \(x=159/500,\ y=1411/4000\) using an upper bound on \(s_y\) and on \(l(x)\). With \(N=32768\) the ensuing exact bounds are

\[
 \frac{12168282374746073591517401}{17027549630406906714521600}
 \ \le c_*\le\
 \frac{1276553164769613171200467}{1784867745292131455991808}.
\]

The reported decimals round outward from these fractions. The exponential enclosure evaluates \(e^{-q}\) for \(q=v^2/(1-v^2)\ge0\). For \(q\ge24\), \(e>2\) gives the interval \([0,2^{-24}]\). Otherwise \(z=q/32<3/4\) and the alternating Taylor sums of degrees 13 and 12 enclose \(e^{-z}\) in a positive interval. Raising its endpoints to the power 32 and rounding downward and upward respectively to the \(2^{-30}\) grid gives the required outward bound. The remaining operations are exact.

## Reproducible certificate

~~~python
from fractions import Fraction as Q
from functools import lru_cache
from math import ceil, floor


@lru_cache(None)
def bump_at(x):
    v = 16*x - 6
    if abs(v) >= 1:
        return Q(0), Q(0)
    q = v*v/(1-v*v)
    if q >= 24:
        return Q(0), Q(1, 2**24)
    z = q/32
    term = partial = Q(1)
    for k in range(1, 13):
        term *= -z/k
        partial += term
    low, high = (partial-term*z/13)**32, partial**32
    scale = 2**30
    return Q(floor(low*scale), scale), Q(ceil(high*scale), scale)


def bump_on(x, y):
    left, right = bump_at(x), bump_at(y)
    high = Q(1) if x <= Q(3, 8) <= y else max(left[1], right[1])
    return min(left[0], right[0]), high


def wall(rho):
    return (3+13*rho)/8


def A(x):
    return Q(5, 4)*x*(1-x)


def D(x, rho):
    return wall(rho)-Q(1, 4)+Q(5, 2)*x


N = 32768
a, b = Q(1, 16), Q(3, 4)
grid = [a+(b-a)*i/N for i in range(N+1)]
cells = list(zip(grid, grid[1:]))
intervals = [bump_on(x, y) for x, y in cells]
suffix = [x+min(A(x), A(y))/D(y, interval[1])
          for (x, y), interval in zip(cells, intervals)]
for i in range(N-2, -1, -1):
    suffix[i] = min(suffix[i], suffix[i+1])

upper = Q(-1)
for (x, y), interval, phase_floor in zip(cells, intervals, suffix):
    denominator = phase_floor-y
    assert denominator > 0
    a_high = A(Q(1, 2)) if x <= Q(1, 2) <= y else max(A(x), A(y))
    upper = max(upper, a_high/denominator + Q(1, 8)
                - Q(5, 2)*x - wall(interval[0]))

x, y = Q(159, 500), Q(1411, 4000)
phase_ceiling = y + A(y)/D(y, bump_at(y)[0])
lower = A(x)/(phase_ceiling-x) + Q(1, 8) - Q(5, 2)*x - wall(bump_at(x)[1])
assert Q(71462, 100000) < lower <= upper < Q(71522, 100000)
print(lower, upper)
~~~

## Two actual displacements and the seam checks

The ratio \(s=G/(F+G)\) increases with the chosen phase and decreases strictly with \(t\) for each \(0<x<1\). Hence \(H(x,y)<c\) is precisely the ordered inequality \(\Theta(x,u_c(x))<\Theta(y,l(y))\). Increasing \(c\) lowers the lower phase wall and leaves the upper phase wall fixed. The two end phases and the strict other inequalities verified in E48 remain valid. The constant germs \(t_*=7/16\) stay strictly between the walls near both seams and axes, because there \(l=3/8\) and \(u_c\ge1/2\). At \(c=179/250>0.71522\) every ordered pair has the required gap. The strict smooth selection agrees with the unchanged end germs on open neighborhoods. [E47 selection](E47_PHASE_SELECTION_20261129.md) · [E48 seams](E48_PHASE_REPLAY_20261129.md#explicit-reversed-pair-on-an-actual-collar)

At \(c=71/100\) the explicit lower-bound pair in the certificate has \(H(x,y)>c\). The entire torus at \((y,l(y))\) lies inside every admissible graph. The torus on its action ray with coordinate \(x\) has height above \(u_c(x)\) and misses the closed graph domain. Both lie in the \(t>1/4\) positive action chart. At fixed \(s=s_y\) their total action coordinate is \(A(z)/(s-z)\), with derivative \((5/4)(1+s(1-s)/(s-z)^2)>0\) for \(x\le z\le y\). The exterior torus is therefore the smaller homothetic torus. The two full tori and positive axial germs meet the ray separation premises of the E52 inward-flow and cotangent intersection argument, including for noninvariant heights and arbitrary exact gauges. Both tested broadened strips fit below \(t=3\). The calculation uses the untapered exact E44 form through this range, and any exterior taper is beyond the tested strip. The resulting restriction is on this toric family. [E44 exact collar](E44_TORIC_ENTRY_CHALLENGE_20261129.md#actual-exact-collar-and-finite-width-to-the-standard-exterior) · [E52 radial obstruction](E52_RADIAL_GAP_REPLAY_20261129.md)
