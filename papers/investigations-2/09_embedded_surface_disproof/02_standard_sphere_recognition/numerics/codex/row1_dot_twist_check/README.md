# Independent SSR-E03cl replay of the fixed annulus

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on `31ec30b9b93e`. Bounded E replay requested as
gpt-6.2-sol/ultra. Exact serving telemetry is unavailable. The input is the
same oriented smooth regular three-sphere, carried disk and inherited printed
arrows of the signed #75 case. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_TWIST_20261130.md) · [Original trial](../row1_dot_curtain/)

**Every integral twist about the specified based annulus leaves a nontrivial
loop in the trefoil complement.** The original loop and the annulus core
have noncommuting matrix images. Each twisted loop has zero linking with
the trefoil and upper saddle.

## Annulus and common base

Write $q_{11}$ and $q_4$ for the lobe boundary points at the two trial
exits, with infinitesimally displaced collar joins. Let $\eta_{11}$ and
$\eta_4$ run on the spokes from these boundary points to punctures 2 and
3. Both spokes lie on the height-zero disk. Their projected open edges
miss all other punctures. The two vertical endpoint patches identify
$\eta_{11}\alpha\eta_4^{-1}$ with the exterior longitude from $q_{11}$
to $q_4$ in the complement of the trefoil and upper saddle, where $\alpha$
is the old dot segment. They have no other spectator projections up to
their cap boundary contact. The intervening return $R$ follows the
reverse of the printed cap interval $q_{11}\to q_4$. The thin collar
retracts to that interval in the complement of both spectators. [Curtain edges and oriented punctures](../row1_dot_curtain/receipt.json) · [Cap diagram](../row1_move4_face_replay/receipt.json)

Take an inner boundary parallel deeper in the disk than the narrow
collar used by $R$. Cut a thin indentation along the spoke from $q_4$
to puncture 3, past that puncture. This indentation can contain the
full rounded join and the spoke on the return. The inner parallel
then meets the other return spoke just once near $q_{11}$, leaving
puncture 2 in the enclosed region. Punctures 1, 4 and 7 lie off both
spokes and outside a sufficiently narrow outer collar. Reach each
by a separate slit in the remaining disk, rooted on the complement
of the chosen collar interval on $\partial D$ and avoiding the two
trefoil punctures. Such slits can be chosen successively by removing a
thin neighborhood of each boundary-to-interior arc. Each removal
leaves a connected disk. The proper arc running between the roots of
the two spokes in the outer collar cuts off only a thin collar sector,
so the slits can stay on its inner side and off the return. The
resulting smooth core bounds a subdisk containing 2, 5 and 6. A thin
annular neighborhood of the core meets the returning spoke once
transversely and is disjoint from all punctures and the rest of the
return. [Two-lobe disk and signed punctures](../row1_cap2_upper_disk/receipt.json)

Base the positively oriented core at its intersection $x$ with the
spoke. Restore the slit neighborhoods to retract the indented core
to the printed cap boundary in $D\setminus\{5,6\}$, using the short
spoke $q_{11}\to x$ to connect the base. More explicitly, the region
between $\partial D$ and the indented core is an annulus free of
5 and 6. Cutting this annulus along that short spoke gives a disk
whose boundary is the homotopy of the two based loops. Orienting the
core by its subdisk, its based word is the positive boundary word
$W$ at $q_{11}$. The core encloses $5^-$ and $6^+$ and leaves
$7^-$ outside. Its linking increment is zero with each spectator.
A Dehn twist supported in this thin annulus winds the one transverse
subarc and fixes its endpoints. It therefore gives another simple
return missing every other puncture. The old dot arc meets the disk
only at its endpoints, so closing by it again gives an embedded
circle after rounding.

With the original loop based at $q_{11}$, the loop word is
$L=\eta_{11}\alpha\eta_4^{-1}R$. Writing $\eta_{11}=s\,t$ with $s$
ending at $x$, the twist replaces the return's $s\,t$ by
$s\,W_x^k\,t$. Moving the loop's base from puncture 2 to $q_{11}$
then gives $L\,s\,W_x^k\,s^{-1}=L W^k$. Both based words thus use the
same access path to the point near 11.

## Signed word and matrix check

Use positive meridians based from above the diagram. At a positive
crossing, take the overstrand along $+y$ and the understrand along
$-x$. The underpass swept back to the common high level goes clockwise
in the $(x,z)$ plane, which is positive about the $+y$ axis. Reversing
either orientation changes the sign. An underpass of sign $\sigma$ thus
contributes the over meridian to exponent $\sigma$, and the
Wirtinger relation is
$m_{\rm after}=o^{-\sigma}m_{\rm before}o^\sigma$.
The three trefoil under entries `16.0`, `10.0` and `21.0` start
arcs $A,B,C$ in that order. For the three positive relations, the
over meridians are $B,C,A$ in the same order. [Crossings and arcs](receipt.json)

The dot longitude runs under $C$ negatively at 18 and under $B$
positively at 17. The positive boundary loop at 11 runs under $C$
negatively at 2 and under $A$ positively at 20. Both cap underpasses
lie on the printed interval $q_{11}\to q_4$. The reverse return has word
$A^{-1}C$. The cap passes at 44 and 43 have opposite signs and give the
zero linking of the initial circle with the upper saddle. The dot
longitude has no upper-saddle crossing. Both trefoil crossing sums
of the dot longitude and reverse collar vanish. [Ordered passages and signs](receipt.json)

In $\mathrm{SL}(2,\mathbb Z)$ the matrices

$$
 A=\begin{pmatrix}1&1\\0&1\end{pmatrix},\quad
 B=\begin{pmatrix}0&1\\-1&2\end{pmatrix},\quad
 C=\begin{pmatrix}1&0\\-1&1\end{pmatrix}
$$

satisfy all three relations. With $W=C^{-1}A$ and
$L=C^{-1}BA^{-1}C$ the products are

$$
 L=\begin{pmatrix}-1&1\\-5&4\end{pmatrix},\quad
 W=\begin{pmatrix}1&1\\1&2\end{pmatrix},\quad
 LW^{-1}=\begin{pmatrix}-3&2\\-14&9\end{pmatrix},\quad
 LW=\begin{pmatrix}0&1\\-1&3\end{pmatrix},\quad
 WL=\begin{pmatrix}-6&5\\-11&9\end{pmatrix}.
$$

If $LW^k=1$, the matrix $L$ is a power of $W$ and commutes with it,
contradicting the products above. A spanning disk clear of the
trefoil would null-homotope that loop in its complement. The same
obstruction holds for the carried loops at the common postband
placement, since their defining arc on the disk and the trefoil
are carried by the same ambient maps. The fixed-annulus family is
therefore excluded. A return with separate winding about the
punctures has a different based word and requires a new comparison.
[Ambient transport](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md)

Run `python3 -B replay.py | cmp - receipt.json` from this directory.
The replay shares the frozen disk and signed diagram. It recomputes
the cyclic intervals, over meridians, signed relations, linking sums
and matrices independently of the lead calculation.
