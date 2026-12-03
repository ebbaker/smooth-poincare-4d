# SP4-M2C E92 · Station-four common quotient on the order-three seeds

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `2bf2fe8f26d5a1c6f4f59510c01b0749fbb32194`. Bounded E work on the untied B43 placement of the smooth oriented outward minus index-two Miller–Schupp specimen. The packet specified `gpt-6.2-sol`/ultra. Actual inherited model and realized effort were unavailable. Request, restored marked input, unit-twist marked input and restored common-quotient relator list have SHA-256 prefixes `8eb21b130f1c`, `dddc5892c991`, `d3066e93b3f4` and `3c6a57221880`. [Packet](REQUEST_M2C_E92_FOURTH_COMMON_20261203.md) · [Execution receipt](../../numerics/m2c_e92_replay.json)

## Exhaustive result in the designated palette

All 22 remaining seed representatives completed, with 104,580 endpoint rows and 1,863 eligible rows. No join occurred. The two \(k=2\) cross-checks independently completed their 9,000 endpoint rows, with 240 eligible and no join. Across the 24 seeds there were 113,580 completed rows and 2,103 eligible rows. Each seed used under one second. The largest forward and reverse layers were 3,004 and 499 keys, respectively, both on a \(k=2\) control. No state or time frontier was reached. [Per-seed counts and exact search order](../../numerics/m2c_e92_replay.json)

The 12 values of \(k\) are \(1,2,3,4,5,12,15,16,17,30,31,32\). The replay regenerated the B46 orbit file using simultaneous conjugation by \(S_5\). The main sequence interleaves \((1,0,k)\) and \((1,k,0)\) in this order with \(k=2\) omitted, after independently repeating both \(k=2\) controls. It covers \(A_5\) homomorphisms of this fixed common quotient with the positive knot meridian of order three and exactly one trivial hole meridian. The proof of coverage uses simultaneous relabeling only, with the two labeled hole sectors searched separately. Other meridian orders, other hole sectors and other target groups remain open in this packet. [B46 representative generator](../../numerics/m2c_b46_orbits.py) · [Formal owner's prior direct \(k=2\) controls](../../../../formalization/investigations-2/numerics/M2FC_B49_STATION_FOUR_20261203.py)

## Exact quotient restriction

The restored station-four rows 1314–1316 read
\[
(-1347,1346,1346,-1346),\qquad
(-1348,32,-1099,-32),\qquad
(-1349,32,1347,-32).
\]
The positive root cup is \(g_{32}\) of color \(h\). The third and fourth \(R/B\) cups are \(g_{1099}\) and \(g_{1346}\) of colors \(q_3^{-1}\) and \(q_4^{-1}\). Consequently the right-left disk product \(W_4=g_{1349}g_{1348}\) has color \(h q_4^{-1}q_3h^{-1}\), and its being the identity is equivalent to \(q_3=q_4\). The solver adds that equality before constructing the fourth forward edge. It is applied before any path merge, and the reverse sweep runs from station 29 down to cut 17. All inherited endpoint constraints and both physical hole fillings stay in force. The filtered kernel differs from E78 by this edge test and the extension of its inner clock to 179.9 seconds, within the 180-second outer bound. [Fourth disk marking](RETURN_M2C_E88_FOUR_DISKS_20261203.md) · [Exact E92 launcher](../../numerics/m2c_e92_replay.py) · [Reverse-kernel audit in E90](RETURN_M2C_E90_FOURTH_TWIST_20261203.md)

This excludes a common witness in the tested palette. The separate unit-filling witness in \((1,0,4)\) has \(W_4\) of order five and survives the slopes \(n\equiv 1\pmod 5\) on its same restriction. The common-quotient census leaves that physical witness intact. [Literal unit-filling readback](RETURN_M2C_E90_FOURTH_TWIST_20261203.md#independent-readback-of-the-separate-positive-witness)

Reproduce from the repository root with `python3 -B papers/master-2/numerics/m2c_e92_replay.py`. The launcher compiles C++17 with assertions enabled and preserves the frontier fields if an internal limit is reached. The elapsed milliseconds vary by run.
