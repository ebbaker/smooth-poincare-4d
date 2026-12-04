# Spherical cases: enumeration at small parameters

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`; the session's files are uncommitted.

**Kind of check.** A machine check of finite statements for the listed parameters, in support of Theorem 6.4 and Proposition 6.5(i) of the [manuscript](../../../manuscript/README.md). Each group is enumerated completely, in floating-point arithmetic, with elements identified at tolerance \(10^{-6}\). It is not a proof for general parameters, and it is not an independently checked or formal certificate. Certificates and a formal request are task `SP4-M3-E03` of the [plan](../../../research-plan/PLAN.md).

**Script.** [spherical_cases.py](spherical_cases.py), Python standard library. An element of \(SO(4)\) is a pair of unit quaternions modulo a common sign. From generators of \(K\) and an element \(g\) the script closes \(G=\langle K,g\rangle\) and prints the orders of \(G\) and \(K\), whether \([G,G]=K\), whether \(K\) acts freely (no element other than the identity whose components have equal real parts), the order of \(G/K\), whether the normal closure of \(g\) is \(G\), whether \((1,i)\) normalizes \(G\), and the \(K\)-conjugacy classes of the coset \(gK\) with the real parts of the two components, the size, whether the class normally generates \(G\), and whether its elements have a fixed point.

**Run.** From this folder, `python3 -B spherical_cases.py > runs/spherical_cases.txt`. The kept output [runs/spherical_cases.txt](runs/spherical_cases.txt) has 104 lines, and the run ended with status 0 on 4 December 2026 in the session's Linux workspace on the author's computer.

**Prediction.** The table of Theorem 6.4 was derived in the [design note](../../../brainstorm/notes/claude/MASTER_3_DESIGN_AND_DERIVATIONS_20261204.md) before the script was written, and its Section 8 lists the planned checks. The run was expected to agree with the table, and the twisted embedding at \(k=1\) was expected to fail freeness.

## What the kept output shows

| Input | \(\lvert G\rvert\); \(\lvert K\rvert\); order of \(G/K\) | Classes in the coset \(gK\) |
| --- | --- | --- |
| Cyclic \(G\), control | 6; 1; 6 | One class |
| \(K=C_3,C_5,C_7\), \(g=(j,j)\) | 6, 10, 14; 3, 5, 7; 2 | One class, with a fixed point |
| \(K=Q_8\), \(g=(\omega,\omega)\) | 24; 8; 3 | Two classes, \(\operatorname{Re}l=\pm0.5\), both normal generators |
| \(K=T^*\), \(g=(l,l)\) with \(l\) of order eight | 96; 24; 4 | Three classes, of sizes 6, 12 and 6 |
| \(K=I^*\), \(g=(t,t)\) | 600; 120; 5 | Nine classes. The two with central left component are not normal generators |
| \(P_n\) for \(n=3,5,7,9,11,13,15,17\) | 144, 240, 336, 432, 528, 624, 720, 816, that is \(48n\); \(8n\); 6 | Two classes, \(\operatorname{Re}l=\pm0.5\) and \(\operatorname{Re}r=0\), both normal generators, both free. At \(n=17\) each has 68 elements |
| \(T_{1,5}\), \(T_{1,7}\), \(T_{1,11}\) | 240, 336, 528; 120, 168, 264; 2 | Three classes: \(\operatorname{Re}l=0\) with a fixed point, \(\operatorname{Re}l=\pm0.7071\) free. All are normal generators |
| \(T_{2,1}\), \(T_{2,5}\) | 144, 720; 72, 360; 2 | The same three classes. At \(T_{2,1}\) their sizes are 18, 36 and 18 |
| Twisted embedding at \(k=1\), control | 48; 24; 2 | \(K\) does not act freely, as predicted |
| \(I^*\times C_7\), \(I^*\times C_{11}\) | 1680, 2640; 840, 1320; 2 | Nine classes: \(\operatorname{Re}l=\pm1\) are not normal generators, \(\operatorname{Re}l=0\) has a fixed point, \(\operatorname{Re}l=\pm0.3090,\pm0.5,\pm0.8090\) are free |

In every row \([G,G]=K\) and the normal closure of \(g\) is \(G\). \(K\) acts freely in every row except the control. \((1,i)\) normalizes \(G\) in every row of the families P, T and I.

**Reading.** The output agrees with the table of Theorem 6.4 at these parameters, and with the orders \(48n\) and the two free classes of Proposition 6.5(i). In the rows with \(K=Q_8\), \(T^*\) and \(I^*\) the script's words "free" and "fixed" describe the listed element itself. Those rows are of fixed type in the sense of the manuscript, because the centralizer of \(G\) contains a circle. Agreement at small parameters does not test the general argument, and the enumeration does not see the import in Theorem 6.4.
