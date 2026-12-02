"""TAM-E06 floating-point checks of the scale-covariant shell construction.

Curvatures on the shell are divided by c(r), and primitives by r*c(r).
The inner curvature is divided by c(a). The proof is in the E06 note.
"""

import math
import platform

import numpy as np


J = np.array([[0, -1, 0, 0], [1, 0, 0, 0], [0, 0, 0, -1], [0, 0, 1, 0]])
OMEGA = J.T
TOL = 2e-12


def wedge(left, right):
    product = left[..., :, None] * right[..., None, :]
    return product - product.swapaxes(-1, -2)


def quadratic_min(skew):
    matrix = skew @ J
    return np.linalg.eigvalsh((matrix + matrix.swapaxes(-1, -2)) / 2)[:, 0]


def step(t):
    value = np.array(t >= 1, dtype=float)
    slope = np.zeros_like(value)
    active = (t > 0) & (t < 1)
    x = t[active]
    exponent = 1 / (1 - x) - 1 / x
    # The cold tail is evaluated with a nonpositive exponent.
    tail = np.exp(-np.abs(exponent))
    value[active] = np.where(exponent >= 0, 1 / (1 + tail), tail / (1 + tail))
    slope[active] = tail / (1 + tail) ** 2 * (1 / x**2 + 1 / (1 - x) ** 2)
    return value, slope


def sample_directions(count, rng):
    points = rng.normal(size=(count, 4))
    return points / np.linalg.norm(points, axis=1)[:, None]


def radial_model(power, rng):
    minimum = min(1.0, power / 2)
    dilatation = max(1.0, power / 2) / minimum
    log_r4_a = (dilatation / 2) * math.log(2 + 4 * math.pi * dilatation**2)
    log_r5_a = log_r4_a + 2 * dilatation**2
    log_r6_a = log_r5_a + 4 * dilatation**2
    log_b_a = log_r6_a + math.log(2)
    logs = np.unique(np.concatenate([
        np.linspace(left, right, 3001)
        for left, right in zip([0, log_r4_a, log_r5_a, log_r6_a],
                               [log_r4_a, log_r5_a, log_r6_a, log_b_a])
    ]))
    n = sample_directions(len(logs), rng)
    fixed = np.array([0.3, -0.5, 0.7, 0.4])
    fixed /= np.linalg.norm(fixed)
    n[0] = J @ fixed  # Jn=-fixed detects the adverse primitive sign at r=a.
    jn = n @ J.T
    fixed_projection = n @ fixed
    tangent_fixed = fixed - fixed_projection[:, None] * n
    radial_block = wedge(n, jn)
    exterior = (OMEGA + (power / 2 - 1) * radial_block) / minimum
    normalized_exterior_primitive = jn / (2 * minimum)
    skew_norm = np.linalg.norm(exterior, ord=2, axis=(1, 2))
    curvature_min = quadratic_min(exterior)
    np.testing.assert_allclose(curvature_min, 1, atol=TOL, rtol=0)
    np.testing.assert_allclose(skew_norm, dilatation, atol=TOL, rtol=0)

    # A_b = A_e + d(K*a**power * <n,fixed>). The worst-case inner
    # physical primitive norm is (K+1/2)*a**(power-1).
    gauge_size = math.pi * dilatation * minimum - 0.55
    assert (gauge_size + 0.5) <= math.pi * dilatation * minimum
    correction = (gauge_size / minimum) * np.exp(-power * logs)
    normalized_radial_primitive = normalized_exterior_primitive + correction[:, None] * tangent_fixed
    radial_action = np.einsum('ij,ij->i', normalized_radial_primitive, jn)
    assert radial_action[0] < 0
    past_r4 = logs >= log_r4_a
    # P/(r^2*c(r)) = 1/(2*minimum) on this model.
    alpha_margin = radial_action[past_r4].min()
    beta_norm = np.linalg.norm(normalized_radial_primitive[past_r4], axis=1).max()
    assert alpha_margin + TOL >= 1 / (4 * minimum * dilatation)
    assert beta_norm <= dilatation / minimum + TOL

    relative_gauge = correction[:, None] * tangent_fixed
    inner_trace = np.exp(-power * logs)[:, None] * (
        normalized_exterior_primitive + gauge_size / minimum * tangent_fixed
    )
    radial_integral = -np.expm1(-power * logs)[:, None] * normalized_exterior_primitive
    np.testing.assert_allclose(normalized_radial_primitive, inner_trace + radial_integral,
                               atol=TOL, rtol=0)

    eta, eta_slope = step((logs - log_r4_a) / (2 * dilatation**2))
    taper, taper_slope = step((logs - log_r5_a) / (4 * dilatation**2))
    eta_prime = eta_slope / (2 * dilatation**2)
    taper_prime = taper_slope / (4 * dilatation**2)
    psi = 1 - taper
    assert eta_prime.max() <= 1 / dilatation**2 + TOL
    assert taper_prime.max() <= 1 / (2 * dilatation**2) + TOL
    curvature = ((eta + 2 * dilatation * psi)[:, None, None] * exterior
                 + eta_prime[:, None, None] * wedge(n, normalized_radial_primitive)
                 - (2 * dilatation * taper_prime)[:, None, None]
                 * wedge(n, normalized_exterior_primitive))
    curvature_floor = quadratic_min(curvature)
    assert curvature_floor.min() >= 0.5 - TOL
    outer = logs >= log_r6_a
    np.testing.assert_allclose(curvature[outer], exterior[outer], atol=TOL, rtol=0)
    normalized_glued_primitive = (
        eta[:, None] * normalized_radial_primitive
        + (2 * dilatation * psi)[:, None] * normalized_exterior_primitive
        - taper[:, None] * relative_gauge
        - (taper_prime * correction * fixed_projection)[:, None] * n
    )
    np.testing.assert_allclose(normalized_glued_primitive[outer],
                               normalized_exterior_primitive[outer], atol=TOL, rtol=0)

    # Explicit positive specialization of the inner extension in the proof.
    # P_* / P(a) blends (minimum/2)*(r/a)^2 into (r/a)^power on [0.9,0.99].
    s = np.linspace(0.01, 1, 3001)
    q, q_slope = step((s - 0.90) / 0.09)
    center_profile = (minimum / 2) * s**2
    outer_profile = s**power
    profile = (1 - q) * center_profile + q * outer_profile
    profile_prime = ((1 - q) * minimum * s + q * power * s**(power - 1)
                     + (q_slope / 0.09) * (outer_profile - center_profile))
    horizontal = (2 * dilatation / minimum) * profile / s**2
    radial = (dilatation / minimum) * profile_prime / s
    np.testing.assert_allclose(horizontal[s < 0.9], dilatation, atol=TOL, rtol=0)
    np.testing.assert_allclose(radial[s < 0.9], dilatation, atol=TOL, rtol=0)
    inner = s < 0.9
    inner_jn = sample_directions(inner.sum(), rng) @ J.T
    normalized_center_primitive = (horizontal[inner] / 2)[:, None] * inner_jn
    np.testing.assert_allclose(normalized_center_primitive,
                               (dilatation / 2) * inner_jn, atol=TOL, rtol=0)
    assert min(horizontal.min(), radial.min()) >= dilatation - TOL
    np.testing.assert_allclose(horizontal[-1], 2 * dilatation / minimum, atol=TOL, rtol=0)
    np.testing.assert_allclose(radial[-1], dilatation * power / minimum, atol=TOL, rtol=0)

    if power == 6:
        # Direct Q pullback at unit points for Q(x) = |x|^2 x, where c(1)=1.
        jacobian = np.eye(4) + 2 * n[..., :, None] * n[..., None, :]
        np.testing.assert_allclose(exterior, jacobian.swapaxes(-1, -2) @ OMEGA @ jacobian,
                                   atol=TOL, rtol=0)
        square_density = 2 * (exterior[:, 0, 1] * exterior[:, 2, 3]
                              - exterior[:, 0, 2] * exterior[:, 1, 3]
                              + exterior[:, 0, 3] * exterior[:, 1, 2])
        np.testing.assert_allclose(square_density, 6, atol=TOL, rtol=0)

    print(f'r^{power:g} alpha: Lambda={dilatation:g}, required log ratio={log_r6_a:.9f}, '
          f'tested={log_b_a:.9f} ({len(logs)} shell points, {len(s)} inner points)')
    print(f'  A_b(Jn)/(r*c) at adverse inner point: {radial_action[0]:.9f}')
    print(f'  Beyond r4: min Hopf component={alpha_margin:.9f}, max primitive norm={beta_norm:.9f}')
    print(f'  Minimum of tested F\' taming ratio: shell={curvature_floor.min():.9f}, '
          f'inner={min(horizontal.min(), radial.min()):.9f}')
    print('  Outward radial normalization and outer full primitive agreement pass.')


def main():
    print(f'Python {platform.python_version()}, NumPy {np.__version__}, seed 20261202')
    rng = np.random.default_rng(20261202)
    for power in (6, 0.5):
        radial_model(power, rng)
    print('ALL TAM-E06 CHECKS PASS')


if __name__ == '__main__':
    main()
