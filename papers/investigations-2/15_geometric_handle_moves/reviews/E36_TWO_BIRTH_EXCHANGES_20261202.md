# SP4-GHM-E36 · Two braid relations after one further birth

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex
assistance. This bounded reader inherited the parent configuration.
The serving variant, effort and tier are unavailable. Checkout
`fd274ac32958007de87788c1a8a3aaa609b6adc0`. Working SHA-256 prefixes
are B07–B08 `8097bbdc321a`, E12 `3271c26c7a94`, E24
`6bb228096742` and E26 `86239e621a37`. All maps and isotopies are
oriented and smooth, with the original protected ball and collar
fixed. The result uses the symmetric neck representatives of E26.
[E36 freeze](../research-progress/handoffs/B07_B08_DESCENT_AND_DISK_TRANSPORT_20261202.md) ·
[E12](E12_NECK_EXCHANGE_20261202.md) ·
[E24](E24_STABILIZATION_FIBER_20261202.md) ·
[E26](E26_LOCALIZATION_AND_SWAPS_20261202.md)

**Result.** One common ordered exchange of the two born plumbings
gives both braid relations with the extended E26 exchanges. The
connector comparison reduces to individual frame twists, each
trivial in the collar of its punctured product. The relations and
old-side support imply that the extension of \(\kappa=pq^{-1}\)
is the identity relative to \(K\) after adding one further
split even product. This is a statement on the twice-stabilized
cut.

## Choose a shared birth connector

Write \(P_C=N(C_3,A)\), \(P_B=N(B,T)\), and \(N_1=N(U,V)\)
for the ordered product plumbings. In the once-stabilized closed
level \(M\cong\#_2(S^2\times S^2)\), the connector for \(p\)
joins \(P_C\) to \(N_1\), and the connector for \(q\) joins
\(P_B\) to \(N_1\). Each is a thin tube on its chosen arc with
collars on the two inner spheres. In either individual comparison
the old plumbing lies in the old side. The two old plumbings
themselves may overlap.

In the first birth summand the exterior of the small \(N_1\),
up to the original connected-sum seam, is a product
\(S^3\times I\). Choose a short radial path in this exterior
leaving the collared \(\partial N_1\) away from the two old tube
feet. It can be chosen to exit both old collars and miss the
two tube cores thereafter. In product coordinates one may choose
its \(S^3\) point off the projections of the two old smooth
arc cores and then use thin tubes, with margins on compact
subintervals. Use a coordinate ball \(L\) at its free end in
the first birth side, away from the old supports. Thin
representatives can be taken as in E26. If the old collar or tube
widths need reducing, a supported collar and normal rescaling
conjugates each exchange by an ambient isotopy fixing its nuclei
and \(K\). This preserves the input components and the maps on
the nuclei. For already thin representatives one can choose
\(L\) and the new core off the given tube supports, with the
new core sharing only the starting collar.
[E12, connector support](E12_NECK_EXCHANGE_20261202.md#support-and-framed-exchange) ·
[E26, symmetric representatives](E26_LOCALIZATION_AND_SWAPS_20261202.md#choose-the-swaps-with-controlled-squares)

Perform the further even product birth in \(L\), forming
\(M^+\cong\#_3(S^2\times S^2)\), and take its small ordered
plumbing \(N_2\). Continue the new arc across that neck to
\(N_2\) and use it for one symmetric exchange \(r\) of
\(N_1,N_2\). Its support is entirely in the birth side off
both old plumbings, and the old representatives extend by the
identity across the new summand. The common segment at \(N_1\)
uses a collar of its actual boundary. Collars can be enlarged
there to contain both old collar pieces and the radial exit.
For each comparison individually, the remainder of the new
tube is disjoint from the old connector tube. In each case the
three inner collars and the two tubes form a connector with
one outer boundary. After capping the three inner boundaries,
it is three standard balls joined by two 1-handles whose
incidence graph is a tree, hence a standard four-ball.
Rounding the outer corners preserves the collars where the
maps are defined. We use two four-holed-ball connectors, one for
each old exchange and this very same \(r\). Neither construction
requires simultaneous disjointness of \(P_C,P_B\) or of the
two old connectors.

## Compare the two words on each support

Consider one old exchange \(a\) at a time, with corresponding
old nucleus \(P_a\). Use the actual identification
\(P_a\longrightarrow N_1\) of \(a\) and the actual
identification \(N_1\longrightarrow N_2\) of \(r\).
On the other directions they use their literal inverses, and
they fix the third nucleus. Both \(ara\) and \(rar\) send
\(P_a\) to \(N_2\) by the composition of those two
identifications, send \(N_2\) back by its inverse, and act
by the identity on \(N_1\). This calculation also applies
in the matching nucleus collars. The choice of one ordered
parametrization on \(N_1\) transports to each end along the
relevant edge. Only those pairwise identifications enter the
calculation.

Cap the connector by three auxiliary parametrized four-balls.
The symmetric model for each exchange has a capped extension
isotopic to the identity relative to the outer boundary of
its own capped connector. It swaps its two caps by mutually
inverse maps on the cap charts, and extends by the identity on
the third cap. Move each such extension and its isotopy into
the common capped connector. If two choices of an auxiliary
cap chart differ on the inner sphere, the oriented
\(S^3\)-parametrization change extends over a coordinate
four-ball using a collar and the connectedness of
\(\operatorname{Diff}^+(S^3)\). Conjugating the individual
capped extension by that chart comparison retains its ambient
isotopy to the identity and its inverse cap identifications. The two
auxiliary chart comparisons are made in separate proofs of
the relations. The physical map \(r\) remains fixed.
[Hatcher, p. 553, the Smale conjecture](https://pi.math.cornell.edu/~hatcher/Papers/SmaleConjecture.pdf#page=1) ·
[E26, exact cap exchange model](E26_LOCALIZATION_AND_SWAPS_20261202.md#choose-the-swaps-with-controlled-squares)

The two capped words agree exactly on the three caps for the
same composition calculation used on the nuclei. Their quotient
fixes each cap with its parametrization, and it is isotopic to
the identity on the capped connector relative to its outer
collar by composing the cap-motion isotopies. The path of the
three parametrized caps under this isotopy is therefore a
based loop of ordered disjoint ball embeddings. The argument
uses actual capped isotopies of the two exchanges and so
supplies a trivial capped component for this particular
quotient.

For a compact family of such embeddings, uniformly shrinking
each ball in its chart and linearizing at its center reduces
the loop to one of ordered centers and oriented frames.
Isotopy extension implements this comparison with the outer
collar fixed. Ordered centers in the interior of \(D^4\)
have simply connected configuration space. Fill a loop in
\((\operatorname{int}D^4)^3\) and use relative general
position to avoid its pairwise diagonals, which have
codimension four. The frame bundle in these coordinates is
trivial, with one \(\pi_1 SO(4)\cong\mathbb Z/2\)
coordinate per ball. Thus the only possible connector
components from this cap loop are the three individual
boundary twists. The relative evaluation argument is the
ball-with-fixed-outer-collar version of Giansiracusa's proof of
Proposition 3.1. It analyzes motions of the marked caps while
the outer collar is fixed.
[Giansiracusa, §3, proof of Proposition 3.1](https://arxiv.org/pdf/math/0510599#page=8)

Upon removing the auxiliary caps and reattaching the actual
nuclei, put each twist in a small outer collar of its one
punctured product. That product with the collar added is
again \((S^2\times S^2)\setminus\operatorname{int}D^4\).
The twist is trivial relative to its single boundary by
Giansiracusa's Proposition 3.7 for one puncture. Straighten the
killing isotopy at that boundary and extend it by the identity
in the rest of \(M^+\). Each twist dies in this way on its
own. This proves \(prp=rpr\) and \(qrq=rqr\) in the
smooth relative component group of the enlarged cut, with
\(K\) fixed.
[Giansiracusa, Proposition 3.7, pp. 11–12](https://arxiv.org/pdf/math/0510599#page=11)

## Relift the old representative and use the relations

Denote the extra-step stabilization on relative components by
\(\lambda\). A representative of a class on \(M\) relative
to \(K\) can be adjusted by a relative ambient isotopy to
fix \(L\) with its collar, using shrinkage and transport of
collared coordinate balls. Any two lifts fixing both \(K,L\)
of the same relative class have difference in the kernel of
capping both balls, because forgetting just \(L\) already
identifies them. Giansiracusa's two-puncture case on
\(\#_2(S^2\times S^2)\) identifies the kernel as the
order-two group generated by the twist at \(K\), equivalently
at \(L\). Extending across the extra birth sends the twist
at \(K\) to the single-boundary twist of
\(\#_3(S^2\times S^2)\) punctured at \(K\), which
vanishes by the one-puncture case. Thus the extra-step
relative component is independent of the additional-ball lift.
When the original diffeomorphisms already fix \(L\), this
is their extension by the identity. This also covers the
relative changes of support width used in the connector
placement.
[Giansiracusa, Propositions 3.1 and 3.7](https://arxiv.org/pdf/math/0510599#page=8)

E26 represents \(\kappa\) on the once-stabilized level by
a map supported in \(P_C\). That map fixes \(L\) and its
extension commutes literally with the birth-only \(r\).
The lift comparison shows that this is the same component
\(\lambda(\kappa)\) as the quotient of the two extended
exchanges. In the following calculation write \(p,q,\kappa\)
for their images under \(\lambda\). The E26 involution
relations give \(p\kappa p=\kappa^{-1}\) and
\(q=\kappa^{-1}p\). Using \([r,\kappa]=1\), one obtains
\[
q r q=\kappa^{-1}p\kappa^{-1}r p=p r p,\qquad
r q r=\kappa^{-1}r p r.
\]
The two braid relations imply
\(r p r=\kappa^{-1}r p r\), so \(\lambda(\kappa)=1\).
Equivalently, the two old swaps extended by identity have
the same relative smooth ambient component on \(M^+\).

This proves triviality after one specified extra product.
Descending the isotopy would require control of the added
plumbing and its collar throughout the path. The braid
construction uses cap motions and collar isotopies without
that restriction. Its conclusion leaves the once-stabilized
class and its R03 endpoint minimum open.
