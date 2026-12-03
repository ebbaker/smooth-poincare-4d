# SP4-M2C-E73 · Joint endpoint table and the saved E70 frontier

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E73 uses checkout `67d962dafe80` with the B44 working sources. The freeze specifies `gpt-6.2-astra`/ultra lead and `gpt-6.2-sol`/ultra reader. Independent serving and realized-effort telemetry is unavailable. The input is the smooth oriented outgoing knot of the outward minus \(n=2\) specimen, with its two physical product fillings and the positive meridian \(g_{32}\). Its marked movie has canonical SHA-256 `dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82`. [Frozen request](REQUEST_M2C_E73_E75_JOINT_ENDPOINTS_20261203.md) · [B44 geometry and orientation](../../notes/M2C_MARKED_OUTGOING_EXTERIOR_20261203.md) · [Exact replay](../../numerics/m2c_e73_joint_frontier.py) · [Complete table and readbacks](../../numerics/m2c_e73_joint_frontier.json)

All 400 continuations of the saved prefix have \(M_{29}=1\). For the saved guesses \((D_1,D_2)=(0,40)\) in the E70 palette, the two compatible inverse-braid rows require \(M_{29}\) to have index 37 or 39. Four continuations pass all donor transfer equations with the saved guesses. Each fails the joint endpoint, the \(y\) seam and the \(y\) filling. Direct evaluation of the original relations over all 400 root triples gives zero assignments closing all 31 seams and zero assignments killing both slopes, even without using the guessed factors. [Recorded E70 frontier](RETURN_M2C_E70_UNRESTRICTED_ROOTS_20261203.md#counts-and-exact-frontier)

## Exact opening table

Permutations are composed from right to left and indexed lexicographically in \(A_5\). Index 0 is the identity. The seed \((h,x,y)=(\texttt{01342},\texttt{01234},\texttt{12340})\) has indices \((1,0,16)\). At the opening, the three family-one cut sections have indices \((24,15,2)\) in increasing physical abscissa. Their reverse ordered product has index 2, namely \(U=\texttt{01423}\).

For each of the 60 values of \(V\), reverse the marked braid on \((x,y,U,V)\) by reversing the event list and changing every crossing sign. The inverse-braid output gives the four pre-late colors and the inverses of the forward left factors \((T_x,T_y,T_1,T_2)\). The required early inverse-longitude products are \((T_x^{-1},T_y^{-1})\), since the late factors multiply the early products on the left. Fixing \(D_1\) determines \(M_*=T_1^{-1}D_1\) and \(D_2=T_2M_*\). The two normalized products are the pre-late family colors conjugated by \(M_*^{-1}\). The cut colors and all these equalities belong to the same row. The per-crossing sign, product slopes and seam basings are those of the original peripheral proof. [E64 filling convention](RETURN_M2C_E64_PERIPHERAL_20261203.md#inner-slopes-and-actual-meridional-refilling) · [E71 transfer identities](RETURN_M2C_E71_TRANSFER_CHECK_20261203.md#late-action-and-the-guessed-factors)

The 60 rows yield 36 distinct \(D_2\) values for \(D_1=0\). Exactly two give the frozen \(D_2=40\).

| \(V\) at the cut | Forward left factors \((T_x,T_y,T_1,T_2)\) | Required \(M_{29}\) | Early inverse-longitude products | Pre-late colors \((x',y',U',V')\) | Normalized family products |
| ---: | --- | ---: | --- | --- | --- |
| 58 | \((55,26,19,22)\) | 37 | \((55,18)\) | \((0,58,5,42)\) | \((2,48)\) |
| 59 | \((52,15,28,29)\) | 39 | \((40,24)\) | \((0,18,51,8)\) | \((2,12)\) |

Of all 60 rows, only the row \(V=18\) asks for \(M_{29}=0\) in the palette. It would require \(D_2=20\), early inverse-longitude products \((23,33)\) and normalized family products \((2,16)\).

For each of the seven slots, I compared the freely reduced left conjugator of each of the 31 strands against its four-track block factor, using independent free meridians. The resulting representative braid has 34 events. For each inverse row I then lifted the cut products to individual section labels, retaining the actual first three section colors, and reversed all 874 literal events on the 31 labels. The 31 individual late factors, all four pre-late block colors and forward recovery of the 31 cut labels agreed in all 60 cases. The lifted family-two labels are a test of the action. The actual section assignments come from the early stations.

## Exhaustion of the saved suffix

The replay took each early station directly from the frozen signed crossings, retaining its factors on all strands and reconstructing the cap-required label and the continuing rail. Through station 26 all 26 guessed donor seams pass and the recovered state in E70 order is

\[
(M_{26},P_{26},x_{26},y_{26},\ell_{x,26},\ell_{y,26},U_{26},V_{26})
    =(26,57,0,38,42,44,2,30).
\]

The root cap fixes \(q_{29}=h\). Each of \(q_{27},q_{28}\) ranges over the 20 conjugates of \(h\) in \(A_5\). All 400 triples were replayed to the end. Filtering the guessed transfer equations in order gives the following counts.

| Constraint | Candidates with the earlier constraints applied | Surviving |
| --- | ---: | ---: |
| Station 27 donor seam | 20 | 4 |
| Station 28 donor seam | 80 | 10 |
| Station 29 donor seam and root cap | 10 | 4 |
| One inverse-braid row with the saved \(D_2\) | 60 rows | 2 rows |
| Join either row to a surviving suffix at \(M_{29}\) | 8 pairs | 0 |
| Full endpoint, donor and hole seams, both fillings | 0 pairs | 0 |

The original indexed relation evaluations give the following readbacks on the four donor-transfer leaves. Every early cap and every crossing relator vanishes in each case. The hole seam for \(x\) closes in all four. Both slopes are the literal inverse-longitude words of lengths 1,494 and 193. The JSON retains the complete 31 seam-relator values for each listed assignment.

| Root suffix \((q_{27},q_{28},q_{29})\) | Actual \((D_1,D_2)\) | Failed seams | Inverse longitudes \((x,y)\) |
| --- | --- | ---: | --- |
| \((9,1,1)\) | \((18,40)\) | 4 | \((40,8)\) |
| \((9,6,1)\) | \((30,55)\) | 30 | \((49,31)\) |
| \((9,9,1)\) | \((18,40)\) | 4 | \((0,8)\) |
| \((24,9,1)\) | \((18,40)\) | 4 | \((9,8)\) |

## Three prior leaf controls

I recomputed the three saved E70 controls from their 30 root and 31 initial page colors. The compact action, individual 874-event action, 16,281 indexed movie relators and two slope words agree. Inverting from each control's own actual cut recovers its actual pre-late colors, all four late factors, \(M_{29}\) and its normalized products. Comparing each actual cut and early state to the prescribed cut at the same value of \(V\) rejects each control. All three fail the \(y\) seam while the \(x\) seam closes.

| Saved leaf in receipt order | Actual \((D_1,D_2)\) | Failed seams | Inverse longitudes \((x,y)\) |
| --- | --- | ---: | --- |
| First leaf | \((5,29)\) | 30 | \((59,40)\) |
| First leaf matching its guessed \(D_2\) | \((50,23)\) | 4 | \((21,30)\) |
| First leaf matching its guessed \(D_1\) | \((0,53)\) | 27 | \((11,58)\) |

## Replay and scope

The replay uses the original E70 stdout as its control input, with SHA-256 `c10904d2e1ce4b676179f95bcbb899b3a537a1b5c2947c094054a2f27c4108df`. The E73 JSON has SHA-256 `10de9e823c94e89839b7d33a679ab62921984d568c5c90b1817b1dd1221f2732` and was produced with Python 3.10.0. From `papers/master-2/numerics`, the following regenerates the control receipt and E73 output.

```sh
work=$(mktemp -d)
python3 -B m2c_b44_exterior.py --export > "$work/marked.json"
python3 -B m2c_e70_compile.py < "$work/marked.json" > "$work/e70.in"
c++ -std=c++17 -O3 -Wall -Wextra -Werror m2c_e70_search.cpp -o "$work/e70"
"$work/e70" < "$work/e70.in" > "$work/e70.txt"
python3 -B m2c_e73_joint_frontier.py "$work/e70.txt"
```

The exhaustion is for the fixed seed and the saved root prefix through station 26. Other prefixes of that seed and the other seeds remain open. The finite comparison leaves the physical meridian question open.
