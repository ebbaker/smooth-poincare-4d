# CERT E61 · Connected-cover census for native tag 182

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra. Bounded routing gpt-6.2-sol/ultra. The actual serving variant, reasoning effort and service tier are unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the native E47 mount. That receipt's SHA-256 is `969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6`. [Frozen request](REQUEST_CERT_E61_CONNECTED_COVERS_20261202.md) · [E47 mount and scope](RETURN_CERT_E47_REALIZED_PARTNERS_20261202.md) · [Code](../../numerics/e61_connected_covers.py) · [Receipt](../../numerics/e61_connected_covers_receipt.json)

**The complete degree-two through degree-seven censuses give no separation.** For the actual native mount 182, every assignment with $H=1$ gives the same cycle type on $U$ and $V$. The weighted histograms also agree for all homomorphisms, all transitive homomorphisms, and each transitive stratum split by whether the image lies in $A_d$. The arbitrary partial automorphism comparison for this mount remains open.

## Exact input and comparison

The E47 ledgers start at literal $P_1$ and literal $P_4$ and end respectively at $(H,U)$ and $(H,V)$. The named slot is zero. The source basis is $(\mathtt{YxYYY},\mathtt{yyyX})$, with inverse $(\mathtt{YYXYXYX},\mathtt{YX})$. The frozen schedule is $(0,+),(1,-),(0,-),(1,+)$. The target order is swapped and its second slot is inverted before the reverse updates.

```text
H  yyyXyyyxYYYYXyxyXyyyyXyxYXYxYYYYxyyyyXYYYxYYY
U  xYYYYxYXyyyyXyyyyXyyyyXyyyxYYYYXyyyyXyxyXYxYYYYxYXYxyyyyXYYYxYYY
V  XyyyyXyxyXYxYYYYXyxyXyyyyXyxYXYxYYYYxyyyyXYYYx
```

Work in $Q_H=F(x,y)/\langle\!\langle H\rangle\!\rangle$. Test the literal words at every hit with $H=1$. As in E57, one representative $x$ with consecutive cycles is used for each partition of $d$, with every $y$ enumerated. The simultaneous-conjugation weight is the size of the conjugacy class of $x$. For each hit the orbit of point zero is computed by repeatedly applying both generator images. This gives the group orbit because the generator permutations have finite order. The action is transitive precisely when the orbit has size $d$. Its image lies in $A_d$ precisely when both generators are even, tested from the parity of $d$ minus the number of cycles. These properties depend only on the image subgroup, which is unchanged when a homomorphism is precomposed by an automorphism of $Q_H$. Conjugation and inversion preserve each cycle type.

## Census

The four strata below count labeled homomorphisms with conjugacy-class weights. The two connected columns on the right partition the transitive column.

| Degree | Normalized generator pairs | All weighted pairs | All $H=1$ | Transitive | Transitive even image | Transitive image contains an odd permutation |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2 | 4 | 4 | 2 | 1 | 0 | 1 |
| 3 | 18 | 36 | 6 | 2 | 2 | 0 |
| 4 | 120 | 576 | 24 | 6 | 0 | 6 |
| 5 | 840 | 14,400 | 240 | 144 | 144 | 0 |
| 6 | 7,920 | 518,400 | 2,160 | 840 | 720 | 120 |
| 7 | 75,600 | 25,401,600 | 15,120 | 720 | 720 | 0 |

The first-action evidence is preserved for every occupied stratum. The sole normalized transitive hit in degree seven is $x=(0\ 1\ 2\ 3\ 4\ 5\ 6)$, $y=1$. Both words evaluate to $x^{-1}$ and the literal $H$ evaluates to the identity. This hit has weight 720 and entirely accounts for the transitive histogram at degree seven. Every other marked comparison also has equal cycle types. Thus there is no first discrepancy to retain.

The main censuses used 84,502 normalized generator pairs and 145 orbit traversals. The degree-three synthetic control $H=x^2$, $U=x$, $V=y$ has a known transitive even-image discrepancy when $x=1$ and $y$ is a three-cycle. Its weighted table was checked against the 36 directly labeled pairs. The literal degree-two action table was also checked against all four labeled pairs. Including controls, the run charged 84,520 normalized visits and 183 orbit traversals. The largest raw word has 64 symbols. The run took about 0.27 seconds and reached no cap.

The open equation is whether an automorphism of this exact $Q_H$ carries the class of $U$ to the class of $V$ or $V^{-1}$. The agreement through degree seven leaves this equation unresolved.

```sh
n=papers/investigations-2/05_certificates/numerics
python3 -B "$n/e61_connected_covers.py" --output /tmp/e61_connected_covers_rebuild.json
```
