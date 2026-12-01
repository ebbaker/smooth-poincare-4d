# E123 · Both dots obstruct a single upper hit

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline 726be8d. Actual serving model and effort were unavailable.
Use the oriented smooth regular three-sphere of signed #75 at the
128-crossing row-1 nested corner-13 B endpoint, with the raw printed
component arrows and the inherited ordinary-precision qualification
on the signed exterior identification. Keep the actual quartet
$U_0,U_1,R=U_2,\gamma_u$ and delete $m,\gamma_\ell$.
[Raw chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

Every smooth transverse spanning disk for $R$ clearing both $U_0$
and $U_1$ meets $\gamma_u$ at least three times. On the original six-component
chart a disk with one upper hit and both dots clear would restrict to one
on this deletion. The obstruction allows an arbitrary spanning disk and
arbitrary upper hit position.

## Relative meridian control

Suppose a spanning disk $D$ clears the dots and meets $\gamma_u$ at just one
point. Its orientation is the boundary orientation prescribed by $R$.
The signed linking $\operatorname{lk}(R,\gamma_u)=-1$ forces that hit negative.
Shrink $R$ through concentric circles on $D$ about the hit. The moving circles
avoid $U_0,U_1,\gamma_u$ and end at a small transverse circle about $\gamma_u$.
Straightening in a ball about the hit and applying ambient isotopy extension
identifies the actual marked quartet with a negative meridian extension of its
actual three-component deletion.

For the extension, take a ball meeting $\gamma_u$ in one straight
arc and missing the dots. In the base exterior the ball's complement
of that arc has group $\mathbb Z$, and its interface annulus induces
an isomorphism on $\pi_1$. After adding the meridian the local piece
has group $\mathbb Z^2$. Indeed capping by a second ball with an unknotted
return arc yields the Hopf link exterior $T^2\times I$, and the
second ball's drilled arc group is again identified with the interface
group. Van Kampen therefore presents the meridian extension by adjoining
a generator $e_R$ to the base group and imposing
$[e_R,\mu_{\gamma_u}]=1$. A positive meridian of the new oriented
component represents $e_R$ in a compatible local basing. The base
meridian may be chosen on any arc of $\gamma_u$, since changing its
basing conjugates it and gives an isomorphic marked extension after
conjugating the new generator.

## Exact comparison

Evaluate the cellular boundary maps at the sign character over
$\mathbb F_3$ that assigns
\[
 (\rho(\mu_{U_0}),\rho(\mu_{U_1}),\rho(\mu_R),\rho(\mu_{\gamma_u}))
 =(-1,+1,-1,+1).
\]
It is defined by the named positive meridians via abelianization.
An ambient identification of the components preserves this character.
The minus direction of the added meridian along the upper link does
not change the value assigned to the new component's own meridian.

The reader checks the raw PD adjacencies, deletes both visits of every
crossing that loses a branch, and assigns generators to arcs just after
each undercrossing. With crossing sign $s$, over arc $o$, incoming arc
$a$ and outgoing arc $b$, the read relator is $o^{-s}a o^s b^{-1}$.
For the extension use the 23-relator deletion presentation, with upper
meridian its outgoing arc 39, and add $e_R$ and the commutator above.
These presentations compute first homology with the stated local
coefficients. For a positive letter in an attaching word the $\partial_2$
coefficient is the character of the prefix before that letter. For a
negative letter it is minus the character of the prefix including the
letter. This is obtained by lifting the attaching walk and summing its
traversed oriented edges. The $\partial_1$ entry of a generator $g$ is
$\rho(g)-1$. The reader checks $\partial_1\partial_2=0$ for every
column and reduces the resulting matrix over $\mathbb F_3$.

| Marked exterior | Generators | Rank of $\partial_1$ | Rank of $\partial_2$ | $\dim H_1$ |
| --- | ---: | ---: | ---: | ---: |
| Actual quartet | 37 | 1 | 33 | 3 |
| Meridian extension of the actual deletion | 24 | 1 | 21 | 2 |

Equivalently, these two marked exteriors have respective $\mathbb F_3$
first Betti numbers 7 and 6 in the twofold cover obtained by reducing the
sum of the $U_0$ and $R$ meridional degrees modulo two. Ordinary first
homology has dimension four and the two eigenspaces split in
characteristic three. The unequal twisted dimensions contradict the
relative meridian extension. The signed linking forces an odd upper
count, so the next possible count is three.

The [reader](../numerics/e123_both_dots.py) uses the pinned raw PD with
SHA-256 ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd.
The [exact receipt](../numerics/e123_both_dots.json) contains the literal
relators, the matrices and pivot arc lists. Its SHA-256 is
13c6946e4aad0ce827f54803e35d099f8d5683880d583f798bffd65da9b2b043.
This test decides the one-hit condition with both dots clear. A disk
hitting $U_0$ twice, as in the separate marked target, has different
requirements.
