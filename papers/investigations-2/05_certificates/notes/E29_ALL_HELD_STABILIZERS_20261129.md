# CERT-E29 · Outer stabilizers of the 31 E26 held classes

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. This bounded E execution inherited the lead's configuration. Exact serving model and reasoning effort are unavailable. Base `7088ed5d4a402e6cf0147008546d658dbb0c2367` with the E26 receipt of SHA-256 `34456da95a897461b049bd19ec5d20e507bac4774095cada705277caf171e436` and the E28 class-two witness. [E26 receipt](../numerics/e26_held_join_receipt.json) · [E28 proof](../reviews/E28_HELD_CLASS_TWO_REPLAY_20261129.md) · [E29 checker](../numerics/e29_held_stabilizers.py)

**Finite check with exact stabilizer bound.** All 31 signed cyclic held classes in E26 have trivial stabilizer in \(\operatorname{Out}(F_2)\). The checker reevaluated the 318 permutation witnesses and used the E28 class-two witness for the last triple. Hence all 319 designated held joins are excluded even with arbitrary free-basis changes whose composite preserves the designated held class. The unrestricted native \(P_1\)-to-AK(3) equivalence remains open. [E26 search scope](E26_HIGHER_HELD_JOINS_20261129.md)

## Normalization and complete bound

Here `X` and `Y` denote inverses of `x` and `y`. For each held word \(h\) with exponent row \((a,b)\), the checker normalizes the row to \((0,1)\) by Nielsen operations. For \(a\ne0\), write \(b=qa+r\) with \(|r|<|a|\). Apply \(x\mapsto xy^{-q}\), \(y\mapsto y\), then swap the generators. This takes \((a,b)\) to \((r,a)\). The final nonzero entry is \(1\) or \(-1\) for each of the 31 words, and a final \(y\)-inversion makes it \(1\) when required. The checker verifies each lift by exact two-sided inversion on the free generators and by the exponent row of the substituted word. The least signed cyclic representative of that word can have exponent row \((0,-1)\) when the canonical choice inverts it.

After normalization a signed-class stabilizer has matrix rows \((\varepsilon,k),(0,\delta)\) with \(\varepsilon,\delta\in\{1,-1\}\) and \(k\in\mathbb Z\). Use the lift \(x\mapsto x^\varepsilon y^k\), \(y\mapsto y^\delta\). Nielsen's rank-two kernel theorem identifies other lifts of the same matrix up to an inner automorphism, which acts trivially on cyclic conjugacy classes. [The theorem used in E19](E19_TWO_ENDED_BASIS_20261129.md#exact-orbit-key)

Let \(L_x\) be the number of \(x\)-letters in the normalized cyclic word, with both signs counted, and let \(L_y\) be the corresponding number of \(y\)-letters. Between consecutive \(x\)-letters of signs \(s,s'\), a gap \(y^r\) has exponent \(\delta r+k(s+s')/2\) after substitution. All opposite-sign gaps in the cyclically reduced input have \(r\ne0\). They retain a nonzero exponent. A gap that vanishes between equal signs still leaves equally signed \(x\)-letters. Hence no \(x\)-letter can cancel, and any length-preserving lift has exactly \(L_y\) surviving \(y\)-letters. In particular, for any same-sign gap with original exponent \(r\),
\[
 |k|\le |\delta r+ks|+|r|\le L_y+|r|.
\]
Each of the 31 words has a same-sign gap. Choose one of shortest length for each word. The bound is 5 on four words, 7 on 22 words and 9 on five words. The checker compares the signed cyclic class for all 1,876 lifts in these ranges. The only qualifying triple for every word is \((\varepsilon,\delta,k)=(1,1,0)\). Conjugating back by the checked normalization preserves the trivial outer stabilizer.

## Exact input classes and shear bounds

Each normalization column gives the images of the two original generators, in order. The third column gives the representative used for the cyclic gap check.

| Original held class | Normalization | Normalized held class | Shear bound | Partner comparisons |
| --- | --- | --- | ---: | ---: |
| `XXXXXXYxxyyyxYYxxxY` | `x,Y` | `XXXXXXyxxYYYxyyxxxy` | 7 | 1 |
| `XXXXXXyxxxyxYYYYxxy` | `x,Y` | `XXXXXXYxxxYxyyyyxxY` | 7 | 1 |
| `XXXXYxxYYXyyyxxxY` | `x,Y` | `XXXXyxxyyXYYYxxxy` | 7 | 1 |
| `XXXXYxxYxYxyyyXyy` | `Yxx,x` | `XXXyXyXyXXyxYxxYxxYxxYY` | 9 | 1 |
| `XXXXYxxxxYXXyxYxyyy` | `x,y` | `XXXXYxxxxYXXyxYxyyy` | 7 | 1 |
| `XXXXyxYYYxYxyyy` | `Y,x` | `XXXYXYxxxyyyyxY` | 7 | 2 |
| `XXXXyxxxYYYYXyxxy` | `x,Y` | `XXXXYxxxyyyyXYxxY` | 7 | 1 |
| `XXXYYYxyxyyyy` | `Yxx,x` | `XXXXyXXXyxxxYxxYxxY` | 5 | 3 |
| `XXXYYxxxYXyyyxy` | `x,y` | `XXXYYxxxYXyyyxy` | 7 | 2 |
| `XXXYxYYYxyyyyyyXYxy` | `Yxx,x` | `XXXXXXyxyxYxxYxxYXyxY` | 7 | 1 |
| `XXXYxYxxxYXyyyy` | `x,y` | `XXXYxYxxxYXyyyy` | 7 | 2 |
| `XXXYxYxyyyXyxYY` | `Y,x` | `XXXyxyxYYYxxyXY` | 7 | 4 |
| `XXXYxYxyyyxxYXy` | `x,y` | `XXXYxYxyyyxxYXy` | 7 | 4 |
| `XXXYxxYXXYxyyyxxy` | `x,y` | `XXXYxxYXXYxyyyxxy` | 7 | 1 |
| `XXXYxxYYxyyXXyxxy` | `x,y` | `XXXYxxYYxyyXXyxxy` | 7 | 1 |
| `XXXYxxxYXXyxxYXyyxY` | `x,Y` | `XXXYxxxYXyyxYXXyxxY` | 7 | 1 |
| `XXXYxxxYXXyxxxyyyXY` | `x,y` | `XXXYxxxYXXyxxxyyyXY` | 7 | 1 |
| `XXXYxxyXXXyyxYYxxxY` | `x,Y` | `XXXYYXyyxxxyXXYxxxY` | 7 | 1 |
| `XXXYxyyxYY` | `YX,x` | `XXyxyxyXYxY` | 5 | 138 |
| `XXXyXXYxxyxxyxYYY` | `x,Y` | `XXXYXXyxxYxxYxyyy` | 7 | 1 |
| `XXXyXYYxyxYxxyXXy` | `xYXX,YXX` | `XXYYXYXyyxyyxxyxY` | 9 | 1 |
| `XXXyxYYYxxyyyXY` | `Y,x` | `XXXYYxxxyXyyyxY` | 7 | 2 |
| `XXXyxyyxYYYxYXXYxxy` | `x,Y` | `XXXYxYYxyyyxyXXyxxY` | 9 | 1 |
| `XXYYYXyxxy` | `YX,x` | `XXyxYXYxyxy` | 5 | 138 |
| `XXYYxyxyXXYxxyXyy` | `Yxx,x` | `XXXyxxYxxYYXyXXyxYxxYXy` | 9 | 1 |
| `XXYxxYXXyxYYXyxxy` | `x,Y` | `XXYxxyXXyxYYXyxxY` | 7 | 1 |
| `XXYxxyXyxYYYxYXXyxy` | `x,Y` | `XXYxYXXyxxYXYxyyyxy` | 9 | 1 |
| `XXYxyyxYYXyyXYYxy` | `Y,x` | `XXYxxyXXyxYYXyxxY` | 7 | 1 |
| `XXyxYYYXyyyyxYYYxxY` | `yxx,x` | `XXXXyxxxYXyxxyxYXXYxY` | 7 | 1 |
| `XXyxyXyyxYYxYYYxY` | `yxx,x` | `XXYxyxYxxyyXyXY` | 7 | 1 |
| `XXyyyxYxYYYxY` | `yxx,x` | `XXXyxxyxYxYXY` | 5 | 3 |

## Effect on the 319 comparisons

For a designated held relator, multiplication by a conjugate of it or its inverse leaves the other relator unchanged in the quotient by its normal closure. Relator conjugation and inversion preserve the signed conjugacy class of that image. A simultaneous generator change transports the pair to a new held quotient by an isomorphism. If a sequence ends at the original signed held class, its composite generator change belongs to the stabilizer just computed and is inner. The partner's signed conjugacy class in the original held quotient must therefore agree at the two endpoints of any such sequence.

The checker verifies that the 319 triples are distinct. It evaluates each supplied permutation witness in the original basis, checks that the held word is killed, and recomputes the two unequal cycle types. This accounts for 318 triples, including the degree-eight witness added after the E26 first pass. The remaining triple is exactly the one replayed using the class-two base over \(\mathbb F_{29}\). Every witness works in the original basis because there are no non-inner actions to test.

The checker ran in 0.12 seconds with Python 3.10.0 on arm64 macOS. From the repository root run

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e29_held_stabilizers.py
```
