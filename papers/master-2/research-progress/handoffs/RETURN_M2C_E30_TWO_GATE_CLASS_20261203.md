# M2C E30 · Only one exact-meridian basing uses two spectator turns

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `ef772fc2f015` and its working tree. Runtime identifies the GPT-6 family. Exact serving model and realized effort are unavailable. Keep the original positive E142 joining strip, the oriented smooth regular three-sphere of signed #75, the old marked feet and the specified supported single-axis detours. The three-dot exterior basis is \((u,a,q)=(x_{19},x_{29},x_4)\). Here \(q\) is the actual generator at the outgoing dart `4.2`. The earlier rim mark on `77.2` represents \(qaqa^{-1}q^{-1}\). [R30 and E30](../02_PROGRESS.md#r30--are-two-spectator-turns-minimal-over-all-exact-meridian-choices--before-classification) · [E21 full dotted presentation](RETURN_M2C_E21_THREE_DOTS_20261203.md)

The minimum is **two supported spectator turns** among the exact-meridian basings with the required retraction. Only \(b=b_*L\) attains this minimum as a based word. Its two turns are one positive \(U_0\) turn and one negative \(R\) turn. The scope is the original oriented slide and the specified detour class.

## Both spectator axes are necessary

In the full dotted group, the comparison word is \(M b L b^{-1}\), with \(M,L\) the attachments at the E21 basings before `70.0` and `141.1`. The old positive trefoil turn is on the moving attachment, which has been forgotten for this read. Without inserted gates its band comparison gives \(b=1\) and the word \(ML\). Every allowed gate contributes a conjugate of \(a^{\pm1}\) or \(q^{\pm1}\) according to the actual axis pierced by the supported meridional disk. Filling that axis kills the factor for every whisker. Thus if all gates use the same axis, filling that axis gives the corresponding projection of the original positive E142 word. [E21 marked attachment words](../../numerics/m2c_rim/three_dots.json) · [E25 supported disk products](RETURN_M2C_E25_SPECTATOR_BAND_20261203.md#separated-disks-give-both-rails)

Independently deleting the indicated letters in \(ML\) and cyclically reducing gives the following results. Uppercase letters denote inverses.

| Filled spectator | Retained dots | Cyclic word of the old positive slide | Cyclic length |
| --- | --- | --- | --- |
| \(U_0\) | \(U_1,R\) | `QUququQ` | 7 |
| \(R\) | \(U_0,U_1\) | `aUaUAuAuu` | 9 |

An exact-meridian solution projects to a conjugate of the positive \(u\) in both groups. The lengths in the table exceed its cyclic length one, so each family must use a detour whose meridional disk pierces \(U_0\) and a detour whose meridional disk pierces \(R\). This conclusion uses the axis of the meridional disk even when the whisker winds around the other spectator. It supplies a lower bound of two in the stated single-axis model. [Earlier \(U_0\) control](RETURN_M2C_E20_OLD_DOT_20261203.md)

## Exact basings with two turns

Use the E24 classification \(b=M^j b_*L^k\), with \(b_*=u^{-1}qaq^{-1}aq^{-1}\), and integers \(j,k\). The \(u\)-exponents of \(M,b_*,L\) are \(0,-1,1\). Every conjugated spectator meridian has \(u\)-height zero, hence \(k=1\). In the \((a,q)\) coordinates the resulting exponent vector is \((j+1,-1)\). With exactly one turn about each axis, the \(q\) turn is negative and \(j+1\) must be \(+1\) or \(-1\). This leaves \(j=0\) with a positive \(a\) turn and \(j=-2\) with a negative \(a\) turn. [E24 exact family](RETURN_M2C_E24_EXACT_MERIDIAN_20261203.md#returning-to-the-physical-basings)

For \(j=-2\), direct free reduction of \(M^{-2}b_*L\) gives the following word of length 88. It is cyclically reduced.

~~~text
qqAQUqaQQUqaQQUqaQaqAQuqaQAqAQuqAqAQuqqAQUqaQQUqaQQUqaQaqAQuqaQAqAQuqAQUqaQaqAQuqaQAqAQu
~~~

If this were the product of a conjugate of \(a^{-1}\) and a conjugate of \(q^{-1}\), their axes in the Cayley tree would be disjoint. Intersecting axes give a displacement at a common vertex of at most two. For disjoint axes let \(h\) label the bridge from the first to the second. At the first endpoint the cyclic product is `A` \(h\) `Q` \(h^{-1}\). The bridge leaves each axis at its endpoint, and the resulting spelling is cyclically reduced. Its length is \(2+2|h|\), giving \(|h|=43\). A product with the opposite order has the same cyclic class, since transposing the two factors conjugates their product. Thus all tests start at occurrences of `A`, and compare the middle letter for `Q` and the 43-letter tail for the inverse bridge. [Cayley-axis cut argument](RETURN_M2C_E24_EXACT_MERIDIAN_20261203.md#all-cyclic-cuts)

| Starting position of `A` | Middle letter | First failing tail position, expected and actual |
| ---: | --- | --- |
| 3 | `U` | Middle letter fails |
| 21 | `q` | Middle letter fails |
| 27 | `Q` | 1, `a` and `U` |
| 29 | `q` | Middle letter fails |
| 33 | `q` | Middle letter fails |
| 35 | `Q` | 1, `a` and `u` |
| 40 | `A` | Middle letter fails |
| 58 | `Q` | 1, `q` and `U` |
| 64 | `q` | Middle letter fails |
| 66 | `Q` | 1, `a` and `u` |
| 70 | `Q` | 2, `Q` and `q` |
| 78 | `q` | Middle letter fails |
| 84 | `A` | Middle letter fails |
| 86 | `U` | Middle letter fails |

All 14 cuts fail. This excludes two turns for \(j=-2\) even with arbitrary whiskers in the full three-generator group.

## The attained signed pair

For \(j=0\) the two R26 whiskers are `UqaQQUqaQ` and `UqaQa`, in that order. Denote these words by \(s_1,s_2\). Direct substitution in the E21 based words verifies

\[
b_*L=(s_1 a s_1^{-1})(s_2 q^{-1}s_2^{-1}).
\]

The freely reduced word on either side is `UqaQQUqaQaqAQuqaQAqAQu`. The positive old-dot and negative rim normal disks can occupy separate preturn intervals of the same joining strip. They use the E25 thin whisker and width products, with the fixed feet and signed positive E142 winding. Removing both dots makes the two normal disks clear and permits the prescribed framed retraction. This is an attainment for the R26 representative of the sole based word, with room for choices of embedded whiskers. The classification applies to exact meridian conjugacy, with zero forward \(U_1\)-height, for the fixed slide and this kind of supported detour. The existence and intersection counts of a one-hit disk in the three-dot placement remain geometric questions. [R26 minimum-factor receipt](../../numerics/m2c_rim/exact_band.json) · [Deleted-axis retraction](RETURN_M2C_E25_SPECTATOR_BAND_20261203.md#two-distinct-inverse-comparisons)

The signed exponents, deletions, two-factor equality and all cyclic-cut entries were replayed by integer-word reduction using E21 SHA-256 prefix `35c2c0e3a0d2` and R26 prefix `8a1701c59370`.
