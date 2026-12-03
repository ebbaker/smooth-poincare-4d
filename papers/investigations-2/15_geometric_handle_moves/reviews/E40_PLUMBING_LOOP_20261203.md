# SP4-GHM-E40 · The relative loop of the second plumbing

3 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex
assistance. Selected E routing was GPT-6.2 Sol/ultra. The helper reused
the configured session. The serving variant, effort and tier are
unavailable. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`.
Working SHA-256 prefixes are B09–B10 `86a5f67c2c0e`, E36
`af9dfaf81c1c`, E37 `b49af473515b` and the integrated plumbing
manuscript `de2de3702d08`. Work is smooth, oriented and relative to the
original protected ball \(K\) and its collar.
[E40 freeze](../research-progress/handoffs/B09_B10_RELATIVE_BRAID_AND_COLLAR_20261203.md) ·
[E36](E36_TWO_BIRTH_EXCHANGES_20261202.md) ·
[E37](E37_TWO_BIRTH_REPLAY_20261202.md)

**Result.** Each individual braid isotopy can keep the parametrized
restrictions on both end nuclei constant. The algebraic cancellation
still traces a loop of the actual second plumbing. With the conventions
below it is the reverse of one old-side path followed by its translate
through the common birth exchange, expressed in the original
parametrization. The connecting class caps to \(\kappa\) on the
once-marked, once-stabilized cut. No identification of the two path
segments modulo ambient trace loops is supplied by the symmetric
cap motions.

## The two braid paths with stationary end restrictions

Let \(M_2\) and \(M_3\) be the once- and twice-stabilized closed
levels and \(N_2\subset M_3\) the second plumbing. Write
\(P,Q,R\) for the actual extended maps representing \(p,q,r\), with
\(R\) the same symmetric exchange in both comparisons. In a
four-holed connector for either old exchange \(A_0=P\) or
\(A_0=Q\), label its three caps \(0,1,2\) in the order of the
old nucleus, \(N_1\), and \(N_2\). Use the exact inverse
parametrizations of each swap on its two caps. For each capped
map choose its isotopy from identity supported in its own
capped two-cap connector. In the common capped connector these
isotopies can be compared after the cap chart extensions of E36.
Each individual isotopy fixes the third cap throughout.

Concatenate cap motions by applying the rightmost map first.
In both \(A_0 R A_0\) and \(R A_0 R\), labelled cap 0
follows the \(A_0\)-motion from 0 to 1 and then the
\(R\)-motion from 1 to 2, with an idle interval. Labelled
cap 2 follows the \(R\)-motion from 2 to 1 and then the
\(A_0\)-motion from 1 to 0, also with an idle interval.
These statements concern whole parametrized caps, using the
identical incoming parametrization before each active segment.
In the difference loop both end-cap tracks therefore retrace
up to moving the idle intervals. When shrinking cap embeddings
and linearizing at their centers, their frame coordinates cancel.
The ordered center loop is null by codimension-four avoidance
of the collision diagonals. Any possible remaining frame
coordinate is on the middle cap. This calculation needs no
choice of its parity.

The quotient of the two capped words fixes all three cap charts.
The capped isotopy is relative to the fixed outer collar, so
this evaluation argument produces only the possible inner
middle-cap twist. The relative isotopy on the uncapped connector
to that twist extends by identity on the three nuclei. The twist
itself dies in the collar of the once-punctured product
\(N_1\), off both outer nuclei. Thus one can choose a path
\(A_0 R A_0\leadsto R A_0 R\) with constant restrictions on
both outer nuclei, and constant inverse restrictions there as
well. For example, use a quotient path on the right of
\(R A_0 R\) that fixes those nuclei pointwise. The two words
interchange the outer nuclei by the same parametrizations, which
also verifies the assertion for inverse restrictions. The frame
test takes place separately in the two connector models. It
slides no physical \(R\) port between them.
[E36, capped comparison](E36_TWO_BIRTH_EXCHANGES_20261202.md#compare-the-two-words-on-each-support) ·
[Giansiracusa, Propositions 3.1 and 3.7](https://arxiv.org/pdf/math/0510599#page=8)

## An actual loop from the cancellation algebra

Write \(i:N_2\hookrightarrow M_3\) for its inclusion, with
the collar understood, and \(j=R^{-1}i\) for its
parametrized copy at \(N_1\). Let \(F\) be the group of
diffeomorphisms fixed near \(K\) and fixing the parametrized
\(N_2\) and its collar. Use the original chart \(L\) of
the second birth to identify \(\pi_0 F\) with the
twice-marked group of \(M_2\) relative to \(K,L\).
There is an old-side map \(E\), disjoint in support from
\(R\), such that \([E]_F=[P Q^{-1}]_F\). To arrange this,
start with E26's old-side representative of \(\kappa\).
The two classes agree after capping \(L\). Their difference
with both charts fixed is either the identity or the twist at
\(K\), by the two-ball and one-ball capping calculations.
Multiply the old representative by a collar realization of
that twist if needed. The correction is also disjoint from
\(R\), hence \(E R=R E\) as maps, and \(E\) is the
identity on \(N_1,N_2\).

The squares of \(P,Q\) already die in their original
once-punctured, two-nucleus supports away from \(L\).
The relative components in \(F\) therefore permit paths
\[
Q_t:Q\leadsto E^{-1}P,qquad
U_t:E^{-1}P E^{-1}\leadsto P
\]
within \(F\). The second identity follows from
\(p\kappa^{-1}=\kappa p\) in the twice-marked
components, with \(\kappa\) here represented by \(E\).
Now set
\[
\zeta(t)=Q_t^{-1}j.
\]
It is a path of parametrized embeddings from the old
\(P_B\) occurrence \(Q^{-1}j\) to the old \(P_C\)
occurrence \(P^{-1}j\). In the last equality use that
\(E\) fixes \(N_1\). Both endpoint embeddings are fixed
by postcomposition with \(R^{-1}\). The path is in the
complement of \(N_2\) because all \(Q_t\) are in \(F\).

For the left substitution use \(Q_t R Q_t\) followed by
\(U_t R P\). It runs from \(QRQ\) to \(PRP\), since
\[
(E^{-1}P)R(E^{-1}P)=E^{-1}P E^{-1}R P.
\]
Its inverse restriction to \(i\) is first \(\zeta\)
and then constant at \(P^{-1}j\). For the right substitution
use \(R Q_t R\), from \(RQR\) to
\(E^{-1}RPR\). Its inverse restriction to \(i\) is
\(R^{-1}\zeta\). The factors fixed near \(N_2\) are
essential to these inverse-restriction calculations.

Let \(Z=RPR\) and concatenate a path \(W_t\) in the following
order. Take the reverse \(P\)-braid from \(Z\) to
\(PRP\), reverse the left substitution to \(QRQ\),
take the \(Q\)-braid to \(RQR\), then use the right
substitution to \(E^{-1}Z\). Both braid pieces have the
constant inverse tracks just established. The path
\(G_t=Z W_t^{-1}\) runs from the identity to \(E\).
Writing \(*\) for first-left-then-right concatenation, its
restriction to \(i\) is, up to constant pieces and
reparametrization,
\[
\omega=Z\circ\bigl(\overline\zeta * (R^{-1}\circ\zeta)\bigr).
\]
The path is based at \(i\). In particular normalizing the
ambient calculation back to the identity tracks the inverse
images of the added plumbing through the braid substitution.
The motions of the capped chart balls in the two separate
connector proofs do not determine \(\zeta\).

## Connecting class and support quotients

Let \(G=\operatorname{Diff}^+(M_3\;\mathrm{rel}\;K)\).
Restriction to the collared \(i\), in the orbit of \(i\)
under the identity component of \(G\), has the
isotopy-extension lifting property. The connecting map sends
a loop to the fiber component of the endpoint of its lift
starting at identity. With this convention it reverses
first-left-then-right concatenation. Its fibers are the loop
classes modulo ambient trace loops, and its image in
\(\pi_0F\) is the kernel of forgetting the plumbing.
For the path above,
\[
\partial[\omega]=[E]_F=[P Q^{-1}]_F.
\]
The capping map \(c:\pi_0F\to \pi_0
\operatorname{Diff}^+(M_2\;\mathrm{rel}\;K)\) reinserts
the ball \(L\). It gives \(c\partial[\omega]=\kappa\).
The possible original outer \(K\)-twist is a nontrivial
two-marked ambiguity before capping, and lies in \(\ker c\).
The outer boundary of each connector is a distinct boundary
and was fixed throughout the capped calculation above.
[Palais, *Local Triviality of the Restriction Map for Embeddings*](https://www.e-periodica.ch/cntmng?pid=com-001%3A1960%3A34%3A%3A24) ·
[Giansiracusa, Proposition 3.7](https://arxiv.org/pdf/math/0510599#page=11)

Let \(\mathcal B\) be the subgroup of the once-marked
\(M_2\) group represented by maps supported in interior
coordinate balls. Let \(\mathcal B_F\) be the analogous
subgroup in the two-ball exterior. These are subgroups since
ball supports can be moved into one fixed small coordinate
ball by conjugation through the identity component. An
interior support ball in \(M_2\setminus K\) can be
relocated off \(L\) before lifting. Consequently
\[
c^{-1}(\mathcal B)=\mathcal B_F\langle\tau_K\rangle,
\]
where \(\tau_K\) is the possible two-marked twist. Vanishing
of the capped obstruction modulo ball support is therefore
equivalent to \(\partial[\omega]\) belonging to this
subgroup, precisely the E29 test for \(\delta=1\).
Vanishing of the full twice-marked obstruction requires its
actual fiber component to be the identity. For once-marked
descent the required test is vanishing after capping, which
allows the twist ambiguity.
[E26, the capping kernel and fixed charts](E26_LOCALIZATION_AND_SWAPS_20261202.md#the-standard-target-cap-and-the-two-old-markings) ·
[E29, the disk-support criterion](E29_LOCALIZED_MINIMUM_20261202.md#when-one-fiber-has-a-singleton)

Even when the individual braid restrictions are stationary,
\(Q_t^{-1}\) can carry the copy at \(N_1\) through the
support of \(R^{-1}\). Avoiding that support throughout
would make the two segments coincide and would kill this
loop. The available paths in \(F\) fix only \(N_2\) and
\(K\) with their collars. A comparison of the two
parametrized embedding paths modulo ambient traces, or modulo
the weaker ball-support quotient, remains the unproved step.
