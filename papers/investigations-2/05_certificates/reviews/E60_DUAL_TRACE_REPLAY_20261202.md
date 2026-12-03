# CERT E60 · Independent dual-number trace replay

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E request designates Sol 6.2/ultra. Actual serving variant and effort are unavailable. Checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` with the pinned E47/E54 mounted words and E56 field census. The evidence is an exact finite-ring comparison of the two fixed mounted groups. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E60_DUAL_TRACE_REPLAY_20261202.md) · [Verifier](../numerics/e60_dual_trace_replay.py) · [Locked receipt](../numerics/e60_dual_trace_replay_receipt.json)

The complete weighted trace histograms agree for both mounted splits at all seven prescribed primes. For E40 local tag 81 the independent replay nevertheless finds a marked obstruction over \(\mathbb F_{11}[\epsilon]/(\epsilon^2)\): the lifted traces of \(U,V\) are \(3\epsilon,4\epsilon\) at the same representation with \(H=I\). This rules out the held splice at any length in the existing relative basis marking. E47 native tag 182 has the earlier marked unequal base traces and introduces no tangent-only separation at these primes. The complete spectra leave the abstract-automorphism and common-partial-piece comparisons open at both mounts. [Native mount replay](E48_REALIZED_PARTNER_REPLAY_20261202.md) · [Changed-source mount and its stabilizer](E54_PREFIX_MOUNT_REPLAY_20261202.md) · [Geometric scope of the full invariant](../notes/E55_PARTIAL_GROUP_SPECTRA_20261202.md)

## Counting lifts by rank

For each prime let \(k=\mathbb F_p\) and \(R=k[\epsilon]/(\epsilon^2)\). A lift of \(X\in\mathrm{SL}_2(k)\) has a unique expression \(X(I+\epsilon A)\), and its determinant equals \(1+\epsilon\operatorname{tr} A\). Thus the generator lifts are parametrized by \((A,B)\in\mathfrak{sl}_2(k)^2\) of total dimension six. For the tangent basis of each matrix use \(\operatorname{diag}(1,-1), E_{12}, E_{21}\). In characteristic two the diagonal vector is \(I\), which has trace zero and remains linearly independent of the two off-diagonal vectors.

At a base pair killing \(H\), the relation for the lifted pair is \(D_H(A,B)=0\), where \(D_H\) is the \(k\)-linear matrix derivative in all four entry coordinates. The positive generator derivative is \(XA\), and for its inverse it is \(-AX^{-1}\). The independent verifier propagates \(D(PM)=(D P)M+P(D M)\) at each letter using the six simultaneous coordinate columns. It computes \(N=\ker D_H\) by row reduction, checks the basis vectors directly against all four rows, and verifies that each derivative column of \(H\) has zero trace.

For any word \(w\), the lifted trace is \(t_w+\epsilon L_w(A,B)\) with \(L_w\) linear. If \(L_w|_N=0\), all \(p^{\dim N}\) lifts contribute to the trace bin \((t_w,0)\). Otherwise \(L_w|_N\) is surjective onto \(k\), with fibers of size \(p^{\dim N-1}\), and every bin \((t_w,s)\) has that multiplicity. For pointwise separation the base traces may already differ, or, with equal base traces, a basis vector of \(N\) detects a nonzero \(L_U-L_V\). The selected vector is checked again by a separate evaluator that multiplies scalar dual-number entries, uses adjugates for determinant-one inverses, and evaluates the three literal words.

The census represents each nonscalar first-generator class by a matrix of the given trace. A cyclic vector makes this one \(\mathrm{GL}_2(k)\) class per trace. For scalar classes use the individual scalar. Their weights are counted from all \(\mathrm{SL}_2(k)\) matrices and independently checked using the centralizer: for a nonscalar representative \(X\), the centralizer in \(\mathrm{GL}_2(k)\) consists of the invertible matrices \(rI+sX\). For each chosen \(X\) the sweep tries every \(Y\), attaching the weight of \(X\)'s class to each contribution. Constant simultaneous conjugation gives a bijection of the entire lift fibers and preserves traces over \(R\). This expands the weighted census to all homomorphisms \(Q_H\to\mathrm{SL}_2(R)\). Precomposition by any automorphism of \(Q_H\) permutes this full set. In a commutative ring the inverse of a determinant-one matrix is its adjugate and has the same trace. Hence signed conjugacy also preserves the invariant, and a full histogram difference would obstruct every automorphism carrying one partner to the other's signed class.

## Witnesses and scope

The new marked tag 81 witness in row-major order over \(\mathbb F_{11}\) is
\[
 X=(0,1,10,3),\qquad Y=(0,3,7,0),\qquad
 A=(4,3,0,7),\qquad B=(0,1,0,0).
\]
The lifted generating matrices \(X(I+\epsilon A)\) and \(Y(I+\epsilon B)\) both have determinant one. The explicit dual-ring evaluations are as follows.

| Word | Constant matrix | \(\epsilon\)-coefficient | Trace |
| --- | --- | --- | --- |
| \(H\) | \((1,0,0,1)\) | \((0,0,0,0)\) | \(2\) |
| \(U\) | \((6,4,10,5)\) | \((10,0,2,4)\) | \(3\epsilon\) |
| \(V\) | \((2,9,8,9)\) | \((7,3,0,8)\) | \(4\epsilon\) |

There are 20 normalized, equivalently 2,640 weighted, base pairs at \(p=11\) for tag 81 with an equal constant trace and a differing lifted trace in some direction. The tagged quotient is the one from E54's literal mounted arms. Its full signed free-basis stabilizer is trivial modulo inner automorphism, so this fixed-mark witness rules out the mounted held splice with any allowed relative basis from that stabilizer. The obstruction can persist even when the full census is equal because a different representation can contribute the two trace values in the opposite order. The census does not give a conclusion for arbitrary abstract automorphisms. [Exact tag 81 arms and stabilizer](E54_PREFIX_MOUNT_REPLAY_20261202.md)

For native tag 182 an independent normalized constant pair over \(\mathbb F_5\), \(X=(0,1,4,1)\) and \(Y=(0,1,4,3)\), gives \(H=I\) and traces \(4,1\) with \(A=B=0\). Its only pointwise disagreements at the frozen primes already have unequal base traces, at 5 and 11.

| Prime | Tag 182 weighted base representations | Tag 182 dual lifts | Tag 81 weighted base representations | Tag 81 dual lifts |
| ---: | ---: | ---: | ---: | ---: |
| 2 | 6 | 48 | 6 | 48 |
| 3 | 24 | 648 | 24 | 648 |
| 5 | 360 | 165,000 | 360 | 165,000 |
| 7 | 336 | 115,248 | 336 | 115,248 |
| 11 | 6,600 | 8,784,600 | 6,600 | 43,923,000 |
| 13 | 2,184 | 4,798,248 | 6,552 | 23,991,240 |
| 17 | 4,896 | 24,054,048 | 24,480 | 216,486,432 |

Within each mount and field, the full two-dimensional trace histograms of \(U,V\) agree in every bin. The pointwise marked obstructions leave arbitrary-automorphism matching of the two mounted partial pieces unresolved, and the computations give no smooth sphere recognition.

## Controls and independent comparison

The direct control enumerates all \(48^2\) ordered pairs in \(\mathrm{SL}_2(\mathbb F_2[\epsilon]/(\epsilon^2))\) per fixture and uses \(H=x\). The signed pair \(y,xy^{-1}x^{-1}\) has common histogram \(((20,12),(8,8))\), with rows indexed by the constant term and columns by the \(\epsilon\)-coefficient. Replacing the second word by \(y^2\) preserves the two base trace totals, \(32,16\), and yields the changed dual histogram \(((32,0),(16,0))\). This independently exercises both the equality case and a separation specific to first order. Both brute-force controls match the kernel-counting calculation.

The run used 146,946 normalized base nodes and 29,286 evaluated word columns on the actual mounts. Adding the controls gives 146,964 nodes and 29,502 columns. The largest literal input had 141 symbols. Python 3.10.0 completed in 8.004 seconds with no cutoff. The locked receipt SHA-256 is `174ed9b76ec82db4fd49b26f6b032d9ce00e86326b84b4d248d6b6ce5bace6e7`. The subsequent E59 comparison matches all 14 complete field rows bin for bin, the normalized held-identity counts, both weighted cardinalities, and the weighted base-point disagreement counts. Both of E59's stored exact ring witnesses were independently re-evaluated in the literal words. [E59 producer receipt read after lock](../numerics/e59_dual_trace_counts_receipt.json)

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e60_dual_trace_replay.py
~~~
