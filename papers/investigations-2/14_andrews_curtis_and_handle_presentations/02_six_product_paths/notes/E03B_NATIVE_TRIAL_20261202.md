# SP4-ACS-E03b · Replay of the frozen native tag-168 proposal

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance in checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The selected lead was `gpt-6.2-astra`/ultra and the requested executor configuration was `gpt-6.2-sol`/ultra. The runtime identifies Codex in the GPT-6 family. The served variant, effort and tier are unavailable. This fixed E packet uses the [B02 request](../research-progress/handoffs/REQUEST_E03B_AND_CERT_E05_20261202.md), read at SHA-256 `6c6b9c41c58e665f7c61603cdfddba169f364ae19055fa1d03def1424ada8d0d`, and the [E47 receipt](../../../05_certificates/numerics/e47_realized_partners_receipt.json), verified at SHA-256 `969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6`.

The prescribed terminal equation for the returning slot \(A\) fails first, with oriented cyclic length \(516\) against \(26\). The partner equation also fails, with oriented cyclic length \(841\) against \(45\). Both comparisons allow arbitrary independent terminal conjugators. This rules out the frozen tuple on tag 168. The other conjugator choices remain open.

## Based replay

The native zero-based order is \((U,H)\) to \((V,H)\). The literal words are the two `middle` pairs of the selected E47 mount, with uppercase letters denoting inverses in \(F(x,y)\).

| Word | Based representative |
| --- | --- |
| \(U\) | `xYYYxYYYxYXyxYYYXyxyXyyyXyyyXYxYYYxyXyyyXyyyX` |
| \(H\) | `yyyXYYYxYYxYYYxYXYxyyyXyyXyyyxYYYYXyyyxYYY` |
| \(V\) | `XyyyxYXYYYxyyyyXYYYxYYxYYYXyxyXyyyXyyXyyyxYYY` |

The returning slot \(A\) is native 1 and its partner \(B\) is native 0. The native arm fit sends \(x\) to \(y\). The conjugator \(y\) in this trial is already in the fitted basis. In that basis, start from \((B_0,A_0)=(U,H)\) and use the chronological updates \(A_+,B_-,A_+,B_-,A_+,B_-\). The following recurrence specifies all seven based states, including the word carried through each update. In it \(\operatorname{red}\) is free reduction, and \(j=0,1,2\).

$$
\begin{aligned}
A_{2j+1}&=\operatorname{red}(A_{2j}B_{2j}),&
B_{2j+1}&=B_{2j},\\
A_{2j+2}&=A_{2j+1},&
B_{2j+2}&=\operatorname{red}(B_{2j+1}yA_{2j+1}^{-1}y^{-1}).
\end{aligned}
$$

| Step | Native update | Freely reduced lengths \((B,A)\) | Exponent rows \((B,A)\) |
| ---: | --- | --- | --- |
| 0 | Source | \(45,42\) | \((-1,2),(1,-3)\) |
| 1 | \(1+\), conjugator \(1\) | \(45,87\) | \((-1,2),(0,-1)\) |
| 2 | \(0-\), conjugator \(y\) | \(134,87\) | \((-1,3),(0,-1)\) |
| 3 | \(1+\), conjugator \(1\) | \(134,197\) | \((-1,3),(-1,2)\) |
| 4 | \(0-\), conjugator \(y\) | \(325,197\) | \((0,1),(-1,2)\) |
| 5 | \(1+\), conjugator \(1\) | \(325,522\) | \((0,1),(-1,3)\) |
| 6 | \(0-\), conjugator \(y\) | \(841,522\) | \((1,-2),(-1,3)\) |

The signed terminal rows match. The table below gives both oriented conjugacy tests, with inverse pairs removed only from the two ends of the freely reduced words. Conjugate words have cyclically reduced representatives of equal length.

| Equation | Computed based length | Pairs removed | Computed cyclic length | Signed target based length | Pairs removed | Signed target cyclic length |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \(A_6=c_AH^{-1}c_A^{-1}\) | 522 | 3 | 516 | 42 | 8 | 26 |
| \(B_6=c_BV^{-1}c_B^{-1}\) | 841 | 0 | 841 | 45 | 0 | 45 |

Both inverse products preserve the same multiplier slot and use the original conjugator and opposite sign. The reverse native itinerary starts at the computed endpoint and uses \(0+,1-,0+,1-,0+,1-\) with conjugators \(y,1,y,1,y,1\). Direct free reduction along it reproduces each previous based state and ends at \((U,H)\).

## Reproduction of the word check

This short replay verifies the table and restores every state by exact equality of reduced representatives.

```python
import re

U = "xYYYxYYYxYXyxYYYXyxyXyyyXyyyXYxYYYxyXyyyXyyyX"
H = "yyyXYYYxYYxYYYxYXYxyyyXyyXyyyxYYYYXyyyxYYY"
V = "XyyyxYXYYYxyyyyXYYYxYYxYYYXyxyXyyyXyyXyyyxYYY"
cancelling_pair = re.compile(r"xX|Xx|yY|Yy")


def inverse(word):
    return word[::-1].swapcase()


def reduce(word):
    while True:
        shorter = cancelling_pair.sub("", word)
        if shorter == word:
            return word
        word = shorter


def cyclic_data(word):
    reduced = reduce(word)
    core = reduced
    while len(core) > 1 and core[0] == inverse(core[-1]):
        core = core[1:-1]
    return len(reduced), (len(reduced) - len(core)) // 2, len(core)


def exponent_row(word):
    return tuple(word.count(g) - word.count(g.upper()) for g in "xy")


def update(pair, slot, sign, conjugator):
    other = pair[1 - slot]
    signed = other if sign == 1 else inverse(other)
    result = list(pair)
    result[slot] = reduce(result[slot] + conjugator + signed + inverse(conjugator))
    return tuple(result)


moves = [(1, 1, ""), (0, -1, "y")] * 3
states = [(U, H)]
for move in moves:
    states.append(update(states[-1], *move))

assert [tuple(map(len, pair)) for pair in states] == [
    (45, 42), (45, 87), (134, 87), (134, 197),
    (325, 197), (325, 522), (841, 522),
]
assert [tuple(map(exponent_row, pair)) for pair in states] == [
    ((-1, 2), (1, -3)), ((-1, 2), (0, -1)), ((-1, 3), (0, -1)),
    ((-1, 3), (-1, 2)), ((0, 1), (-1, 2)), ((0, 1), (-1, 3)),
    ((1, -2), (-1, 3)),
]

B, A = states[-1]
assert cyclic_data(A) == (522, 3, 516)
assert cyclic_data(inverse(H)) == (42, 8, 26)
assert cyclic_data(B) == (841, 0, 841)
assert cyclic_data(inverse(V)) == (45, 0, 45)

pair = states[-1]
for index in range(5, -1, -1):
    slot, sign, conjugator = moves[index]
    pair = update(pair, slot, -sign, conjugator)
    assert pair == states[index]
```
