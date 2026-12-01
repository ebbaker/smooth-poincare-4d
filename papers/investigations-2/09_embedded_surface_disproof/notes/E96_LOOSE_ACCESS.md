# E96a · A changed return matching the meridian in the filled \(S_4\) image

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on base `7c644bae2097`. The bounded dispatch request was
`gpt-6.2-sol`/ultra. Actual serving model and effort are unavailable.
Work on the oriented regular three-sphere of signed positive #75,
row 1, nested corner-13 B, with the original carried disk and the
printed arrows. The signed exterior identification retains its
ordinary-precision qualification. [Frozen request](../research-progress/handoffs/REQUEST_E96_LOOSE_ACCESS_20261201.md)

The track \(Y[Y,X]\), using only the original trefoil stems at
punctures 5 and 6, gives a simple negative-face return with the old
trefoil and upper exponent sums. Its complete rounded component maps
to \((3\,4)\) in the filled \(S_4\) representation of E87b. The
actual positive meridian at 17 maps to \((1\,4)\). Thus this
representation by itself allows free conjugacy for this connector.
The trefoil-only trace and the existing rim-retaining \(S_5\)
representation both exclude the same connector independently.

## The two actual stems with the capped dot retained

Base the face loops at 2 with products in travel order. The old arc
is \(\alpha=2^-\to3^+\), its reverse-rim return is \(b\), and the
old single-turn circle is \(K=\alpha bY\). Keep \(C\), the closure
of \(4^+\to1^-\) using its positive-face cap, and
\(R=U_2,m,G=\gamma_u\). Fill the trial tube. Write \(g_j\) for the
positive meridian following the underpass \(j\) in the four-spectator
signed chart. A round-off of the little corner near 2 identifies the
face basepoint with the base before crossing 11 in E87b, without a
spectator underpass. [E87b basing and full assignment](E87_FILLED_CONTROL.md)

The stem of \(X\) follows the 11 spoke and the short **reverse**
rim interval to 46, then the half-spoke back toward \(5^-\) along
`9.2→46.0` in the move-4 chart. The interval from `46.1` to
`11.1` is a single forward rim edge with no intervening crossing
in the full joint cycles. The capped return turns inward at 33,
away from that interval. At its rim end the \(m\) branch is below
the disk. The half-spoke can be run above it up to the meridian
circle. In the filled cycles \(m\) passes under the **old arc of
\(C\)** at 9, and then reaches 46 with no intervening crossing.
The local positive trefoil meridian is therefore \(g_9\). The
negative puncture sign at 5 means this positive meridian is a
negative turn in the oriented disk. The stem contributes no
conjugating letter. [Original stem and puncture sign](../02_standard_sphere_recognition/numerics/codex/row1_dot_push_check/receipt.json) ·
[Capped-dot placement and crossing at 9](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_dot/README.md) ·
[Full joint signed cycles](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_joint_dot/receipt.json)

For \(Y\), write \(b=b_1b_2\) with \(b_1\) ending at the crossing-3
anchor. The fixed stem from 2 follows the reverse of \(b_2\) and
then the spoke from 3 to \(6^+\). In the established narrow
tongue for \(bY\), the backtrack cancels in the face strip and
the tip reads the positive meridian \(g_{12}\) at 203. The
outgoing flank has no other underpass until it rejoins \(b_2\).
The successive under-visits **after** the tip are 161, 162, 202
and 201, and the E87b filled cycle reads their product as
\[
 t=g_{20}g_{60}g_{22}g_{26}^{-1}=g_{20}g_9 .
\]
Here 161 is the rim contact at the half-twist, 162 is the cap
contact at the strip, 202 is the trefoil copy at 2, and 201 is
the copied contact with the old arc at 1. The two \(C\)
underpasses thus enter the stem rather than being discarded.
The push from \(b_2\) to the corresponding forward stem is
through the narrow tail rectangle, disjoint from the punctures
and from \(C\) on the positive face. This gives \(Y=t^{-1}g_{12}t\)
with the same base as \(X\). No upper stem or change of cap is
needed. [Signed tongue and opposite-face strips](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_dot/README.md) ·
[Filled underword](E87_FILLED_CONTROL.md)

The commutator convention is \([u,v]=uvu^{-1}v^{-1}\). Choose a
smooth point push of endpoint 2 along \(Y[Y,X]\) on the fixed
punctured \(D\), supported away from the other punctures and the
rim. Its endpoint square appends the track to \(b\); the pushed
arc is embedded and can be made to retain the two old endpoint
germs. Rounding it with \(\alpha\) in a thin negative collar
gives the trial circle \(K'=\alpha bY[Y,X]\) as a based class.
The signed linking increments of \([Y,X]\) vanish on every
spectator. The inherited transport of the old material and \(D\)
carries this construction to the 128-crossing level. The
negative-face path is disjoint from the positive cap, and the
physical lower strip attaches away from \(D\) and \(\alpha\).
[Point push on the actual disk](../02_standard_sphere_recognition/numerics/codex/row1_dot_push_check/README.md) ·
[Physical marking and support](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md)

## Complete words in the three tested representations

In the E87b assignment, direct right-to-left permutation
composition gives
\[
 \rho(t)=(2\,4),\quad \rho(X)=(1\,2),\quad
 \rho(Y)=(1\,3),\quad \rho([Y,X])=(1\,3\,2).
\]
The old complete circle maps to \((1\,2\,4\,3)\). Multiplying
by \(\rho([Y,X])\) gives \((3\,4)\), conjugate to \((1\,4)\)
by \((1\,3)\). The two based images remain distinct under
the original access. The check uses the E87b permutations
verified on all 37 relations. [Verifier](../numerics/codex/e87_filled_control.py)

After forgetting \(C,R,G\) the same stems give the E85 trefoil
matrices
\[
 X=\begin{pmatrix}2&1\\-1&0\end{pmatrix},\qquad
 Y=\begin{pmatrix}1&0\\-1&1\end{pmatrix},\qquad
 W=[\alpha b]=\begin{pmatrix}4&1\\-5&-1\end{pmatrix}.
\]
Then \(WY[Y,X]=\left(\begin{smallmatrix}2&-1\\-3&2\end{smallmatrix}\right)\)
has trace four, whereas every conjugate of the actual trefoil
meridian has trace two. In the existing E85 rim-and-trefoil
\(S_5\) assignment, use the stored \(W,X,Y\) with
\(X=g_{22}\) in that projection. The complete changed word is
`34215` in one-line notation and the based meridian is
`45132`. Their cycle types are \((4,1)\) and \((3,2)\).
These are tests on the same prescribed endpoint track.
[Trefoil and rim input words](E85_TREFOIL_STEMS.md) ·
[Rim assignment and evaluator](../numerics/codex/e85_trefoil_stems.py)

The example limits the reach of the filled \(S_4\) image for
arbitrary access. The two other quotients rule out a clean
once-pierced disk for this connector. The fixed-access
obstruction and the search over other face tracks retain
their separate scopes.
