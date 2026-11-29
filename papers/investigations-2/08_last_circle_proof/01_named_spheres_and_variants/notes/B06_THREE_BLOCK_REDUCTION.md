# A common partner for the native and K3 presentations

29 November 2026, for Edward B. Baker III with OpenAI Codex assistance. Serving lead settings unavailable. Base fe5ddadc2805; signed source and E23 suffix as in the [issued construction](../research-progress/handoffs/REQUEST_E08_PATCHED_WORD_20261129.md). This is a fixed-generator rank-two reduction for specified first and last held relators. The named sphere carries the two coordinate framings. The presentation question here concerns its unmarked boundary.

In F=F(x,y), let a=x⁻¹yx, b=y, r=a²b⁻³, h=a³b⁻⁴. Use the actual symmetric source (r,s) with s=YxxyXXX, and the endpoint (h,t), where t=(XYxxY)⁻¹; invert the second relator before the [known K3 suffix](../../../05_certificates/notes/E23_K3_POSITIVE_CONTROL_20261129.md). Write N_r,N_h for the normal closures. In a block keeping r, the partners s,w at its ends represent the same signed conjugacy class in F/N_r exactly when the block exists. Necessity follows move by move. For sufficiency choose a whisker and sign so that the difference is in N_r, express that difference as a finite product of conjugates of r and its inverse, and right-multiply by each in succession. Conjugate or invert the held based relator to supply the factor and restore it each time. This proof supplies finite elementary moves whenever the normal products are supplied.

Set c=h b r⁻¹ b⁻¹. Exact free cancellation gives c=ab⁻¹ and rb=c(bcb⁻¹). Therefore
\[
 v=h(bhb^{-1}),\qquad z=r^{-1}(br^{-1}b^{-1})(b^2r^{-1}b^{-2}),
\]
satisfy the following four identities.

| Element | In F/N_r | In F/N_h |
| --- | --- | --- |
| v | y | 1 |
| z | 1 | y |

In particular N_r N_h is precisely the normal closure of y: killing r,h kills y, and both already lie in that normal closure. In the common quotient only the original stable letter x remains.

For a word f and q in F, denote by f(x,q) substitution of q for y. Let g be any word, and put
\[
 w_g=(sx)(x,v)\,(g t g^{-1}x)(x,z)\,x^{-1}.
\]
Both parenthesized factors before substitution have x-exponent zero. Hence w_g=s in F/N_r and w_g=gtg⁻¹ in F/N_h. For g=1 the formula is
\[
 w_1=(v^{-1}x^2v x^{-2})(z x^{-2}z x^2)x^{-1}.
\]
These are common *partners* with constructive outer blocks. A middle block tracking that partner must still change r to h.

**Criterion.** There is a three-block route with successive held words r, an arbitrary word, and h, in the fixed generators up to signed relator conjugacy and interchange, if and only if there are g in F and d in N_r∩N_h such that r and h are conjugate in F modulo the normal closure of w_g d.

Indeed, orient the middle partner to have x-exponent −1 (the native outer partner s has that exponent). Conjugate it to agree with s modulo N_r; its image modulo N_h then has the form g t g⁻¹, since t also has x-exponent −1. Choices of a conjugate representative do not affect the normal closure of the middle word. With g fixed the whole set of common lifts is exactly w_g(N_r∩N_h). In the middle quotient the images of r,h both have abelianization −[y], of infinite order because the sole middle word has x-exponent −1. Thus sign inversion cannot identify r with h⁻¹ there. Conversely the one-block criterion constructs the three blocks from these three comparisons, restoring the based held words at the switches. An identity block can be inserted when needed. The named relative-basis problem is more general: this criterion fixes the endpoint identification of the original generators, as does the supplied K3 suffix. A positive instance here would suffice.

The intersection contains every commutator [n_r,n_h] with n_i in N_i. Multiplying w_1 by such a word preserves both outer equations. The exact existence statement also allows other elements of the intersection and relative conjugators g. A finite witness against a particular w cannot decide the full criterion. Source, terminal marking, smooth inference and independent evidence are recorded in the [register](../research-progress/REGISTER.md).
