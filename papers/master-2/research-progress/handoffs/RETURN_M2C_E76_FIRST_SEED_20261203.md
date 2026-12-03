# SP4-M2C-E76 · Independent exhaustion of the first seed

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The freeze specifies `gpt-6.2-astra`/ultra lead and `gpt-6.2-sol`/ultra reader. Independent serving and realized-effort telemetry is unavailable. Checkout `67d962dafe80` with the B44 working sources. The input is the smooth oriented outgoing knot of the outward minus \(n=2\) specimen, with its two physical product fillings and the positive meridian \(g_{32}\). Its marked movie has canonical SHA-256 `dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82`. [E76 request](REQUEST_M2C_E76_FIRST_SEED_20261203.md) · [B44 construction and slope convention](../../notes/M2C_MARKED_OUTGOING_EXTERIOR_20261203.md) · [Literal input and controls](../../numerics/m2c_e76_literal_input.py) · [Direct recurrence](../../numerics/m2c_e76_forward.cpp)

There is no \(A_5\) solution for the single fixed seed \((h,x,y)=(\texttt{01342},\texttt{01234},\texttt{12340})\) with all positive root intervals allowed their full conjugacy class. Of 4,800 inverse-braid endpoint rows paired with first-family prefixes, 84 meet the necessary equation \(M_{29}=h q_1^{-1}\). Forward enumeration from them reaches 4,574 terminals passing the guessed donor seams and root cap. One terminal matches the prescribed late \(y\) color and both compensating early slope products. Its normalized second-family product differs from the required one, so the joint count is zero.

## Recovering the earlier factor from the original crossings

The even permutations are indexed lexicographically and composed from right to left. Index 0 is the identity. The two stationary hole colors satisfy \(x_i=1\) and \(y_i\) in the 12-element \(A_5\) conjugacy class of \(y\). The root colors lie in the 20-element class of \(h\), as they label positively oriented meridians of the same component. [E71 admissible root class and signed caps](RETURN_M2C_E71_TRANSFER_CHECK_20261203.md#early-station-factors-and-the-seam)

For every station I applied its signed crossings directly to the low-track colors \((h^{-1},q,p,q^{-1})\) on \((L,R,A,B)\) and \((1,s)\) on the holes. All numbered donors were tracked individually. Their starting labels can be arbitrary for this calculation because none occurs as a low track. Every one of the 139,200 station rows, with \(p,q\) independently in the root class and \(s\) in the hole class, gives left factor \(q p^{-1}\) on every donor earlier than the target when there is one. The earlier group at station 1 is empty and its contribution to \(M_1\) is the identity. Thus, for \(i\ge 2\),

\[
M_i=(q_iq_{i-1}^{-1})\cdots(q_2q_1^{-1})=q_iq_1^{-1}.
\]

The root cap sets \(q_{29}=h\). This establishes the endpoint restriction on the full stated seed domain. The check uses the literal signed maps, independently of the lead's station compiler and its join.

## Coverage and joint conditions

I kept \(P\) and the two early longitude products explicitly in the forward state. For each station the literal map supplies the cap-required label \(a_i\), continuing label \(b_i\), later-donor factor and two early hole increments. The cap-required cut label is \(P_{i-1}^{-1}a_iP_{i-1}\). The normalized continuing label is \(M_i^{-1}b_iM_i\). The forward recurrence retains a transition exactly when conjugation of the normalized continuing label by the family guess equals the cut label. At the start of family two the first-family cut product \(U\) is fixed as the reverse-abscissa product of its three cut labels.

| First-family station | Root choices tested over surviving guessed prefixes | Pass |
| ---: | ---: | ---: |
| 1 | 1,200 | 60 |
| 2 | 1,200 | 80 |
| 3 | 1,600 | 80 |

For each of the 80 guessed prefixes I inverted the 34-event block braid on every cut \((x,y,U,V)\) with \(V\in A_5\). Write \(T_1,T_2\) for its forward family conjugators. The fixed first guess gives \(M_*=T_1^{-1}D_1\) and determines \(D_2=T_2M_*\). The first normalized product equals \(D_1^{-1}UD_1\) by the three transfer equations, so it agrees automatically with the required first pre-late color when conjugated by \(M_*\). The verified four-block compression compares the actual left words on all 31 strands in the 874-event tape. [E73 literal braid comparison](RETURN_M2C_E73_JOINT_FRONTIER_20261203.md#exact-opening-table)

I retained each endpoint row with \(M_*=h q_1^{-1}\) and traversed all continuations directly forward under its \(D_2\). The recurrence tries 20 choices at each remaining station and forces \(q_{29}=h\). It uses no midpoint join. The following counts are pairs of a root path and a prescribed endpoint row. At each stage the earlier tests apply.

| Constraint | Count |
| --- | ---: |
| Prescribed cut rows over the 80 prefixes | 4,800 |
| Required \(M_{29}\) | 84 |
| All guessed family-two transfers and root cap | 4,574 |
| Pre-late \(y\) color | 1,464 |
| Required early \(x\) inverse-longitude product | 27 |
| Required early \(y\) inverse-longitude product | 1 |
| Required second-family normalized product | 0 |

Among the 4,574 terminals, 80 match the required early \(x\) factor individually, 241 match the required early \(y\) factor individually and 244 match the required second normalized product individually. A true solution selects its actual \(D_1\), its actual cut \(V\) and its root path. That entry must therefore pass every constraint in the table. The two original slopes require the two early factors to equal the factors recovered by the inverse braid on the same row. This proves exhaustion of the fixed seed.

## Controls at both slope comparisons

The frozen E70 pilot's first leaf with both literal slope values zero supplies a positive control for their nonabelian accumulation. It passes the early transfer equations under the pilot guesses \((0,23)\) and closes both hole seams. Its actual guesses \((49,14)\) differ and 26 donor seam relators fail. Evaluating the original indexed 16,281 movie relators and slope words gives exactly those counts. The stored assignment was obtained by adding a temporary output statement to the original bounded E70 run. [E70 pilot and raw slope counts](RETURN_M2C_E70_UNRESTRICTED_ROOTS_20261203.md#counts-and-exact-frontier)

The unique E76 terminal matching the two required early slope factors \((19,12)\) has first root prefix \((1,7,9,24)\), guessed pair \((10,34)\) and target cut \((0,16,25,38)\). Its actual normalized second product is 58 and the row requires 16. Direct literal replay gives pre-late colors \((0,26,36,48)\), actual cut \((0,23,36,35)\), actual factors \((D_1,D_2)=(31,1)\), 30 failed seam relators and literal slope values \((21,30)\). This control checks why matching the compensating early longitude factors before matching the family product does not imply zero literal slopes.

## Reproduce the calculation

From `papers/master-2/numerics`, regenerate the marked input and run the independent recurrence. The Python input program replays both controls against the original indexed relators. C++ stdout includes the entire root path of the conjugator-matching terminal.

```sh
work=$(mktemp -d)
python3 -B m2c_b44_exterior.py --export > "$work/marked.json"
python3 -B m2c_e76_literal_input.py < "$work/marked.json" > "$work/e76.in"
c++ -std=c++17 -O3 -Wall -Wextra -Werror m2c_e76_forward.cpp -o "$work/e76"
"$work/e76" < "$work/e76.in"
```

The generated input has SHA-256 `ef2e31989363617b9cd55ab767c8407abfb2275e664a3336f1c967dbb6eca5f5`. The C++ stdout has SHA-256 `3aab9f6d3527231230dd09129e600b73f3625af9fb27bd67ac43b8a92fdb61c3`. The check covers this one seed. The other seeds and the physical meridian question remain open.
