# SP4-ACP-E05 · Outer products and return of the first slot

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra, ultra. The requested bounded helper was GPT-6.2 Sol, ultra. This replay inherited the active GPT-6 Codex route. The served variant, effort and tier are unavailable. The base checkout is `25a39d80f080d30d889651fe044e2356d4992442`. Input SHA-256 prefixes are `7c8b0c8bc604` for the [E05 freeze](../research-progress/handoffs/E03_AND_E05_OUTER_PRODUCTS_20261202.md), `b557f9f17816` for the [B02 opening freeze](../research-progress/handoffs/B02_CONTEST_AND_CERT_REQUEST_20261202.md) and `f4b3ac25ad9e` for the [held-distance convention](../manuscript/area.tex). The equations below were derived independently by hand.

**Verdict.** Both outer products give a held-\(H\) path of cost at most two through the signed conjugacy class of the intermediate first-slot value. The signs and conjugators at the two uses of that class are independent. With exactly two first-slot products, the held cost is at most two plus the number of partner products before the first and after the second. The identities apply in any group with the stated move convention.

## Transferring one product

For an arbitrary group \(G\), put \(C_a(g)=aga^{-1}\) and let \([g]_{\pm}\) denote the orbit of \(g\) under conjugation and inversion. Each slot may independently change its representative at zero product cost. A charged move right-multiplies a slot by a signed conjugate of the current element in the other slot. The slot labels and ambient group are fixed. To realize a product while holding \(H\), temporarily put the signed multiplier in its slot, perform the product and restore \(H\).

Let \(h,a,p,H,U,K\in G\) and \(\eta,e,\kappa\in\{1,-1\}\). An update to the first slot with input classes \([H]_{\pm},[U]_{\pm}\) and output class \([K]_{\pm}\) has based representatives satisfying

\[
K=C_p\bigl((C_h(H^\eta)C_a(U^e))^\kappa\bigr).
\]

Conjugating \(K^\kappa\) by \(a^{-1}p^{-1}\) gives \(C_{a^{-1}h}(H^\eta)U^e\). For \(e=1\), conjugate that product by \(U\). For \(e=-1\), invert it. The resulting held-\(H\) product is

\[
U C_{a^{-1}h}(H^{\eta e})
=C_{U^{(1+e)/2}a^{-1}p^{-1}}(K^{\kappa e}).
\tag{1}
\]

The converse follows from the same identity with the two source roles interchanged. Explicitly, if

\[
K=C_p\bigl((C_h(U^e)C_a(H^\eta))^\kappa\bigr),
\]

then

\[
H C_{a^{-1}h}(U^{e\eta})
=C_{H^{(1+\eta)/2}a^{-1}p^{-1}}(K^{\kappa\eta}).
\]

An actual based product \(T\mapsto T C_b(H^d)\) reverses by multiplying on the right by \(C_b(H^{-d})\), with the same conjugator \(b\). Thus on signed conjugacy classes either direction of the held edge costs at most one, including coincident endpoints.

## Solving the return equation

Use (1) for the first update to slot \(A\), and let \(V\) represent the partner class at the last update to \(A\). Allow independent \(r,s,t\in G\) and \(\theta,f,\tau\in\{1,-1\}\) in the last product. The return condition and its solved form are

\[
\begin{aligned}
C_r(K^\theta)C_s(V^f)&=C_t(H^\tau),\\
C_r(K^\theta)&=C_t(H^\tau)C_s(V^{-f}).
\end{aligned}
\tag{2}
\]

Here \(r\) chooses the based signed representative of \(K\) used at the return, \(s\) conjugates the signed partner used in that product, and \(t\) rebases its output to the restored class. Applying the identity from (1) to the solved equation with partner sign \(-f\) gives

\[
V C_{s^{-1}t}(H^{-\tau f})
=C_{V^{(1-f)/2}s^{-1}r}(K^{-\theta f}).
\tag{3}
\]

Define the rebasings and signs by

\[
\begin{aligned}
g_U&=U^{(1+e)/2}a^{-1}p^{-1}, & \sigma_U&=\kappa e,
& b_U&=a^{-1}h, & d_U&=\eta e,\\
g_V&=V^{(1-f)/2}s^{-1}r, & \sigma_V&=-\theta f,
& b_V&=s^{-1}t, & d_V&=-\tau f.
\end{aligned}
\]

The first held product reaches \(P_U=U C_{b_U}(H^{d_U})=C_{g_U}(K^{\sigma_U})\). The held edge in (3) goes from \(V\) to \(P_V=V C_{b_V}(H^{d_V})=C_{g_V}(K^{\sigma_V})\). Set \(q=g_Vg_U^{-1}\) and \(\lambda=\sigma_U\sigma_V\). Then

\[
P_V=C_q(P_U^\lambda).
\]

The full held path multiplies \(U\) by \(C_{b_U}(H^{d_U})\), changes \(P_U\) to \(P_V\) by this free signed rebasing and multiplies \(P_V\) by \(C_{b_V}(H^{-d_V})\) to reach \(V\). In particular, when the two orientations of \(K\) differ, \(\lambda=-1\) gives the required inversion. The formula for \(q\) transports the two arbitrary based representatives even when all their conjugators differ.

The same path yields a two-factor equation in the convention of the area theorem. Write \(J=C_{b_V}(H^{d_V})\). From \(V=C_q(P_U^\lambda)J^{-1}\), conjugate \(V\) by \(q^{-1}\) when \(\lambda=1\). When \(\lambda=-1\), invert \(V\), then conjugate by \(q^{-1}J^{-1}\). In either case,

\[
U^{-1}C_{q^{-1}J^{(\lambda-1)/2}}(V^\lambda)
= C_{b_U}(H^{d_U})C_{q^{-1}b_V}(H^{-\lambda d_V}).
\tag{4}
\]

As a check in the normalized contest, take \(K=H C_a(x^e)\), let \(M=C_p(V)\) be the partner immediately before restoration and write \(K C_d(M^{-e})=C_t(H)\). Equations (1) and (3) reduce to

\[
\begin{aligned}
x C_{a^{-1}}(H^e)&=C_{x^{(1+e)/2}a^{-1}}(K^e),\\
V C_{p^{-1}d^{-1}t}(H^e)&=C_{V^{(1+e)/2}p^{-1}d^{-1}}(K^e).
\end{aligned}
\]

Both multipliers have sign \(e\) for the displayed paths directed toward \([K]_{\pm}\). The multiplier in the last step of the path from \(x\) to \(V\) therefore has sign \(-e\).

## Arbitrary partner blocks around two first-slot products

Consider any path from \((H,X)\) to \((H,Y)\) up to independent signed conjugacy, with exactly two products in slot \(A\). Let \(m,n,\ell\) be the numbers of slot \(B\) products before, between and after those two products. Let \([U]_{\pm}\) and \([V]_{\pm}\) be the partner classes at the two \(A\) products. Between them, each partner update preserves the first-slot class \([K]_{\pm}\). This is the shared class in (1) and (3), regardless of the middle block length or the choices of first-slot representatives. Hence the two \(A\) products supply a replacement path from \([U]_{\pm}\) to \([V]_{\pm}\) with \(H\) held and at most two products.

On the exterior blocks the first-slot class is \([H]_{\pm}\). Any multiplier there has the form

\[
C_b\bigl((C_c(H^\nu))^\delta\bigr)=C_{bc}(H^{\nu\delta}),
\qquad \nu,\delta\in\{1,-1\}.
\]

This lets each exterior block retain its based partner states and free moves while holding the same \(H\) throughout. Concatenating the first exterior block, the two-product replacement and the final exterior block proves

\[
d_H(X,Y)\le m+\ell+2 .
\]

The argument uses exact group identities for unrestricted elements, so it includes arbitrarily long whiskers in a free-group application. In the frozen \(A B B A\) case it yields \(d_H(x,V)\le2\) if that itinerary exists, contradicting the inherited held distance \(d_H(x,V)=6\) for the marked endpoints. The latter input is the \(k=3\) instance of the [held-family theorem](../manuscript/area.tex), with the [D05 replay](D05_HELD_RELATOR_AND_FAMILY_20261202.md). The scope of this review is the outer implication and the two-update bound.
