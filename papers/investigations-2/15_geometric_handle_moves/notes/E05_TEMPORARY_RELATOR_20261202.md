# SP4-GHM-E05 · Eliminating a temporary relator with held donors

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. E execution of the [frozen request](../research-progress/handoffs/INITIAL_THEORY_REQUESTS_20261202.md) at repository base `f2025325bd03323e2e1ec3e1657fd425061109bc`. The working-tree request SHA-256 was `60a42b55c5eadf04f3bc2dfff37921150d7edc3b7a8abcd91d82367ebcee0488`. Requested bounded routing was `gpt-6.2-sol`/`ultra`. The helper launch specified gpt-6.2-sol with ultra effort. Codex identifies the GPT-6 family, and the actual serving variant, effort and tier were unavailable. The [ACP D05 area comparison](../../14_andrews_curtis_and_handle_presentations/reviews/D05_HELD_RELATOR_AND_FAMILY_20261202.md) used below had SHA-256 `1a4ee6877cd3e8a795018fe23e7ad9bb4de5d89f4ae7d905e1f26010bdd76f38`.

A temporary relator assembled from held donors admits an ordinary expansion preserving each ordered permanent checkpoint in the fixed free basis. Its use can compress the recorded product count. Changing a donor can defeat even a single checkpoint of this expansion, as shown by a completed history of a balanced presentation of the trivial group. A triangular dependency order gives a sufficient condition for carrying donor information through such changes.

## Fixed basis and elementary moves

Let $F=F(X)$ on a fixed finite ordered basis $X$, with words evaluated as freely reduced elements. Write ${}^{c}W=cWc^{-1}$ and let $|c|$ count reduced basis letters. The permanent relators form an ordered tuple, with distinct slot labels even if their words agree. The ordinary elementary operations are right multiplication $R_i\leftarrow R_i R_j$, $i\ne j$, inversion in one slot, and conjugation in one slot by a signed basis letter. This fixes each generator and the order of the slots. The theorem applies to an arbitrary tuple. In particular it applies to a balanced presentation with trivial quotient. These conventions agree with AC1–AC3 in the inspected arXiv v2, §2. [Shehper et al.](https://arxiv.org/html/2408.15332v2#S2)

For $\epsilon\in\{1,-1\}$, one may replace $R_i$ by $R_i\,{}^c(R_j^{\epsilon})$, restoring $R_j$ literally. Invert $R_j$ if $\epsilon=-1$, conjugate it by $c$, multiply on the right in slot $i$, undo the conjugation, and undo the inversion. If $c=c_1\cdots c_k$, the first conjugation is performed letter by letter starting with $c_k$, and the undo starts with $c_1^{-1}$. The expansion uses one product and at most

$$
1+2|c|+2\mathbf 1_{\epsilon=-1}
$$

ordinary elementary moves in total. For the reverse update use the same $c$ and sign $-\epsilon$. A signed left product with fixed multiplier $T$ can also be written $TR_i=R_i(R_i^{-1}TR_i)$ using the word in slot $i$ before the update. Product cost below charges only right multiplications and makes inversions, conjugations and free reductions free.

## Held-donor elimination with a sharp product bound

Choose a collection $D$ of permanent donor slots and put $H_j=R_j$ at the beginning for $j\in D$. For a finite history assume all of the following.

1. Throughout the lifetime of one extra slot $A$, each $j\in D$ remains an individual signed conjugate of $H_j$. A ledger records $R_j={}^{b_j}(H_j^{\delta_j})$, with $\delta_j=\pm1$, wherever a donor is read or used in an expansion. Inversions and individual rebasings give this ledger directly. In particular, literal holding gives $b_j=1,\delta_j=1$.
2. The extra slot begins at $1\in F$ and is deleted at $1\in F$, with every permanent label and its based word retained at both of these steps. While present, $A$ can be rebased, inverted, or updated by $A\leftarrow A\,{}^c(R_j^{\epsilon})$ for $j\in D$.
3. An update using the extra slot has the form $R_i\leftarrow R_i\,{}^v(A^{\eta})$, with $i\notin D$. Other permanent updates are ordinary operations, or signed conjugate right products between distinct permanent slots as above, subject to the holding condition. All these hypotheses concern the given based history, including its basis and survivor labels.

Denote by $p$ the number of products into $A$ and by $q$ the number of uses of $A$ as a multiplier. At a use $u$, let $p_{<u}$ and $p_{>u}$ count products into $A$ before and after it. Let $P$ be the number of permanent-to-permanent products in the given history. There is an ordinary ordered AC history with exactly the original based permanent tuple at every original checkpoint and with product cost at most

$$
P+\sum_{u=1}^{q}\min(p_{<u},p_{>u})
\ \leq\ P+q\lfloor p/2\rfloor .
\tag{1}
$$

**Assembly.** Keep an ordered list of factors ${}^{g}(H_j^{\sigma})$ for $A$. The list is initially empty. A product using $R_j={}^{b_j}(H_j^{\delta_j})$ with whisker $c$ and sign $\epsilon$ appends ${}^{c b_j}(H_j^{\epsilon\delta_j})$. A rebase by $z$ left-multiplies all whiskers by $z$. Inversion reverses their order and negates their signs. These rules give literal equality in $F$. A use of $A$ leaves this list unchanged. The list has at most $p_{<u}$ factors at a use. Starting with the empty list at deletion and applying the reversed assembly gives a second list with at most $p_{>u}$ factors. Indeed the reverse of $A\leftarrow A\,{}^c(R_j^{\epsilon})$ uses $-\epsilon$ and the same donor word from the witnessed step. Rebase witnesses at those historical steps convert to $H_j$ before that list is used at an earlier time.

**Use.** In the shorter list, first reverse the order and negate the signs if the use has $\eta=-1$. Then left-multiply each whisker by $v$. This gives the ordered factors ${}^{g}(H_j^{\sigma})$ of ${}^v(A^{\eta})$. At the use, with $R_j={}^{b_j}(H_j^{\delta_j})$, replace each factor by

$$
{}^{g b_j^{-1}}(R_j^{\sigma\delta_j}).
$$

Perform its elementary expansion and restore $R_j$ before the next factor. Distinct source and target slots are available since $i\notin D$. Replay every move on permanent slots and omit moves with only $A$ as target, including its insertion and deletion. Induction over checkpoints gives literal equality of the projected permanent tuple. For each replacement factor the elementary bound is $1+2|g b_j^{-1}|+2\mathbf1_{\sigma\delta_j=-1}$, with the original permanent moves charged separately. Thus (1) is a product bound independent of whisker lengths, and the chosen whiskers also give a bound in elementary moves. Reversing the projected ledger reverses factor order at each use and changes the factor signs. This gives an ordinary inverse history with the same product bound.

For a prefix with no terminal condition on $A$, the forward lists still give $P+\sum_u p_{<u}$. The stronger bound (1) uses the free-group identity at deletion. The product bound is sharp with donors held. In $F(x,y)$ begin at the ordered permanent tuple $(x,y)$, assemble $A=x^m$ in $m$ products with $x$, multiply the $y$ slot by $A$ exactly $q$ times, and remove the $m$ copies from $A$. The endpoint is $(x,yx^{mq})$. In any ordinary path holding the first slot in the signed conjugacy class of $x$, a product in the second slot changes its $x$-exponent by at most one, conjugation preserves it, and inversion preserves its absolute value. The projected comparison therefore costs exactly $mq$ products for $m,q\geq1$, attaining (1) with $p=2m$. For example $m=q=4$ uses twelve products with the extra slot and needs sixteen with the donor held, even when the extra-slot assembly and clearing are counted.

## Annular area with held donors

For a fixed donor list $H=(H_j)_{j\in D}$, define $\operatorname{Area}_H(W)$ to be the least factor count in a product of signed conjugates of these words equal to $W\in F$. Use $\infty$ outside their normal closure and zero for the empty product. In one moving slot $U$, with multiplication only by held donors, the minimum number of products to reach $V$ with free rebasings and inversions is

$$
d_H(U,V)=\min_{a\in F,\,\epsilon=\pm1}\operatorname{Area}_H\big(U^{-1}{}^{a}(V^\epsilon)\big)
       =\min_{\epsilon=\pm1}\operatorname{Ann}_{\langle X\mid H\rangle}(U,V^\epsilon).
\tag{2}
$$

For the first equality, a factorization on the right gives the successive products from $U$, followed by the prescribed inverse rebase and, if needed, inversion. Conversely, after $k$ products the moving slot can be written ${}^{c}((UP)^\tau)$ with $P$ having at most $k$ signed donor factors and $\tau=\pm1$. If $\tau=1$ append the next multiplier after conjugating it by $c^{-1}$. If $\tau=-1$ and this conjugated multiplier is $T$, use $(UP)^{-1}T=(U(U^{-1}T^{-1}U)P)^{-1}$ and prepend $U^{-1}T^{-1}U$ to $P$. Inversion and rebasing preserve the claimed form. This proves the requisite factorization at $V$. The usual annular area minimizes disc area of ${}^{\gamma}U(V^\epsilon)^{-1}$ over quotient conjugators. Set $\gamma=a^{-1}$ and use invariance of disc area under inversion and conjugation to recover (2). Area is counted in defining-relator faces in the finite presentation by $H$. [ACP D05](../../14_andrews_curtis_and_handle_presentations/reviews/D05_HELD_RELATOR_AND_FAMILY_20261202.md#the-exact-cost-formula) · [Gillis–Riley, 30 November 2026 First View, §§2.2–2.3](https://www.cambridge.org/core/journals/journal-of-the-australian-mathematical-society/article/distinguishing-filling-invariants-associated-to-conjugacy-in-groups/448770E6B91483AAB11BF5AB2D73DBE8)

An individual use with its literal multiplier $W={}^v(A^\eta)$ costs exactly $\operatorname{Area}_H(W)$ if the recipient is updated solely by right multiplications using those donors, held up to signed conjugacy. If rebasing and inversion of the recipient are free, the checkpoint cost is $d_H(R_i,R_iW)\leq\operatorname{Area}_H(W)$. The staged lists in (1) supply explicit area certificates. Choosing a minimum-area factorization at each use would give the possibly smaller bound $P+sum_uoperatorname{Area}_H(A_u)$, where $A_u$ is the temporary word at use $u$. Formula (2) concerns the fixed donor presentation for its block, so its lower bounds require the corresponding holding condition. In particular the sharp example concerns the cost with the first slot held.

## When a donor changes

For an arbitrary history a local sufficient condition at a use with target $i$ is that the multiplier $W$ have a supplied factorization over the **current** permanent slots other than $i$. The elementary expansion then applies. Membership in their normal closure is necessary as well if the recipient update uses only right products (its literal final difference is $W$). With rebasing and inversion of the recipient allowed, the exact test for this one block is finiteness of the signed annular area (2), now over the other current permanent words. This local test can be used even if the historical donor slot has changed, provided its needed factors can be expressed at use time.

There is a completed counterexample to checkpoint-by-checkpoint elimination without such a condition. In $F(x,y)$, label the permanent slots $D,R$ and the extra slot $A$. Each row after birth gives the output of one signed product. Step 4 records the whisker for its right product.

| Step | $(D,R,A)$ | Update |
| --- | --- | --- |
| Birth | $(x,y,1)$ | insert $A=1$ |
| 1 | $(x,y,x)$ | $A\leftarrow A D$ |
| 2 | $(xy,y,x)$ | $D\leftarrow D R$ |
| 3 | $(xy,yx,x)$ | $R\leftarrow R A$ |
| 4 | $(y,yx,x)$ | $D\leftarrow D\,{}^{(xy)^{-1}}(A^{-1})=x^{-1}D$ |
| 5 | $(y,yx,y^{-1})$ | $A\leftarrow A R^{-1}$ |
| 6 | $(y,yx,1)$ | $A\leftarrow A D$ |
| Death | $(y,yx)$ | delete $A=1$ |

At step 3, send $x\mapsto1, y\mapsto-1$ in the additive group $\mathbb Z$. The current donor $xy$ maps to zero and the saved multiplier $x$ maps to one. The recipient $y$ maps to $-1$ and $yx$ to zero, so even signed conjugacy in the current donor quotient fails. Both live words at the resulting checkpoint $(xy,yx)$ lie in the kernel of the displayed nontrivial homomorphism. The initial live tuple $(x,y)$ normally generates $F$, and every ordinary AC move preserves normal closure. Thus even an ordinary expansion allowed to change both slots cannot visit that exact checkpoint from the start. The endpoints themselves are ordinarily equivalent by $(x,y)\to(x,yx)\to(y^{-1},yx)\to(y,yx)$, where the second product multiplies the first slot by $(yx)^{-1}$. This example isolates loss of the current-donor expansion and, more strongly, loss of an entire projected checkpoint. All augmented states still normally generate $F$.

## Triangular donor changes

Allow finitely many auxiliary slots with $1$-births and $1$-deaths, alongside the permanently labelled slots. Fix a total order on all labels, retaining the same order whenever a label is present. Assume every product, including every product between permanent slots, uses a source strictly earlier than its target in that order. Individual inversions and rebasings are arbitrary. Keep for each live auxiliary an ordered list of signed conjugates of **current earlier permanent slots**. At birth the list is empty. When a product changes an auxiliary, append the source's list with the prescribed sign and whisker, or one factor if the source is permanent. Reversing the signed list and rebasing it handle the other two moves.

For a permanent update $R_j^{\rm new}=R_j^{\rm old}M$, express $M$ as a product of current permanent factors earlier than $j$. Execute this product in the projected tuple, using the one-factor elementary expansion for each factor. In every stored auxiliary list replace occurrences of $R_j^{\rm old}$ by $R_j^{\rm new}M^{-1}$, with the existing sign and whisker applied to the whole expression. The factors of $M$ use earlier slots left unchanged by this update, and any stored list with occurrences of $R_j^{\rm old}$ belongs to an auxiliary later than $j$. Thus all new factors are allowed in that auxiliary's list. A permanent inversion or rebase changes the corresponding signs or whiskers by directly solving for its old word. This establishes the induction at all checkpoints, including removal. The product cost is bounded by the sum of the expanded lengths of $M$ at the permanent updates. For a stored list of length $L$ with $n_j$ occurrences of the old slot $j$, a product update contributes at most $n_j\,|M|_{\mathrm{fac}}$ new factors, where $|M|_{\mathrm{fac}}$ is the displayed factor count. These finite recursions give a bound from the actual ledger. This extension loses the simple bound (1), since a permanent update can lengthen already stored lists. The counterexample has the cycle $D\to A\to R\to D$ in its product dependencies and admits no such order.

## Application scope

The algebra speaks to a given projection of a smooth handle movie. GST §7 identifies a dual framed slide with a conjugate relator product in its free group, and §9 identifies the split Hopf addition in the dual presentation with an extra trivial relator. For a geometric application here one needs the actual signed based words, a common marked free basis, and the identification of the ordered surviving slots. A geometric death needs its attaching/belt intersection and the maps transporting the other attachments through the cancellation. A mixed death that deletes an original slot requires such a comparison before either theorem can be applied. The algebra supplies an ordered relator ledger. Incidence, framing and collar identifications require their own geometric certificates. [GST, §§7 and 9](https://msp.org/gt/2010/14-4/gt-v14-n4-p13-p.pdf#page=28) · [GHM overview](../research-overview/OVERVIEW.md)
