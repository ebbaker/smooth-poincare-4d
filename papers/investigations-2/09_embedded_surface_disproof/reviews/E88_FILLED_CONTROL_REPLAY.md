# E88 · Filled control on the signed four-spectator exterior

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base `7c644bae2097`, with the working fixed-access request. Bounded non-author execution was requested at Sol 6.2/ultra. Actual serving model and effort are unavailable. The input SHA-256 prefixes are `d4b7c1bd1af0` for the request and `efee8d9c851d`, `26cee806e11b` for the two signed E03dg/dh receipts. The filled word and the degree-three enumeration were reconstructed before reading the producer's output. [Frozen request](../research-progress/handoffs/REQUEST_E87_E88_FIXED_ACCESS_20261201.md)

**Result.** In the exterior retaining the capped dot, rim, trefoil and upper saddle, an \(S_3\) representation separates the old rounded loop from the positive meridian with the specified physical access. A checked degree-four representation separates their free conjugacy classes as well, with a four-cycle for the old loop and a transposition for the positive meridian.

## Filling and the common access

The two signed cycle receipts agree after identifying \(G=\gamma_u\). Fill the meridional slope of the old trial tube \(K\), retaining \((C,R,m,G)\). In the diagram this deletes its 22 mixed crossings, identifies the two spectator arcs at each deleted spectator underpass and removes all \(K\)-owned meridians. The surviving component visit counts are \((20,20,28,6)\), giving 37 crossings. The preferred longitude of the original tube is the right blackboard parallel of the old rounded component, whose projection is a Jordan curve. After filling, this parallel is represented by the oriented core \(K\) in the common spectator exterior. [E03dg signed cycles](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_joint_dot/receipt.json) · [E03dh signed cycles](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_joint_check/receipt.json) · [Physical radial collar and meridian](../02_standard_sphere_recognition/notes/codex/SSR_B03_DRILLED_SINGLE_Y_20261201.md#fixed-face-preferred-longitude-and-physical-meridian)

Label each filled meridian \(g_j\) by its last retained undercrossing \(j\) on the spectator arrow. Start on the old \(2^-\to3^+\) material just after 2. Reading the old cycle from there and updating the spectator arc label only at retained underpasses gives the signed list below. The crossing at 5 before 17 is an overpass on \(K\). At 17 its dart is `17.0`, and the trefoil overpass `17.3` lies on the filled arc from 48 to 54. On both receipts the meridian control inserts the positive pair `301.3,302.0` on that trefoil arc. Deleting this meridian gives exactly the four-spectator cycles obtained by deleting the old \(K\). A thin access follows the old material up to the crossing, then goes to the positive normal meridian in the crossing ball. This accounts for the two underpasses in the access prefix and the absence of any additional ones. [Independent old access and dart ledger](E81_OLD_CONTROL.md#component-and-meridian-identification)

| Old underpass | 11 | 18 | 17 | 220 | 203 | 161 | 162 | 202 | 201 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Signed filled letter | \(g_{42}^{-1}\) | \(g_{46}^{-1}\) | \(g_{48}\) | \(g_{12}^{-1}\) | \(g_{12}\) | \(g_{20}\) | \(g_{60}\) | \(g_{22}\) | \(g_{26}^{-1}\) |

Thus with \(q=g_{42}^{-1}g_{46}^{-1}\) the two words are \(w=qg_{48}g_{20}g_{60}g_{22}g_{26}^{-1}\) and \(t=qg_{48}q^{-1}\). They refer to the same base on the old initial material. Source peripheral freedom acts by powers of \(w\) after filling, since the meridian of \(K\) dies. Target peripheral freedom commutes with the trefoil meridian. A change within this double coset therefore conjugates \(t\) by a power of \(w\). Such a change can make it equal to \(w\) only if \(t=w\) already. A simultaneous change of base preserves equality.

## Exact degree-three test

Use the full affine group of \(\mathbb F_3\), which is \(S_3\). Assign \(g_j(x)=\epsilon_j x+b_j\), where \(\epsilon_j\in\{1,-1\}\) is constant on each component by the crossing relations. At retained crossing \(j\), let \(i,o\) be the incoming underarc and overarc, and let \(s\) be the crossing sign. With the relation \(g_j=g_o^{-s}g_i g_o^s\), the exact row for the shifts is
\[
 b_j-\epsilon_o b_i-\epsilon_o(\epsilon_i-1)c_o b_o=0,
 \qquad c_o=\begin{cases}1&s=+1,\\-\epsilon_o&s=-1.\end{cases}
\]
I formed the 37 rows directly from even incoming darts (underpasses) and odd incoming darts (overpasses). For each component sign pattern I row-reduced the system over \(\mathbb F_3\), enumerated the solutions and checked each of the 37 relators again by affine composition. Identity, translation by a nonzero element, and sign-minus affine maps correspond to the three conjugacy classes, respectively identity, three-cycle and transposition.

| Rank of shift equations | Sign assignments | Representations per assignment |
| --- | ---: | ---: |
| 33 | 1 | 81 |
| 34 | 3 | 27 |
| 35 | 8 | 9 |
| 36 | 4 | 3 |

There are 246 representations in total and 18 based mismatches. The latter occur six each in sign sectors \((+,-,-,-),(-,-,-,+),(-,-,-,-)\) in order \((C,R,m,G)\). There are zero conjugacy-class mismatches. For the first separating sector, this shift vector is one witness, with labels in increasing order.

```text
labels  0 1 2 3 9 10 12 16 20 21 22 26 28 34 35 37 40 41 42 43 44 45 46 47 48 53 54 60 61 101 102 112 122 134 144 147 148
shifts  0 0 0 2 1  0  1  0  2  1  0  2  1  1  2  1  1  1  1  0  2  1  1  1  1  1  2  2  1   1   1   1   0   0   0   0   1
```

Here \(w(x)=-x\) and \(t(x)=1-x\). The two generators in \(q\) are equal reflections in this representation, giving the identity. The suffix \(g_{20}g_{60}g_{22}g_{26}^{-1}\) is translation by one, giving the two distinct reflections in the displayed comparison. Those images are conjugate by a translation.

## Replay of the degree-four certificate

After deriving the relators and degree-three test above, I read the E87b verifier and checked its full permutation assignment against all 37 independently recovered signed relations. In increasing label order as above, the one-line images are

```text
1342 4213 2314 2134 2134 2134 3214 4231 4132 4231 1432 2134 1324
4231 1243 3214 2134 2143 1423 3412 3412 2134 4231 2134 1243 1243
1432 1432 4213 4231 1432 4231 4231 4231 4321 1432 1432
```

The independently read words give \(w\mapsto2413=(1\ 2\ 4\ 3)\) and \(t\mapsto4231=(1\ 4)\). Because their orders differ, this excludes free conjugacy even with arbitrary changes of joining path or inversion of an oriented loop. The signed relations at 102, 101, 26 and 9 also reproduce the producer's based simplification \(g_{60}g_{22}g_{26}^{-1}=g_9\). The relation at 46 gives \(g_{46}g_{42}=g_{42}g_9\), so equality with the displayed access is equivalent to \(g_{20}=g_{42}\). [E87b note](../notes/E87_FILLED_CONTROL.md) · [Permutation verifier](../numerics/codex/e87_filled_control.py)

This excludes the old return in the filled four-spectator exterior and any candidate separately shown to have the same free class there. Applying it to a family of changed face returns requires that class identification with the original markings. The earlier 25/5 count concerns the drilled links and uses a different comparison. [Earlier drilled control](E81_OLD_CONTROL.md)
