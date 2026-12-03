# SP4-M2C-E70 · Bounded search with unrestricted root changes

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet on checkout `67d962dafe80`, dispatched at `gpt-6.2-sol` with `ultra` reasoning effort. Independent serving telemetry is unavailable. The input is the one frozen smooth oriented outgoing knot with the two specified product fillings. The marked movie digest is `dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82`; the material chart digest begins `124f44695686`. All colors in this packet are in \(A_5\). [Frozen request](REQUEST_M2C_E70_UNRESTRICTED_ROOTS_20261203.md) · [Compiler and literal verifier](../../numerics/m2c_e70_compile.py) · [Bounded search](../../numerics/m2c_e70_search.cpp)

**Result.** The first seed \((h,x,y)=(\texttt{01342},\texttt{01234},\texttt{12340})\) reached the 5,000,000-transition limit. It reached 60,367 leaves, counting each complete root sequence together with its guessed conjugators, satisfying every donor transfer equation and the final root cap. At 216 leaves the first guessed conjugator agreed with its actual late value, and at 1,670 the second did. No leaf agreed with both. The first seed remains incomplete, so the condition for running the other two seeds was unmet.

## Transfer and exact late action

The station compiler uses five independent inputs \(h,p,q,x,y\). The initial page labels on \((L,R,A,B)\) are \((h^{-1},q,p,q^{-1})\), as dictated by the marked cup. At each station, every low track is a root, a rail or a hole. Thus a multiplication circuit in these five inputs computes the conjugators of the section tracks, as well as the root, rail and hole outputs. We checked equality of the compiled word expressions for all section tracks earlier than the target, and separately for all later tracks. The empty group at an end contributes the identity. With those uniform left multipliers denoted \(c_i^-,c_i^+\), put \(P_i=c_i^+P_{i-1}\) and \(M_i=c_i^-M_{i-1}\) with \(P_0=M_0=1\). The cap gives the unique required target entry color \(a_i\), and the retained rail gives \(b_i\). These were computed using the two physical cap choices of the frozen movie.

The initial color of section \(i\) is \(P_{i-1}^{-1}a_iP_{i-1}\). Its late entrance color is \((M_{29}M_i^{-1})b_i(M_{29}M_i^{-1})^{-1}\). With \(T_f\) the late conjugator for its family and \(D_f=T_fM_{29}\), equality across the page seam is therefore

\[
P_{i-1}^{-1}a_iP_{i-1}= (D_fM_i^{-1})b_i(D_fM_i^{-1})^{-1}.
\]

At station \(i\) the search tests this equation by guessing \(D_f\). The accumulated reverse-order product of the \(M_i^{-1}b_iM_i\) in each family, conjugated by \(M_{29}\), gives that family's late block color. The 34-event action acts on the two hole colors and these two products. The compiler checked its exact left conjugating **words**, including the two hole factors, against all 874 literal events, slot by slot, with independent free meridians. Every leaf tests both \(D_f=T_fM_{29}\), both hole seams, and both products of early and late inverse-longitude factors. [Original 34-event comparison](../../numerics/m2c_b44_intervals.py) · [Peripheral sign and filling check](RETURN_M2C_E64_PERIPHERAL_20261203.md#inner-slopes-and-actual-meridional-refilling)

## Counts and exact frontier

The search orders the 60 even permutations lexicographically by one-line notation. It enumerates \(D_1\) at the first station and enumerates \(D_2\) once per surviving prefix at the transition from station 3 to station 4. It tries the conjugates of \(h\) in the same order at each station, with the final station forced by the root cap to \(q=h\). Each attempted \(q\) increments the transition count even on a cache hit. It uses depth-first order and stops before trying a 5,000,001st transition. The 20 conjugates of the first seed's \(h\) constitute the unrestricted colors of every positive root arc. The search entered one \(D_1\) guess and 41 \(D_2\) guesses and used 40,651 distinct station evaluations.

| Test among the 60,367 leaves | Count |
| --- | ---: |
| Actual \(D_1\) agrees with the guess | 216 |
| Actual \(D_2\) agrees with the guess | 1,670 |
| Both guesses agree with the actual values | 0 |
| Both hole seams close, irrespective of the guesses | 5,531 |
| \(x\)-filling word vanishes, irrespective of the guesses | 932 |
| \(y\)-filling word vanishes, irrespective of the guesses | 2,112 |
| Both filling words vanish, irrespective of the guesses | 24 |

The next branch is at station 27 with \(D_1=\texttt{01234}\), \(D_2=\texttt{31240}\), and candidate \(q=\texttt{01342}\). In the zero-based lexicographic palette these are 0, 40 and 1. The prior \(D_2\) choices 0 through 39 were exhausted for the initial root prefix \(r_0=r_1=r_2=r_3=h\) with \(D_1=1\). The next branch has the following root prefix \(r_0\) through \(r_{26}\) and state. The two donor products are stored before the common conjugation by \(M_{29}\).

```text
root prefix                  1 1 1 1 28 19 22 7 9 29 9 7 9 22 24 49 29 24 6 28 6 28 28 24 24 24 24
M26 P26 x26 y26 slope_x26 slope_y26 product_1 product_2
                             26 57 0 38 42 44 2 30
```

The first leaf, first leaf matching \(D_1\), and first matching \(D_2\) were independently checked by evaluating the literal cap and crossing relators, the two hole seams and the two indexed longitude words, and computing both actual \(D_f\) from the literal crossing movie. All three controls agreed. The C++ search compiled with `-std=c++17 -O3 -Wall -Wextra -Werror`. Rebuilding the compiled input from the exporter and rerunning the search reproduced raw stdout SHA-256 `c10904d2e1ce4b676179f95bcbb899b3a537a1b5c2947c094054a2f27c4108df`. The unvisited branches of the first seed and the two later seeds remain unclassified.
