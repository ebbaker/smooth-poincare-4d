# SP4-M2C E23 · The short joining paths with all three dots marked

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex at working HEAD `40e0744a5bc6`. The bounded packet was routed as GPT-6.2 Sol/ultra. Independently verified serving variant and realized effort were unavailable. The oriented attachment words are those of E21, from the smooth regular three-sphere of positive #75 with the original row-1 marks, the original positive trefoil attachment and the physical lower zero parallel. The signed exterior identification keeps its inherited ordinary-precision qualification. [Frozen E23](../02_PROGRESS.md#r23--which-single-slide-basings-does-the-primitivity-obstruction-cover--before-execution) · [E21 inputs](../../numerics/m2c_rim/three_dots.json)

Of the **937** freely reduced spellings of length zero through four in the physical meridians, three pass both two-dot projections. All three have nonprimitive full words. Thus the two projections and the full primitivity test exclude one-hit \(U_1\) disks clearing both \(U_0\) and \(R\) for every path in this finite set, with the E21 attachments and based word convention. This conclusion applies to material realizations producing those words, and permits intersections with the two stationary framed curves.

## Two-dot projections

I used E21's physical generators \(u=x_{19}\), \(a=x_{29}\), and \(r=x_{38}\) on `77.2`. The actual free basis is \((u,a,q)=(x_{19},x_{29},x_4)\), with \(r=q a q a^{-1}q^{-1}\). The lengths below are counted **before** substituting for \(r\). Each path \(b\) gives the oriented slide word \(M b L b^{-1}\) in the before-`70.0` and `141.1` basings. The program checked each quotient by deleting the filled meridian from the full word, and by separately composing the two projected attachment words with the projected band. The resulting based words agreed for all 1,874 evaluations. The passage criterion in each column is cyclic reduction to the single *positive* \(u\). [E21 attachment words and basis](../../numerics/m2c_rim/three_dots.json)

| Physical length | All reduced paths | Pass keeping \(U_0\) | Pass keeping \(R\) | Pass both | Pass both and primitive |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 1 | 0 | 0 | 0 | 0 |
| 1 | 6 | 0 | 0 | 0 | 0 |
| 2 | 30 | 0 | 1 | 0 | 0 |
| 3 | 150 | 1 | 8 | 0 | 0 |
| 4 | 750 | 8 | 36 | 3 | 0 |

All three simultaneous survivors project to a band word \(u^{-1}a^{2}\) retaining \(U_0\) and \(u^{-1}r^{-1}\) retaining \(R\). For the latter quotient \(a=1\), so its \(r\) equals the image of \(q\). The longer spelling \(r=q a q a^{-1}q^{-1}\) is used throughout the full computation.

## Full primitivity verdicts

| Physical path | Successive cyclic lengths in the Whitehead reduction | Full verdict |
| --- | --- | --- |
| \(u^{-1}a^{2}r^{-1}\) | \(69\to53\to43\to36\to35\) | Nonprimitive |
| \(u^{-1}a r^{-1}a\) | \(71\to57\to49\to42\to41\) | Nonprimitive |
| \(u^{-1}r^{-1}a^{2}\) | \(65\to49\to39\to30\to29\to28\) | Nonprimitive |

The reduction read the weighted cyclic Whitehead graph in the free basis. For each signed multiplier \(\alpha\), it enumerated the 16 subsets containing \(\alpha\) and excluding \(\alpha^{-1}\). The other two signed pairs give four independently chosen memberships. The change in cyclic length is the weighted cut minus the degree of \(\alpha\). Direct word substitution checked every chosen reducing move, including its inverse on the basis. Signed permutations preserve length. At each terminal word, 12 of the 96 type-II cuts preserve length and 84 increase it. The length-reduction theorem therefore puts the displayed terminal words at the minimum of their automorphism orbits. A primitive element has a representative of length one in that orbit. [Higgins–Lyndon, theorem on p. 254](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/135230/jlms0254.pdf?sequence=1#page=1) · [Length-change formula (iv), p. 255](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/135230/jlms0254.pdf?sequence=1#page=2)

The terminal lengths 35 and 28 and the based slide words agree with E22 for its two inputs. The same graph computation gives lengths 1, 1 and 5 for the E22 generator, disguised primitive and coprime-exponent nonprimitive controls. The new middle path has terminal length 41. The receipt contains all three based words, both projections, each cyclic stage and the full ordered cut-length lists. [E22 receipt](../../numerics/m2c_rim/whitehead.json) · [E23 receipt](../../numerics/m2c_rim/short_paths.json)

The slide has common exponent vector \((1,0,0)\) on the three meridians. A one-hit disk clearing both surviving dots would give the requisite peripheral word in each quotient. In the full exterior, cutting along that disk gives a complementary free factor, with one free meridian letter contributed by gluing the faces back. A knot crossing once reads a single positive meridian letter multiplied by an element of the complementary factor, which is primitive by a Nielsen change of basis. Together these necessary tests rule out a one-hit disk for the finite set above. The next possible length in this fixed enumeration is five. The result leaves longer paths, other oriented attachments and the unrestricted axis comparison open here. [Disk argument and fixed markings](RETURN_M2C_E22_PRIMITIVITY_20261203.md#from-the-group-test-to-the-scoped-exclusion)

Replay from the repository root.

```sh
python3 -B papers/master-2/numerics/m2c_rim/short_paths.py | cmp - papers/master-2/numerics/m2c_rim/short_paths.json
```
