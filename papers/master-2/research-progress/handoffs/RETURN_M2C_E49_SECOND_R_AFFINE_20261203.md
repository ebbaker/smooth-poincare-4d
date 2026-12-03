# E49 · Marked affine counts at the second outside R access

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `54ac9cca2b03` and the pinned working-tree release. The request specifies Astra/ultra for the lead and gpt-6.2-sol/ultra for the bounded E readers. Independent serving variant and realized effort are unavailable. The input is the smooth oriented regular three-sphere for signed positive #75. Use the printed orientations of \(U_1,R,K\), the second outside \(m\) passage, and the fixed R40 five-strand cut. [Bounded request](REQUEST_M2C_E49_E51_SECOND_R_20261203.md) · [R41 freeze](../../numerics/m2c_rim/second_r_freeze.json)

The marked \(\mathbb F_7\) affine counts differ from the local positive meridian model on **all 42 winding residues**. The previous seven characters cover 37 residues. Three additional characters cover the remaining \(0,6,18,19,36\). Each of the nine assigned witnesses gives 49 actual assignments and 7 model assignments, or 7 actual assignments and 49 model assignments. The table below is ready for direct replay on explicit stacks. The all-integer conclusion uses the R40 stack composition law with the R41 exterior and framed local box. It excludes a smooth embedded \(U_1\) spanning disk disjoint from \(R\) with a single transverse positive \(K\) intersection for this fixed access. [Exact receipt](../../numerics/m2c_rim/second_r_affine.json) · [Stack law](../../notes/M2C_INTEGER_R_WINDING_20261203.md) · [Disk-to-meridian implication](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply)

## Changed exterior and intact calibration

Rebuild the signed crossing rotations from the six oriented component words. The three intact charts agree after cutting the five runs at crossings 1814–1821. Compared with the R39 freeze, the eight exterior crossing signs at 1518–1525 reverse and both projected exterior presentations change. The local crossing slots, local signs, and both ends of all five strands are identical to R40. The copy and the four lanes, in order \((A,X_0,X_1,X_2,X_3)\), have geometric inlet/outlet darts as follows. The physical \(K\) traversal reverses the indicated gluing direction on \(X_0\) and \(X_2\). [R40 conventions](RETURN_M2C_E45_INTEGER_R_AFFINE_20261203.md#the-two-exterior-gluings)

| Strand | Inlet | Outlet |
| --- | --- | --- |
| \(A\) | `145.1` | `142.0` |
| \(X_0\) | `1810.1` | `1822.3` |
| \(X_1\) | `1811.3` | `1823.1` |
| \(X_2\) | `1812.1` | `1824.3` |
| \(X_3\) | `1813.3` | `1825.1` |

The drilled exterior retains slots \((1,2,3)\) and has 1,952 generators and 1,947 crossing rows. The centralizing exterior starts with the same diagram's deletion, slots \((2,3)\). It erases crossings losing a visit, recomputes the arc generators, and adjoins the positive \(U_1\) meridian \(y\). This system has 1,847 generators and 1,842 rows including the adjoined meridian and its row. For \(x_j(z)=t_jz+b_j\), the added row is \((1-t_y)b_K+(t_K-1)b_y=0\) at the outgoing positive \(K\) meridian after `10.0`. Both systems retain ten distinct arcs at the cut. Exterior elimination pivots on interior columns first. The remaining boundary rows and the five output-minus-input transfer rows determine the change in rank on gluing. Each output assignment satisfying these rows extends uniquely across the gate relative to its inputs. [Signed Wirtinger convention](../../../investigations-2/09_embedded_surface_disproof/reviews/E143_PERIPHERAL_REPLAY.md#filled-relations-and-the-actual-loop) · [Affine crossing and commutator rows](RETURN_M2C_E44_PHYSICAL_CHARACTERS_20261203.md#extraction-and-checks)

Before testing other exponents, compare both gluings with separate signed arc extraction and sparse rank on the intact \(0,+1,-1\) charts. In all 648 intact \(\mathbb F_7\) character comparisons and all 18 earlier named comparisons, both nullities agree. Each glued system has three fewer generators, relations and rank than its intact system, reflecting the five output equations in place of the eight crossing relations. In particular, the earlier \((2,4,2)\) test now gives \(7/7\) on the changed zero-winding carrier. The table gives actual/model assignment counts at the six earlier named characters and uses the changed intact diagrams in every column. [Intact rank routine](../../numerics/m2c_rim/drilled_ranks.py) · [All calibration results](../../numerics/m2c_rim/second_r_affine.json)

| Field and \((U_1,R,K)\) multipliers | \(0\) | \(+1\) | \(-1\) |
| --- | ---: | ---: | ---: |
| \(\mathbb F_5\), \((2,2,3)\) | 5/5 | 5/5 | 5/25 |
| \(\mathbb F_5\), \((2,2,4)\) | 5/5 | 25/25 | 5/25 |
| \(\mathbb F_5\), \((2,3,3)\) | 5/5 | 25/25 | 5/5 |
| \(\mathbb F_5\), \((2,4,3)\) | 25/5 | 5/5 | 25/5 |
| \(\mathbb F_7\), \((2,4,2)\) | 7/7 | 7/7 | 7/7 |
| \(\mathbb F_3\), \((2,1,2)\) | 9/9 | 9/9 | 9/9 |

## Period and witnesses

At each \(K\) multiplier \(t\in\mathbb F_7^\times\), propagate the five coordinate translation vectors through the eight signed crossings of each intact chart. This gives \(I,T,T^{-1}\), with inverse checked on both sides. Put \(q=t^{-1}\) and \(h=b_1-b_0+b_3-b_2\). The directly read matrix matches the R40 update with \(a'=a+(1-q)h\), \(b'_j=qb_j+(1-q)a'\). Here \(h'=qh\) and \(a+h\) is fixed. The exact iterate is

\[
a_n=a+(1-q^n)h,\qquad
b_{j,n}=q^n b_j+(1-q^n)(a+h)-n(1-q)q^n h.
\]

Every multiplier has \(q^6=1\), so \(T^{42}=I\) on the whole five-dimensional translation space. Products of the directly read matrices verify that identity and the displayed iterate through all 42 powers. The first return orders at \(t=1,2,3,4,5,6\) are respectively \(1,21,42,21,42,14\). The centralizing row and all exterior rows are independent of the exponent. Thus each tested count depends only on \(n\bmod 42\). [Matrix calculations](../../numerics/m2c_rim/second_r_affine.json)

The verifier tests all \(6^3=216\) characters against all residues, ordering the previous seven first and then the other triples lexicographically. The first separating character at each residue gives this partition, with dimensions converted to counts by \(7^{\mathrm{nullity}}\). The previous character \((3,4,5)\) contributes no first assignments.

| \((U_1,R,K)\) | Residues with actual/model counts \(49/7\) | Residues with actual/model counts \(7/49\) |
| --- | --- | --- |
| \((2,4,2)\) | 2, 3, 10, 23, 24, 31 | — |
| \((3,6,2)\) | 1, 5, 9, 22, 26, 30 | — |
| \((6,6,3)\) | 4, 12, 25, 38 | 15, 21, 27, 33, 39 |
| \((2,2,2)\) | 20, 41 | 7, 13, 16, 28, 34, 37 |
| \((2,3,3)\) | — | 8, 14, 32, 40 |
| \((2,2,6)\) | — | 11, 17, 29, 35 |
| \((2,2,3)\) | — | 19 |
| \((2,2,4)\) | 6 | — |
| \((2,2,5)\) | 0, 18, 36 | — |

The receipt gives the reduced boundary rows, rank data, matrix products and all 9,072 residue-character comparisons. Its byte SHA-256 is `66548c524843567776a6672640549b8a78dbe5f4fe590178bffe531e57d94b92`. The packet tests the fixed marked three-dimensional projection. The intact-chart method checks the unit windings here. Direct diagrams at the other representatives are the separate replay specified in the request. [Verifier](../../numerics/m2c_rim/second_r_affine.py) · [Exact receipt](../../numerics/m2c_rim/second_r_affine.json)

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/second_r_affine.py \
  | cmp - papers/master-2/numerics/m2c_rim/second_r_affine.json
```
