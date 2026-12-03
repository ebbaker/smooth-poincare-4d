# SP4-M2C E15 · Kernel-checked reciprocal word identities

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded GPT-6.2 Sol/ultra requested. Independent serving variant, realized effort and tier are unavailable. Initial request baseline `e245e5423dde`, execution checkout `fbe7858f6ab0ffae56e127fa352df0d6d0fecf6b`. Request SHA-256 prefix `3421addbbffa` and signed derivation prefix `980cf7fa568e`. [Frozen E15 request](REQUEST_M2C_E15_LEAN_WORDS_20261203.md) · [Signed derivation](../../notes/M2C_SIGNED_TRACE_AND_RECIPROCAL_GUIDE_20261203.md)

## Result

Lean verified all four equalities in an arbitrary group with hypothesis \(yx^2y^{-1}=x^3\), with \(m=x^{-1}y^2xy^{-3}\) and \(L=x^{-9}\). The certificate derives conjugation of natural powers by induction on the exponent. The relation at exponents \(8,12,18\) gives the forward conjugations to \(12,18,27\), respectively. These give the inverse triple conjugation and forward double conjugation used to evaluate the meridian. The specified factorizations then follow by group cancellation, with all negative exponents treated as integer powers. The certificate imports only `Mathlib.Algebra.Group.Basic` and uses the direct inverse projection from the given group structure. The four equalities have no axiom dependencies. The certificate covers their algebraic identities. [Lean certificate](../../numerics/M2CReciprocalWords.lean)

| Declaration | Checked equality |
| --- | --- |
| `meridianConjugation` | \(mx^{27}m^{-1}=x^{18}\) |
| `longitudeFactorization` | \(L=m(x^{27}m^{-1}x^{-27})\) |
| `longitudeMulMeridian` | \(Lm=x^{-27}mx^{27}\) |
| `longitudeMulMeridianInv` | \(Lm^{-1}=x^{18}m^{-1}x^{-18}\) |

## Pinned execution and axiom report

Ran from `formalization/` using `lake env`, the pinned Lean `4.35.0-rc3` release (commit `470d5ce1400764999581fd26d5d72b00d990b0f4`, `arm64-apple-darwin24.6.0`), and the pinned and observed Mathlib checkout `c55e6e786f49471c72fbddbec5415808896aec1e`. The manifest and toolchain SHA-256 prefixes were `839111aae86b` and `bc84812c9448`. The named source SHA-256 was `a0f7fdca7ac64c2d3ca07612d3c0386832e62d804231da29e604c0e559a474c1`. With warnings treated as errors, the command exited 0, emitted no warnings, and wrote a 157,320-byte `.olean` in scratch. [Lake manifest](../../../../formalization/lake-manifest.json) · [Lean toolchain](../../../../formalization/lean-toolchain)

```sh
scratch=$(mktemp -d /private/tmp/m2c-e15.XXXXXX)
lake env lean -DwarningAsError=true -R ../papers/master-2/numerics \
  -o "$scratch/M2CReciprocalWords.olean" \
  ../papers/master-2/numerics/M2CReciprocalWords.lean
```

```text
'M2CReciprocalWords.meridianConjugation' does not depend on any axioms
'M2CReciprocalWords.longitudeFactorization' does not depend on any axioms
'M2CReciprocalWords.longitudeMulMeridian' does not depend on any axioms
'M2CReciprocalWords.longitudeMulMeridianInv' does not depend on any axioms
```
