# SP4-M2C E94 · Paired knot peripherals and fourth-station filling coverage

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, checkout `2bf2fe8f26d5a1c6f4f59510c01b0749fbb32194`. The fixed E request specifies Sol 6.2/ultra. Independent serving and realized-effort telemetry are unavailable. The inputs are smooth oriented knot exteriors on the outward minus index-two Miller–Schupp specimen. SHA-256 prefixes are `c723c664c2a3` for the request, `65b82d77c362` for the lead B49 vector file, `1d2c6e108655` for the R16 second vector file, `34b3ea86ee37` for the R16 material evaluations and `466d60279894` for the E93 restored vector file. [E94 request](REQUEST_M2C_E94_E95_PERIPHERAL_20261203.md) · [Lead unit witness](../../numerics/m2c_b49_fourth.json) · [R16 unit witness](../../../../formalization/investigations-2/numerics/M2FC_R16_OTHER_COLORS_20261203.json) · [E93 restored witness](../../numerics/m2c_e93_replay.json)

## Physical readback

Both unit witnesses pass all 16,285 physical relations, including the two independently indexed zero-framed auxiliary hole fillings. The marked presentation digest begins `d3066e93b3f4`. Both used the same oriented, zero-framed knot longitude \(\mu_K^{26}L_{\rm bb}\), with the 14,561-letter signed array of digest `f22bad839996`. The E93 restoration passes all 16,283 relations and uses the oriented framed array of digest `c4a42952af16`. The table uses zero-based one-line permutations. [E91 oriented longitude and drilling pair](RETURN_M2C_E91_FOURTH_TWIST_GEOMETRY_20261203.md#the-framed-attaching-longitude-and-the-four-peripheral-values) · [E94 exact receipt](../../numerics/m2c_e94_peripheral.json)

| Source | Seed \((h,x,y)\) | Lift digest prefix | Knot \((\mu_K,\lambda_K)\) | Drilling \((\mu_4,\lambda_4)\) |
| --- | --- | --- | --- | --- |
| B49 unit, lead | \((1,0,4)\) | `8fa6d878e213` | `01342`, `01342` | `24103`, `32041` |
| B49 unit, R16 | \((1,4,0)\) | `7c998458deb1` | `01342`, `01234` | `32410`, `43102` |
| B43 restoration, E93 | \((1,0,4)\) | `268c4d488819` | `01342`, `01423` | `01234`, `02143` |

The R16 unit longitude entry corrects the value anticipated in the request. R16's `positive_test` agrees with `01234`. The `01423` read on the same vector belongs to `negative_signed_control`, where the movie has failed relations and the two hole colors have nonidentity ranks 27 and 38. [R16 signed material receipt](../../../../formalization/investigations-2/numerics/M2FC_R16_MATERIAL_20261203.json)

## Product and filling spectra

In order lead then R16, the five images of \(g_1,g_2,g_6,g_8,g_{32}\) generate all 3,600 elements of \(A_5\times A_5\) by exact closure under coordinatewise right multiplication. The knot torus has image \(C_3\times C_3\) of order nine. With \(h=(2\ 3\ 4)\), its pair of generators is \(\mu_K\mapsto(h,h)\), \(\lambda_K\mapsto(h,1)\). In meridian-longitude coordinates its kernel is \(3\mathbb Z\oplus3\mathbb Z\), since \((p,q)\) has exponents \((p+q,p)\) modulo three. In particular every primitive knot-torus slope is detected by the product. [E94 closure and torus receipt](../../numerics/m2c_e94_peripheral.json)

On the common drilled piece, let \(W=(32041,43102)\) be the joint image of \(\lambda_4\), of order five. The joint image of \(\mu_4\) is \(W^{-1}\). The product therefore extends over a primitive drilling slope \(p\mu_4+q\lambda_4\) exactly when \(q\equiv p\pmod5\). The image remains all of \(A_5\times A_5\), since it was already generated on the common drilled piece. The restriction to the marked knot torus travels with that piece. The explicit station-four shear gives the integer twists in the original ambient three-manifold, and the product detects every \(n\equiv1\pmod5\) among them. [E91 signed collar and filling proof](RETURN_M2C_E91_FOURTH_TWIST_GEOMETRY_20261203.md#the-actual-disk-collar-and-orientation)

The E93 restored restriction sends \((\mu_4,\lambda_4)\) to \((1,(1\ 2)(3\ 4))\) and extends precisely for \(q\equiv0\pmod2\), giving every even integer twist. It is onto \(A_5\) and its framed knot longitude is \(h^{-1}\). The union of the recorded restrictions is now \(n\equiv0\pmod2\), \(n\equiv0\pmod3\), or \(n\equiv0,1\pmod5\). This covers 24 residues modulo 30 and leaves \(7,13,17,19,23,29\) outside the union. The covered integer placements exclude a meridian disk and a singleton on the original \(y\)-belt. Other representations and the geometric test on the six outstanding residues remain open here. [E91 earlier restored restrictions and belt implication](RETURN_M2C_E91_FOURTH_TWIST_GEOMETRY_20261203.md#four-spectators-both-reverse-handles-and-the-original-belt)

Reproduce the receipt with `python3 -B papers/master-2/numerics/m2c_e94_peripheral.py` from the repository root.
