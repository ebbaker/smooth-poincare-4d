# QAF-F10-E03 · Two-sided collar packets, revision 1

1 December 2026, for Edward B. Baker III with OpenAI Codex. Starting checkout
`e44375e3`. Selected lead GPT-6.2 Astra/ultra. The fixed E packets below
request GPT-6.2 Sol/ultra. Use the [R01–R09 edition and package pins](../../../research-overview/02_OVERVIEW.md)
and [owner register](../02_REGISTER.md). The source is `lem:ball-match` in
blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`. Coordinates are the original
positive Euclidean four-chart. Write j_s(n)=sn for n on the unit three-sphere.

* E03a, CollarTraceAlgebra.lean. For s>0, n on the unit sphere and two
  Cartesian two-forms F,G, assume F.compContinuousLinearMap(Dj_s(n)) =
  G.compContinuousLinearMap(Dj_s(n)). Prove orientedSquare ((1-t) • F + t • G)
  = (1-t)*orientedSquare F + t*orientedSquare G for every real t.
  Public name `orientedSquare_interpolation_of_trace_eq`, namespace SmoothPoincare.QAF.
  No condition on mixed slots.
* E03b, CollarRadialPrimitive.lean. On a Cartesian annulus lo<|x|<hi with
  0<lo<s<hi, take a smooth closed Cartesian two-form B, with
  (B (j_s n)).compContinuousLinearMap(Dj_s(n))=0 for every n. Construct
  the radial integral from s, smooth on the open annulus, with full derivative
  B and zero as a Cartesian covector on the whole cut. Prove zero normal
  component wherever possible. Return a public existence theorem retaining
  the constructed field. No supplied potential.
* E03c, CollarGauge.lean. For 0<a<s, on the actual open Cartesian annulus
  s-a<|x|<s+a, two smooth primitives with equal full derivatives have a single
  smooth real gauge realizing their difference. Starting from a smooth
  transported cap on an open neighborhood of the closed ball, localize the
  gauge, retain its curvature and its center germ, and obtain literal agreement
  on a smaller open two-sided collar. Use the exact same exterior input.

Each slot owns only its named Lean file and its own dated return in this
directory. Return checked types and the first unsolved implication if encountered.
Escalate any proposed stronger trace, changed exterior, or omitted open collar.
The lead owns compactness, same-exterior integration, Moser dependencies,
public verification, blueprint and registers. No new pins or project axioms.
