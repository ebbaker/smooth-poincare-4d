# M2C-E75 · Gauge transfer and the ordered page product

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `67d962dafe80` and the frozen B44 working inputs. The lead was configured as gpt-6.2-astra/ultra and the bounded reader as gpt-6.2-sol/ultra. Independent serving and realized-effort metadata are unavailable. The calculation concerns the smooth oriented outward minus \(n=2\) specimen and the single fixed \(A_5\) seed \((h,x,y)=(01342,01234,12340)\), with right-to-left composition and zero-based lexicographic palette indices. The marked, material and E70 pilot SHA-256 prefixes are `dddc5892c991`, `124f44695686` and `c10904d2e1ce`. [Frozen E75 request](REQUEST_M2C_E73_E75_JOINT_ENDPOINTS_20261203.md) · [Literal movie and cap orientations](RETURN_M2C_E63_RAIL_MOVIE_20261203.md) · [Marked page action and both slopes](RETURN_M2C_E64_PERIPHERAL_20261203.md)

The gauge substitution preserves the donor seam. Conservation of the ordered page product also fixes the gauge at the start of every station from its current root and hole color, the first root interval and the family guess. On the saved opening \(q_1=q_2=q_3=h\), the final root cap forces \(M_{29}=1\). The two full endpoint rows compatible with \((D_1,D_2)=(0,40)\) require \(M_{29}=37\) or \(39\) in the palette. Thus this opening and guess pair admits no continuation satisfying the full joint endpoint. The three-station forward and reverse comparisons agree. [Independent replay](../../numerics/m2c_e75_gauge.py)

## Station seam and family switch

Write \(\operatorname{Ad}_u(v)=uvu^{-1}\). In station \(i\), let \(a\) be the color required by its cap, pulled back to the foot's entering section. Let \(b\) be the retained rail color. Write \(c=c_i^-\) for the common left multiplier of earlier sections and \(d=c_i^+\) for the common left multiplier of later sections. The E70 convention sets the multiplier of an empty side to \(1\). The cumulative updates are \(M_i=cM_{i-1}\) and \(P_i=dP_{i-1}\). The original donor seam is

\[
 \operatorname{Ad}_{P_{i-1}^{-1}}(a)
 =\operatorname{Ad}_{D_fM_i^{-1}}(b).
\]

Take \(W=P_{i-1}D_fM_{i-1}^{-1}\) at station entry and \(W'=P_iD_fM_i^{-1}\) at exit, using the same family guess for both. Then

\[
 W'=dWc^{-1},\qquad
 a=\operatorname{Ad}_{Wc^{-1}}(b)
 \quad\Longleftrightarrow\quad
 \operatorname{Ad}_d(a)=\operatorname{Ad}_{W'}(b).
\]

At fixed local station inputs, the reverse step is \(W=d^{-1}W'c\). Across the family boundary one reuses \((P_3,M_3)\) to form \(W_3^{(2)}=P_3D_2M_3^{-1}\). In this replay \(P_3=M_3=1\), so the gauge changes from index 0 to 40. In general the local seam graph can represent \(W\) directly. With the fixed-seed identity for \(W\) below, the local edges need only the old and new root colors and the old nonidentity hole color. [E70 original transfer](RETURN_M2C_E70_UNRESTRICTED_ROOTS_20261203.md) · [E71 literal comparison](RETURN_M2C_E71_TRANSFER_CHECK_20261203.md#early-station-factors-and-the-seam)

## Product preservation fixes the cumulative multipliers

The increasing projected abscissa order between stations is the \(x\)-hole, \(L\), \(R\), the 29 donor sections in station order, and the \(y\)-hole. For each signed interchange of neighboring tracks, the given conjugation preserves the product in reverse abscissa order. Turns insert or remove adjacent inverse pairs. At a station whose incoming root is \(p\), whose new root is \(q\), and whose two hole colors change from \((x_i^-,y_i^-)=(x_-,y_-)\) to \((x_i^+,y_i^+)=(x_+,y_+)\), put \(S_-=p h^{-1}x_-\) and \(S_+=q h^{-1}x_+\). Let \(C,E\) denote the reverse-order products of the earlier and later donor labels at entry. Then the product identity at the two station cuts is

\[
 y_- E a C S_- = y_+ d E d^{-1} b c C c^{-1} S_+ .
\]

The crossings use no donor as a low track. Once the root and hole inputs are fixed, the station cap only prescribes the target label \(a\). One can thus vary \(C\) and \(E\) over the entire group independently when the corresponding sides are nonempty. Holding \(E=1\) and comparing arbitrary \(C\) with \(C=1\) shows \(c^{-1}S_+S_-^{-1}\) is central. Holding \(C=1\) and comparing arbitrary \(E\) with \(E=1\) shows \(y_-^{-1}y_+d\) is central. The center of \(A_5\) is trivial, also verified in the palette. This gives

\[
 c=S_+S_-^{-1}\quad(i\ge 2),\qquad
 d=y_+^{-1}y_-\quad(i\le 28).
\]

The \(x\)-hole starts at the identity and all its colors remain the identity under conjugation. Writing \(y_j\) for the second hole after station \(j\), the literal multipliers telescope to

\[
 M_j=q_jq_1^{-1}\quad(1\le j\le 29),\qquad
 P_j=y_j^{-1}y_0\quad(0\le j\le 28),\qquad P_{29}=P_{28} .
\]

Consequently at each family-two station start, with \(j=i-1\), the exact gauge is \(W_j=y_j^{-1}y_0D_2 q_1q_j^{-1}\). The root orbit has size 20 and the second hole orbit has size 12, yielding at most 240 local \((q_j,y_j)\) states at each layer for a fixed first root interval and family guess. The two hole conjugator products are still needed. In particular the identity color of the \(x\)-hole leaves its filling word as a separate group element.

At station 29 the actual \(P_{29}\) depends on \(y_{28}\). One may instead set a virtual multiplier \(\widehat d_{29}=y_{29}^{-1}y_{28}\) on the empty later side. The entering seam uses the same \(W_{28}\) under either convention, and the virtual output gauge is fixed by the full row through \(\widehat W_{29}=y_{29}^{-1}y_0D_2M_{29}^{-1}\). At every station of family two, with \(\widehat d_i=y_i^{-1}y_{i-1}\), the product identity at \(C=E=1\) also reads \(\widehat d_i a=bc\). The literal replay verified these local multiplier formulas and this last identity for all 120,240 station inputs in family two, comprising 4,800 per station from 4 through 28 and 240 at station 29 with \(q_{29}=h\). [Finite replay](../../numerics/m2c_e75_gauge.py)

## Exact endpoint rows and reverse test

To keep the endpoint data during gauge transfer, record the two actual hole left products \(\ell_x,\ell_y\) and the products \(K_1,K_2\) of the already processed sections in each family, in reverse order at the current cut. In family two their station updates are

\[
  K'_1=\operatorname{Ad}_c(K_1),\qquad K'_2=b\operatorname{Ad}_c(K_2),
  \qquad \ell'_j=g_j\ell_j,
\]

where \(g_j\) is the literal station hole increment. The normalized donor products are \(\operatorname{Ad}_{M_i^{-1}}(K_f)\). The generic reverse step enumerates the previous root and hole colors compatible with the local hole map and seam, multiplies the hole products by \(g_j^{-1}\) on the left and recovers \(K_1=\operatorname{Ad}_{c^{-1}}(K'_1)\), \(K_2=\operatorname{Ad}_{c^{-1}}(b^{-1}K'_2)\). One can carry \(M_i\) using \(c\) or compute it from the first root interval and current root. For this seed, a general terminal row with \(q_{29}=h\) forces \(q_1=M_{29}^{-1}h\), which must lie in the root conjugacy class and satisfy any prescribed prefix. The literal \(W_{29}\) depends on its predecessor's hole color, so the independent generic reverse replay enumerated 60 possible raw values. The virtual gauge above reduces this enumeration to the row's prescribed virtual value after enforcing its necessary \(M_{29}\). [Gauge replay and exact inversion](../../numerics/m2c_e75_gauge.py)

The 34 retained late events were read from the frozen 874-event action. Each control and surviving suffix was evaluated on every literal event with the full stationary section list, all 16,281 indexed movie relations and the two inverse-longitude words. The full late conjugator on each section agreed with its family's block multiplier. If \(T_1,T_2\) are the late block multipliers, each endpoint row sets \(M=T_1^{-1}D_1\) and checks \(D_2=T_2M\). Each hole's late multiplier prescribes its inverse for the early product \(\ell_j\). Here \(U=01423\), index 2, is the final first-family product when its three section seams close with \(D_1=0\). [Original frontier](RETURN_M2C_E70_UNRESTRICTED_ROOTS_20261203.md#counts-and-exact-frontier) · [Marked late block action](RETURN_M2C_E71_TRANSFER_CHECK_20261203.md#late-action-and-the-guessed-factors)

| Final \(V\) | Pre-braid \((x,y,K_1,K_2)\) | Required \((\ell_x,\ell_y)\) | \(M\) | Normalized products | Distinct reverse states at cuts 28, 27, 26 |
| ---: | --- | --- | ---: | --- | --- |
| 58 | \((0,58,5,42)\) | \((55,18)\) | 37 | \((2,48)\) | \((54,69,114)\) |
| 59 | \((0,18,51,8)\) | \((40,24)\) | 39 | \((2,12)\) | \((66,90,149)\) |

The saved cut has \(W_{26}=40\). The forward seam test leaves 4, 10 and 4 paths after stations 27, 28 and 29, respectively. Neither target row matches any of the four terminal paths, and neither generic reverse set reaches the full saved cut 26. Independently, all continuations of the same first three roots have \(M_{29}=q_{29}q_1^{-1}=1\), so both rows already fail before any suffix search. Among all 60 endpoint inversions, the single row with this forced \(M\) is \(V=18\), with implied \(D_2=20\), pre-braid tuple \((0,44,2,16)\), early hole products \((23,33)\), and normalized donor products \((2,16)\). That row is a necessary target for the same opening and \(D_1=0\). Its forward existence is outside the tested \(D_2=40\) packet.

## E70 controls and reproduction

| Saved control | Guesses satisfying all early donor seams | Actual late \((D_1,D_2)\) | Failed closure relations | Inverse-longitude values |
| --- | --- | --- | ---: | --- |
| First leaf | \((0,0)\) | \((5,29)\) | 30 | \((59,40)\) |
| First matching \(D_1\) | \((0,36)\) | \((0,53)\) | 27 | \((11,58)\) |
| First matching \(D_2\) | \((0,23)\) | \((50,23)\) | 4 | \((21,30)\) |

In every control the final \(x\)-hole color agrees and the final \(y\)-hole color differs from the respective initial label. In pilot output order the controls are first leaf, first matching \(D_2\), first matching \(D_1\). From the repository root, the replay uses the original E70 stdout as its only external argument. This command sequence regenerates that stdout from the frozen sources if needed.

```sh
replay_dir=$(mktemp -d)
clang++ -std=c++17 -O3 -Wall -Wextra -Werror papers/master-2/numerics/m2c_e70_search.cpp -o "$replay_dir/e70"
python3 -B papers/master-2/numerics/m2c_b44_exterior.py --export | python3 -B papers/master-2/numerics/m2c_e70_compile.py | "$replay_dir/e70" > "$replay_dir/e70.txt"
python3 -B papers/master-2/numerics/m2c_e75_gauge.py "$replay_dir/e70.txt"
```

The replay's stdout SHA-256 is `ad0bae44dede1f0d6c51cb743dd925815c9b918caf2c2be1e6d3a71145cbd46d`. Its negative result concerns the named opening and guessed pair of the first seed on the frozen material knot. Existence of a nontrivial meridian image for the rest of that seed and a geometric meridian disk remain unresolved.
