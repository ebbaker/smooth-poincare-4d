# fasts — Rasmussen s-invariant over F_p by scanning the filtered Bar-Natan complex

Task SP4-ESD-CL-E01.  `fasts` computes Rasmussen's s-invariant of a knot over F_p (p = 2 or an odd
prime) from a PD code, using Bar-Natan's scanning algorithm applied directly to the *filtered*
(deformed) complex, with homological truncation as in Schuetz, "A fast algorithm for calculating
s-invariants" (2021).

## Files

| file | purpose |
|---|---|
| `fasts.cpp` | the whole program (C++17, no dependencies) |
| `fasts` | compiled binary: `g++ -O3 -march=native -std=c++17 -o fasts fasts.cpp` |
| `fasts.py` | Python wrapper: `s_fast(pd, p, timeout=None)`; also `python fasts.py pd.json p` |
| `order_search.py` | stand-alone crossing-order search (experiment; `fasts --order FILE` accepts its output) |
| `tests/gen_oracle.py` | builds the validation set and computes oracle values with khoca (`/home/claude/work/lib/kh.py`) |
| `tests/oracle.json` | the 1168 validation diagrams (PD codes) with oracle s over F_2, F_3, F_5 |
| `tests/run_validation.py` | runs `fasts` on every oracle record and compares |
| `tests/oracle.log` | progress log of the oracle run (1168 records, 1618 s) |
| `tests/validation_final.log` | per-comparison validation log of the delivered binary (with `--check`) |
| `tests/validation_dev_build{1,2,3}.log` | summaries of the validation runs of the development builds |
| `bench/` | benchmark inputs (`pd_L4_<index>.json`, `pd_L5_<index>.json`), outputs (`*.out`), per-stage logs (`*.err`), `queue.log`, the queue scripts, `make_table.py` / `finalize_readme.py` (build the table below) |

## Usage

```
fasts <pd.json> <p> [options]
  pd.json        JSON list of crossings [a,b,c,d] (SnapPy/spherogram `Link.PD_code()` convention, one component)
  p              2 or an odd prime (< 2^31)
  -v/--verbose   per-stage statistics on stderr
  --check        verify d^2 = 0 and the filtration degree of every matrix entry after every step (slow)
  --stats        per-stage distribution of generators by degree and of terms by filtration jump
  --tries T, --seed S   crossing-order search (default seed 12345; deterministic)
  --order FILE   use the crossing order in FILE (whitespace separated crossing indices)
  --max-mem MB   abort cleanly when RSS exceeds MB (default 3000)
  --time-limit S abort cleanly after S seconds
  --no-trunc, --no-reduce, --no-slack, --fifo, --no-la   switch off individual optimisations / the LA cross-check
```
Output (stdout): `s_F<p> = <value>` and a line `time <sec>s crossings .. girth .. peak_gens ..
peak_terms .. final_dims a,b,c E_inf_q x,y la_check ok|skipped`.  If a resource limit is hit the
program prints `INCOMPLETE ...` (exit code 3) with the crossing at which it stopped; internal
errors print `ERROR ...` (exit code 1).  Labels may be 0- or 1-based (the minimum is subtracted).

Python: `from fasts import s_fast; s_fast(pd, 2)`; `s_fast(pd, 3, timeout=600, return_info=True)`.

## Mathematics as implemented

### Frobenius algebra and surface evaluation (re-derived)

A = F[X]/(X^2 - X), eps(1) = 0, eps(X) = 1, Delta(1) = 1(x)X + X(x)1 - 1(x)1, Delta(X) = X(x)X,
deg 1 = +1, deg X = -1.  Checks: (eps(x)id)Delta = id; the Gram matrix of eps(ab) in the basis
(1, X) is [[0,1],[1,1]], whose inverse [[-1,1],[1,0]] gives the copairing
1(x)X + X(x)1 - 1(x)1 = Delta(1) (this is the neck-cutting relation).

Idempotents e0 = X, e1 = 1 - X: e0 e1 = 0, eps(e0) = 1, eps(e1) = -1, Delta(e0) = e0(x)e0,
Delta(e1) = Delta(1) - Delta(X) = -(1-X)(x)(1-X) = -e1(x)e1, handle element
H = m(Delta(1)) = 2X - 1 = e0 - e1.  A connected surface of genus g with d dots and b boundary
circles (all read as outgoing) is Delta^{(b)}(X^d H^g (e0 + e1)):
* d >= 1: X e1 = 0, so the value is Delta^{(b)}(e0) = X^{(x)b} (every circle dotted, coefficient 1);
* d = 0: H^g(e0+e1) = e0 + (-1)^g e1 and b-1 comultiplications give
  **X^{(x)b} + (-1)^{g+b-1} (1-X)^{(x)b}**; expanding, the coefficient of "dots exactly on the
  subset S of circles" is [S = all] + (-1)^{g+b-1+|S|};
* b = 0: eps(e0) = 1 if d >= 1, and eps(e0) + (-1)^g eps(e1) = 1 - (-1)^g if d = 0.

These agree with the formulas in the task statement (no sign slip found).  Sanity checks: disc
(b=1,g=0,d=0) = 1; tube (b=2,g=0) = 1(x)X + X(x)1 - 1(x)1 = Delta(1); sphere 0, dotted sphere 1,
torus 2.  In the program closed components never occur: every disc carries an arc of the source or
target object, so every component of a glued surface has b >= 1.  Over F_2 all signs vanish.
A boundary circle of a morphism that is a closed loop of the *source* object, decorated a, acts as
the functional eps(a .) (bending convention; e.g. the identity cylinder is Delta(1) read as
x -> sum eps(a_i x) b_i = x).

### Category and morphisms

Objects of a partial tangle: perfect matchings of the currently open edge-ends (no closed loops),
with a q-shift and a homological degree.  A morphism M{s} -> M'{s'} is an F-combination of dotted
minimal cobordisms: one disc per cycle of the graph M u M', each with 0 or 1 dot; a term is stored
as a bitmask of dotted cycles (bit = smallest end of the cycle) plus a coefficient.  Its filtration
degree is  #cycles(M u M') - N/2 - 2 #dots + s' - s  (N = number of open ends); every stored term is
required to have even degree >= 0 (checked with `--check`).

*Vertical composition* (used in Gaussian elimination): the discs of f: A -> B and g: B -> C are glued
along the arcs of B; components by union-find; chi = #discs - #B-arcs; boundary circles = cycles of
A u C; g = (2 - b - chi)/2; then the evaluation above.  The topology is computed once per pair of
matchings and reused for all entries with those matchings.

*Horizontal gluing* (adding a crossing): the old dotted cobordism A -> B and the crossing part
(identity strips of the smoothing, or the saddle disc) are glued along the vertical segments at the
shared edge-ends: chi = #discs - #glued segments; boundary circles = cycles of the new source and
target matchings plus the closed loops created in source and target; then the same evaluation.

### Delooping

A closed loop is removed by circle = empty{+1} (+) empty{-1}, with inclusions cup (element 1) and
dotted cup (element X) and projections p_1 = (dotted cap) - (cap) = eps(X.) - eps(.),
p_2 = cap = eps(.).  On A: p_1(1) = 1, p_1(X) = 0, p_2(1) = 0, p_2(X) = 1, so p o i = id, and
i o p = cup.(dotted cap) - cup.cap + (dotted cup).cap = Delta(1) = identity cylinder (neck cutting).
All four maps are filtered of degree >= 0 (p_1 has a degree-2 term).  Consequently, in the dot
basis: a target loop decorated 1 goes to the copy {+1}, decorated X to the copy {-1}; a source loop
decorated 1 is hit only from the copy {-1} (eps(1.1) = 0, eps(1.X) = 1), decorated X from both copies
(eps(X.1) = eps(X.X) = 1).  At most two loops arise per added crossing.

### Scanning

Crossings are added one at a time in an order of small girth (randomised greedy search, best of
~2000 starts, cost = (max girth, sum_i 2^{girth_i/2})).  Adding a crossing tensors with
[0-smoothing -> 1-smoothing{1}] (saddle), glues along the shared edges (repeated labels inside one
crossing, i.e. kinks, are glued to themselves), deloops, and simplifies.  Koszul sign: the saddle
component out of a generator of degree h gets (-1)^h; old entries are tensored with identities
(sign +).  The unshifted homological degree is the number of 1-smoothings; the final degree is that
minus n_-, the final q is q + n_+ - 2 n_-.

**Gaussian elimination** cancels only entries that are c * identity (c != 0) between generators with
the same matching and the same q-shift; any other entry between equal objects with equal q-shift
would have negative filtration degree, and the program aborts if one is ever seen.  So every step
is a filtered homotopy equivalence.  Pivots are chosen by a Markowitz rule (smallest
(indeg(b2)-1)*(outdeg(b1)-1) first), which gave a 3.4x speed-up over first-come order.

**Homological truncation.** After i crossings only unshifted degrees in
W_i = [n_- - 1 - (n - i), n_- + 1] are needed (the part of A (x) R_i in final degrees -1,0,1 only
involves A in W_i, with the same differentials).  Implementation detail: the tensored complex is
built on W_i widened by one degree on each side, simplified (a homotopy equivalence of that
complex; afterwards truncating to W_i gives the same H^0 with filtration, by the same argument), and
only then truncated.  This lets the copies (x,1) of the bottom generators cancel against their
partners (x,0) before the latter are discarded, which removed most of the "junk" that otherwise
accumulates in the lowest window degree.

**Boundary-degree reduction.** Generators in the lowest window degree have no incoming arrows.  For
two of them with the same matching and q_j >= q_i, row_i -> row_i - c row_j is the differential after
the filtered automorphism given by c * identity of degree q_j - q_i >= 0; rows are put in echelon
form (sparse Gaussian elimination, processed in order of decreasing q), and a generator whose row
becomes zero is a direct summand living in final degrees <= -1 and is dropped.  Dually, columns of
top-degree generators (degree n_- + 1, no outgoing arrows) are reduced against columns of smaller or
equal q, and generators left without incoming arrows (final degrees >= +1) are dropped.  This
reduction cannot create new cancellable entries.

### Reading off s

At the end all objects are empty, the differential consists of scalars and (all q-preserving
entries having been cancelled) strictly raises q.  Degrees -1, 0, 1 are kept.  The program cancels
the remaining entries in order of increasing filtration jump (this is the spectral sequence: if the
pivot has the globally minimal jump 2j, all entries are divisible by H^j in the Rees module, the basis
change splitting off the pair is legitimate, and new entries have jump >= 2j).  Exactly two
generators of degree 0 must survive and their q-degrees must differ by 2 (otherwise an error is
raised); s is their mean.  Independently, when the final complex is small (|C^0| <= 600) the
program computes r(q) = dim im(H^0(F^{>=q}C) -> H^0(C)) by dense linear algebra, checks dim H^0 = 2,
s_max - s_min = 2, and that s_min + 1 equals the spectral-sequence value (`la_check ok`).

## Conventions (verified against the oracle, not from memory)

PD crossing [a,b,c,d]: counterclockwise from the incoming under-strand, so the under-strand runs
a -> c with c = a + 1 (mod 2n; checked).  The crossing is **positive iff b = d + 1 (mod 2n)** (the
over-strand runs d -> b) and negative iff d = b + 1 (for a 1-crossing diagram: positive iff b = a).
Placing a at the bottom, b right, c top, d left: under-strand points up; positive iff the
over-strand points right, i.e. over x under > 0 (right-handed).  This is KnotTheory's PositiveQ.
**0-smoothing joins a-b and c-d; 1-smoothing joins a-d and b-c.**  Derivation: for a positive
crossing the oriented resolution joins the incoming a (bottom) to the outgoing b (right) and the
incoming d (left) to the outgoing c (top), i.e. {ab, cd}, and must be the 0-smoothing; for a negative
crossing the oriented resolution is {ad, bc} and must be the 1-smoothing; both say the same thing.
Then the oriented resolution has n_- 1-smoothings and sits in final degree 0.
Normalisation (checked): s(SnapPy `3_1`, writhe -3) = -2, s(`8_19` = T(3,4), writhe +8) = +6,
s(unknot) = 0, s(mirror) = -s.

## Validation

Oracle: khoca via `/home/claude/work/lib/kh.py` (`s_invariant(pd, p)`), on exactly the same PD codes.
Validation set (`tests/oracle.json`, built by `tests/gen_oracle.py`, seed 20261130), 1168 diagrams:

* all 249 Rolfsen knots 3_1 ... 10_165;
* 305 knots with 11-15 crossings from the Hoste-Thistlethwaite tables (76/71/61/56/41 with
  11/12/13/14/15 crossings; 217 non-alternating), including K14n19265, K11n34, K11n42, K12n242,
  K13n4587, K15n1000;
* the mirrors of all 554 of these;
* 30 connected sums (15-22 crossings), random pairs, half with a mirrored summand;
* 30 diagrams scrambled with `L.backtrack(20)` (22-36 crossings, every one of them contains kinks,
  i.e. a label repeated inside one crossing).

Result for the delivered binary, fields F_2, F_3, F_5, with `--check` (d^2 = 0 and filtration
degree of every entry verified after every tensor and every simplification step):
**3504 comparisons, 0 failures** (log: `tests/validation_final.log`).  The values range over
s in {-10,...,10}.  Field dependence: K14n19265 has s = -2 over F_2 and 0 over F_3, F_5 (its mirror
+2 / 0, and its scrambled diagram -2 / 0); fasts reproduces all of these.  Only K14n19265 and its
relatives distinguish fields in this set.  Development builds were validated the same way: the first
build on the 1021 records available at the time (3063/3063), the second and third (= delivered)
builds on all 1168 records (3504/3504 each).

## Benchmarks

Machine: 2 cores, shared with other jobs (a khoca job used ~1 core throughout; load average 5-9),
so wall times are up to ~1.5-2x CPU times.  Runs were sequential (one fasts job at a time), with
`--max-mem 3500` and per-run time limits; see `bench/queue.log`, `bench/queue*.sh` and the per-stage
logs `bench/*.err` (`-v` output: per crossing, the open-end count N, generators/edges after tensoring
and after simplification, and times).  Inputs: `bench/pd_L4_<index>.json` and `bench/pd_L5_<index>.json`
are the 'pd' fields of `out/friend_diagrams_K0_L4.0.json` and `out/friend_diagrams_K0_L5.0.json`.  The
L4 and L5 files contain different diagrams with the same crossing numbers for every index present in
both, so the L4 diagram was used for those (no L5 diagram has fewer crossings); index 246 exists only
in L5.  K' itself (`data_Kprime_16n68278_pd.json`, 50 crossings, girth 12): s = 0 over F_2 (2.2 s) and
F_3 (2.9 s), matching the known answer.

Note on the 64-crossing F_2 run: it was started with `--time-limit 1500`; when it became clear it
would need slightly longer, the limit variable of the running process was raised to 3000 s with gdb
(no other change; the computation itself was not touched).  The same was done for the 64-crossing
F_3 run (2400 s -> 3300 s).

Peak memory (RSS) of the 64-crossing F_2 run: about 1.8 GB with the delivered build (an earlier build
reached 2.4 GB on the same input).  The girth-16 probe (index 104) was at 2.7 GB when it was stopped.

Observation: the L4 diagram of friend 22 and the K' diagram (different PD codes) produce final
complexes of identical dimensions over both fields ((40,80,38) over F_2, (15,27,10) over F_3) and the
same s; this is merely noted, not investigated.

<!-- TABLE START -->
| index | diagram | crossings | girth | field | result | wall time (s) | peak gens / edges (before simplification) |
|---|---|---|---|---|---|---|---|
| K' (`data_Kprime_16n68278_pd.json`) | - | 50 | 12 | F_2 | s = 0 | 2.2 | 6038 / 197929 |
| K' (`data_Kprime_16n68278_pd.json`) | - | 50 | 12 | F_3 | s = 0 | 2.9 | 5773 / 257096 |
| 22 | L4 | 50 | 12 | F_2 | s = 0 | 0.7 | 5441 / 79765 |
| 22 | L4 | 50 | 12 | F_3 | s = 0 | 1.0 | 5441 / 86698 |
| 35 | L4 | 64 | 14 | F_2 | s = 0 | 1577.4 | 69430 / 18146736 |
| 35 | L4 | 64 | 14 | F_3 | stopped manually for time (projected ~47 min total) after crossing 51/64 (N=10, 13591 gens / 5017706 edges, 786s) | 786+ | 69446 / 23406320 |
| 246 | L5 | 70 | 12 | F_2 | s = 0 | 176.7 | 37124 / 4142575 |
| 246 | L5 | 70 | 12 | F_3 | s = 0 | 297.7 | 35787 / 5143896 |
| 104 | L4 | 75 | 16 | F_2 | stopped: time limit exceeded at crossing 42/75 (N before = 16, 121472 gens / 11697233 edges before this crossing); elapsed 303.6s (last completed crossing 41/75, N=16, 121472 gens / 11697233 edges) | 303.6 | 293120 / 27241144 |
| 88 | L4 | 84 | 14 | F_2, F_3 | not attempted (girth 14 with 84 crossings; the 64-crossing girth-14 diagram already needed 26 min for F_2) | - | - |
| 166 | L4 | 96 | 16 | F_2, F_3 | not attempted (girth 16; see index 104) | - | - |
| 164 | L4 | 138 | 16 | F_2, F_3 | not attempted (girth 16; see index 104) | - | - |
<!-- TABLE END -->

## Performance notes and known limitations

* Cost is driven by the girth (number of open ends) and by how long the scan stays at high girth.
  At girth 12-14 the simplified tangle complexes reach 10^4-4*10^4 generators with 10^6-10^7
  matrix entries (average out-degree 100-300); Gaussian elimination fill-in dominates.  The most
  expensive steps are crossings that close two edges at the peak of the complex (N 12 -> 10), where
  delooping roughly doubles the complex before it is simplified.
* Two diagrams with the same crossing number and girth can differ by orders of magnitude (the K'
  diagram and the L4 diagram of friend 22 take ~1 s; the L5 diagram of friend 22 did not finish in
  100 s in a first attempt).
* Memory: ~40 bytes per matrix entry plus adjacency lists; the 64-crossing / girth-14 run peaked at
  about 1.8 GB.  `--max-mem` (default 3000 MB) aborts cleanly (checked after each tensor step and
  every 1024 cancellations, so the RSS can overshoot by one tensor step).
* **Girth-16 diagrams are out of reach on this machine with the current method.**  The 75-crossing
  diagram (index 104) already has N = 16 open ends by crossing ~37 and stays there; at crossing 41 the
  tensored complex had 293k generators / 27M entries (121k / 11.7M after simplification, RSS 2.7 GB),
  and it was stopped at crossing 42/75 after 5 minutes.  The 96- and 138-crossing diagrams have the
  same girth and more crossings, so they were not attempted; the 84-crossing diagram (girth 14) was not
  attempted for lack of time (the 64-crossing girth-14 diagram needed 26 min for F_2).
* F_3 runs are 1.3-1.8x slower than F_2 (K': 1.3x, index 246: 1.7x, index 35: ~1.8x up to crossing 51), due to more nonzero terms; the 64-crossing F_3 run was stopped after 786 s at crossing 51/64 for lack of time (projected ~45-50 min on this machine).
* Possible further speed-ups not implemented: reduced theory (about half the generators; would need a
  separate argument that reduced and unreduced s agree for the field), better pivot heuristics,
  exploiting the q-block structure, parallelism.
* The masks are 64-bit; girth up to 52 is accepted.  Only knots (one component) are supported.
* Correctness evidence is the oracle comparison above (diagrams up to 36 crossings, girth <= ~10)
  plus the internal invariants (d^2 = 0 and filtration degrees with `--check`; in every run:
  dim H^0 = 2, s_max - s_min = 2, and the dense linear-algebra computation of the filtration on H^0
  agreeing with the spectral-sequence cancellation).  The large benchmark values (50-70 crossings)
  have no independent check: khoca cannot reach them and no second diagram of the same knot was
  computed (the L5 diagrams of indices 22 and 35 would be natural cross-checks).  `--check` was not
  used on the large runs (too slow).
