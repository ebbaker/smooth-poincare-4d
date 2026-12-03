# 14-B04 / E07 · The intrinsic square and the original wall

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The selected lead was Astra/ultra, and the fixed E assignments used gpt-6.2-sol/ultra. Independent serving telemetry was unavailable. Work began at ef772fc2f015. The concurrent scientific return through master R30 was committed as 88b375105977. The Lean pins and formal baseline agree across these commits. The R04 derivation used here has SHA-256 prefix 0f371b2609f1. [Prospective decisions](REQUEST_14_INTRINSIC_CUTOFF_20261203.md) · [Master R04](../../../../../papers/master-2/notes/M2C_FINITE_VOLUME_AT_A_TAME_PUNCTURE_20261203.md)

## One germ and its anti-invariant part

Take a real smooth primitive \(A\) near the punctured closed Euclidean four-ball of radius \(R>0\), with \(F=dA\). Use the complex orientation and the ordered positive Cartesian volume; the square is unhalved. The given positive almost complex structure \(J\) is smooth across the centre. Strict taming means \(F(v,Jv)>0\) for every nonzero real tangent vector, pointwise off zero. The projections are \(H=(F+J^*F)/2\) and \(B=(F-J^*F)/2\). The metric is \(g=(g_0+J^*g_0)/2\).

In any complex basis \((v,Jv,w,Jw)\), write \(a,d\) for the two diagonal Hermitian coefficients, \(p,q\) for the two mixed invariant coefficients. Taming evaluated on the first complex line and on the complementary line obtained by completing the square gives \(a>0\) and \(ad-p^2-q^2>0\). The half-difference has only two free entries. Its square is the sum of all six increasing coefficient squares. Normalizing a positive pair, projecting the second pair off the entire first complex line, and normalizing again produces a unitary basis even at a repeated curvature eigenvalue. In another positive frame the square coefficient and the metric volume both acquire the change-of-basis determinant. Thus
\[
        0\le |B|_g^2\,dV_g=B\wedge B\le F\wedge F .
\]
The integral theorem uses the square root of the actual Gram determinant as the measure density. It gives \(\lvert B\rvert_g\in L^2(dV_g)\) without a measurable eigenframe input. A sparse lower bound on the outward traces of \((A-df)\wedge F\), on independently chosen annular gauges, gives the same conclusion via the public gauge and shell Stokes theorems. Positive-square repairs agreeing in germ on the test spheres give finite original volume by the previously checked necessity implication. [Pointwise algebra](../../../../SmoothPoincare/QAF/IntrinsicTameSquare.lean) · [Unitary frame](../../../../SmoothPoincare/QAF/TameUnitaryFrame.lean) · [Gram density](../../../../SmoothPoincare/QAF/TameHermitianDensity.lean) · [Measured energy](../../../../SmoothPoincare/QAF/TamePuncturedEnergy.lean) · [Repair necessity](../../../../SmoothPoincare/QAF/RoundRelativeRepair.lean)

## Why the derivative of the inner cutoff costs nothing

For any real covector \(\alpha\), let \(K=\alpha\wedge(-\alpha\circ J)\), and write \((a,b,c,d)\) for its **covector** entries in the paired basis above. With \(z=cv-dJv-aw+bJw\), the exact identity is \((F\wedge K)(v,Jv,w,Jw)=F(z,Jz)\). It gives nonnegativity, including at \(z=0\), and \(B\wedge K=0\) as an actual four-form. Put \(s=|x|^2\), \(\eta=-ds\circ J\), \(D=d\eta\). The derivative of \(u(s)\eta\) is \(u(s)D+u'(s)K\) with \(\alpha=ds\). Monotonicity of \(u\) permits discarding the second term. On every closed shell the cutoff takes values 0 and 1 on the inner and outer spheres. Stokes for \(F\wedge u(s)\eta\) then gives
\[
   \int_{r<|x|<a}u(s)F\wedge D\le\int_{S_a}F\wedge\eta .
\]
All choices of \(r\) use the same \(F,J,a\) and the same outer flux. [Covector and derivative identities](../../../../SmoothPoincare/QAF/TameRadialCutoff.lean) · [Original wall trace](../../../../SmoothPoincare/QAF/TameCutoffStokes.lean)

## Trace and compact complement

In coordinates adapted to \(J(0)\), \(D_0(u,v)=4\langle J(0)u,v\rangle\). Operator-norm continuity gives \(D_x(v,J_xv)\ge2\|v\|^2\) on a single ball for all vectors. Apply it also to \(J_xv\) and average to get \(D_x(v,J_xv)\ge2 g_x(v,v)\). If \(\Omega_J(u,v)=g(Ju,v)\), the Cartesian coefficient \(t\) of \(H\wedge\Omega_J\) is the complex trace of \(H\) times the metric volume density. Writing the positive Hermitian block as a sum of two positively weighted rank-one forms gives \(2t\le(H\wedge D)(e)\). For any continuous test two-form \(D\) through the centre the mixed term satisfies
\[
  |(B\wedge D)(e)|\le 12\|D\|\,|B|_g\,\frac{dV_g}{dx}.
\]
The six complementary products yield this constant. Positivity of the Gram density and the finite original square volume give integrability of the error on the punctured ball. The smooth cutoffs are one on \(|x|\ge 2\epsilon\). Exhausting the ball yields
\[
  2\int_{0<|x|<a} t\,dx
  \le \int_{S_a} F\wedge\eta + \int_{0<|x|<a}|(B\wedge D)(e)|\,dx .
\]
For a larger prescribed wall \(R\), the fixed positive radius \(a\) lies inside the coercivity neighborhood. Add the smooth compact annulus \(a\le |x|\le R\) on the original fields. This proves full-wall integrability and explains which radius carries the quantitative flux estimate. [Levi estimate](../../../../SmoothPoincare/QAF/TameRadialLevi.lean) · [Intrinsic trace](../../../../SmoothPoincare/QAF/TameHermitianTrace.lean) · [Mixed error](../../../../SmoothPoincare/QAF/TameCutoffError.lean) · [Exhaustion and bound](../../../../SmoothPoincare/QAF/TameTraceIntegral.lean) · [Full-wall theorem](../../../../SmoothPoincare/QAF/TameFixedWall.lean)

The local calculation also applies on coordinate balls in the spin of the Poincaré homology sphere and the Higman-group homology sphere. Applying recognition would require the globally marked member with the retained pole and both overlaps on that same member. The local estimates contain no such existence input. [Signed native and local controls](RETURN_14_B03_B04_FIXED_GERM_20261203.md)

## Closed coefficients on the full ball

Each increasing Cartesian Hermitian coefficient is bounded by twice the trace density. Pairing the two parts with the six complementary coordinate forms gives vector-valued integrability of the original curvature. For a compactly supported smooth test one-form \(\alpha\), choose a compactly supported smooth scalar \(f\) in a smaller ball with \(df(0)=\alpha(0)\). The corrected \(\beta=\alpha-df\) satisfies \(d\beta=d\alpha\) and \(\|\beta(x)\|\le C\|x\|\) near zero. The inner cutoff derivative costs at most \(K/\epsilon\) on its transition annulus. Testing the same \(F\) against the actual differentiated cutoff test lets this bounded error tend to zero against \(\|F\|\in L^1\). Stokes applies off zero and the other term converges by domination. The public theorem allows any two-form \(G\) agreeing with \(dA\) on the punctured ball. It proves integrability of \(G\) on the whole open ball and \(\int G\wedge d\alpha=0\) for all such tests, independently of its value at the centre. It also returns integrable Hermitian trace and square-integrable anti-invariant norm on the same germ. [Six physical coefficients](../../../../SmoothPoincare/QAF/TameCoefficientMass.lean) · [Compact test subtraction](../../../../SmoothPoincare/QAF/TamePointTest.lean) · [Weak Stokes and dominated convergence](../../../../SmoothPoincare/QAF/TamePunctureWeakClosure.lean) · [Assembled coefficient extension](../../../../SmoothPoincare/QAF/TameCoefficientExtension.lean)

The surviving local implication is the smooth, strictly taming relative repair from these coefficient data, including literal recovery of \(A\) on the prescribed collar. TAM E30 uses a uniform lower bound over the normalized wall tests in E13. [First missing supplier and separate sparse-gauge route](../../../reviews/M2FC_FIXED_TAME_PUNCTURE_20261203.md)
