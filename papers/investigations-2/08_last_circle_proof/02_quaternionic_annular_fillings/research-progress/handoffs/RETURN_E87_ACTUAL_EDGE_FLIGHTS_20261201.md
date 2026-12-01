# QAF-E87 · Absolute correction of actual outer flights

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E87 under B23 at **1580627342c6** with R33–R35 working inputs. The [R36 freeze](REQUEST_R36_E87_20261201.md), blob **eb56ad3bb7f5**, designates gpt-6.2-sol/ultra. Exact serving variant and effort are unavailable. Inputs include the [one-ball construction](RETURN_E57_ONE_DISK_REPLAY_20261201.md) **12152287c43a**, [E59 marked inlet](RETURN_E59_INLET_FACTORIZATION_20261201.md) **80cc1450a497**, [E61 slice inverse](RETURN_E61_SLICE_TRANSPORT_20261201.md) **ab730d35c02b**, [E76 graph flux](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md) **5f4646534062**, and [E83 exterior transport](RETURN_E83_STATIONARY_COLUMNS_20261201.md) **2382ae331111**. No size or coefficient was evaluated numerically.

For the fixed E57 comparison on its true free first box, a thin outer strip supplies actual completely traversing flights and, after an allowed edge graph, a strict bound for an inverse on those labels. A proof-only angular trace extends these flights to a fully traversing rectangle. One small bump in its discarded core matches its signed excess to the physical graph flux defect. The later inverse then restores the original total cut flux on the actual comparison, including when passage on its core is unknown. The verified output is a regional exit and action cancellation.

## Outer flatness and the physical edge graph

Keep the E38 native exterior \(A'\) on the original smooth oriented twice-punctured minus Miller–Schupp specimen, its marked end, both framed attachments and cap germs, the entire rounded held set \(C\), the positive \(q\)-mark, and the filled comparison's Cartesian center \(J\). Use the single E57 primitive \(B=B_U\) and its original flux \(V=\pi^2s^4\). In the E59 inlet write \(I=r^2/2,\ I_0=s^2/2,\ s=1/128,\ W=x+iy\), \(\omega=dx\wedge dy\), and \(\lambda=I\,dt+\eta,\ \eta=(x\,dy-y\,dx)/2\). The positive densities are \(dI\wedge dt\wedge\omega\) and \(dt\wedge\omega\). Take a genuine two-sided free compact product
\[
 \mathcal P=[I_-,I_+]\times[t_0,t_1]\times\mathcal R,\qquad
 \mathcal R=[x_l,x_r]\times[y_l,y_r],\qquad I_-<I_0<I_+ .
\]
The rectangle covers the residual lift with strict margins and fits in the later physical transverse disk with a common literal two-sided width. All first-box time and transverse boundary collars are literal on open neighborhoods through this band. As in E59, choose the band after checking \(W(r,n)=(r/s)W(s,n)\) so the physical sides remain buffered at every radius. These choices precede the original curved lower face and keep \(2I>|W|^2\), strict distance from \(C,J\), and the independent later slot. [E59 geometry and lift](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs)

Set \(x_*=\max\operatorname{pr}_x\operatorname{supp}_{\mathcal P}(B-\lambda)\) if the support relative to \(\mathcal P\) is nonempty. The literal side collars place \(x_*\) strictly between \(x_l,x_r\). The primitive difference vanishes identically for \(x>x_*\) in the product. All its finite derivatives vanish for \(x=x_*\), first by smoothness on the interior of the other variables and then at their closed faces by continuity. Taylor in \(x\) on the same compact band shows the following uniform consequence: for any fixed integers \(k,N\ge1\), the \(C^k\)-norm of \(B-\lambda\) on \(x\ge x_*-7w\) is \(O(w^N)\) as \(w\downarrow0\). The constants depend on the given member and the chosen compact product. This uses smoothness and the exact supported complement, and gives no explicit widths in the absence of coefficient norms.

Use radial gauge on this actual band with
\[
 g(I,t,W)=\int_{I_0}^I B_I(u,t,W)\,du,\qquad \bar B=B-dg .
\]
Then \(\bar B_I=0\), the original cut's angular primitive is unchanged by the gauge, and \(\partial_I\bar B_t=F_{It}\) for \(F=dB\). The gauge is zero wherever the full primitive is literal on the radial intervals in question, including the time and transverse boundary collars. Its finite jets in the right strip satisfy the same flat estimates. On that strip solve for \(D_0(t,W)\) from the actual equation
\[
 0=B_t(I_0,t,W)-I_0+\int_{I_0}^{I_0+D_0(t,W)}F_{It}(u,t,W)\,du .
\]
For sufficiently small \(w\), \(F_{It}\ge3/4\) on the true strip band. Opposite endpoint signs on any fixed smaller two-sided interval give a unique smooth root. In particular \(|D_0|\le(4/3)|B_t(I_0,t,W)-I_0|\). Differentiating the equation, the coefficient of the highest derivative of \(D_0\) is \(F_{It}\) at the root; all forcing terms come from derivatives of \(\bar B_t-I\) and lower graph derivatives. This gives \(O(w^N)\) at every fixed derivative order and power, by the flatness bounds. The root is zero on the literal collars and vanishes exactly where \(B_t(I_0,t,W)=I_0\). [E76 graph pullback](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md#trace-of-the-displaced-graph-and-ambient-pullback)

Take a smooth \(x\)-cutoff \(\chi_{\rm g}\) zero for \(x\le x_*-6w\) and one for \(x\ge x_*-5w\), with \(j\)-th derivatives bounded by constants times \(w^{-j}\), and use \(D=\chi_{\rm g}D_0\). Every fixed jet of \(D\) remains \(O(w^N)\) for every fixed \(N\), by starting with sufficiently many powers of edge flatness. The graph \(I=I_0+D(t,W)\) holds the complete boundary collars. The vertical graph isotopy \(I_0+vD\) fits with strict uniform inward and outward margins. For example fix \(d_{\rm g}>0\) with \(4d_{\rm g}<\min(I_0-I_-,I_+-I_0)\) and take \(w\) with \(\|D\|_\infty<d_{\rm g}\). A cutoff of the vertical velocity \(D\partial_I\) in a \(d_{\rm g}\)-neighborhood of its track is supported inside the true free product and gives the actual graph diffeomorphisms by scalar uniqueness. They are the literal translation \(I\mapsto I+vD\) on a smaller neighborhood of the cut. Pull back \(B\) by the endpoint, obtaining the actual \(B_D\) on the same filled carrier. It retains positivity, \(J\), every held primitive, all marked exterior face germs, and the later literal slot. The radial gauge above can be used in the proof without altering the actual \(B_D\). Its pullback changes the graph primitive by an exact differential with zero potential on the time and side collars.

## Extension of the measured flights for the proof

Write \(a_D=j_D^*\bar B\) for the angular graph primitive and \(a_\lambda=I_0dt+\eta\). On \(x\ge x_*-5w\), \((a_D)_t=I_0\) exactly. Its other deviations and all required derivatives are \(O(w^N)\). Take a second \(x\)-cutoff \(\chi_{\rm p}\) zero for \(x\le x_*-4w\), one for \(x\ge x_*-3w\), with the same derivative scaling. On the cut define the proof-only primitive
\[
 a_{\rm p,0}=a_\lambda+\chi_{\rm p}(a_D-a_\lambda).
\]
This uses the full graph primitive on the outer part and has \((a_{\rm p,0})_t=I_0\) on the whole box. In \(d a_{\rm p,0}\) the derivative of \(\chi_{\rm p}\) contributes to the slice coefficient, bounded using \(w^{-1}|a_D-a_\lambda|\). Its \(ty\)-coefficient is \(\chi_{\rm p}\partial_t[(a_D)_y-\eta_y]\), without an \(x\)-cutoff derivative. All differences from \(\omega\) are \(O(w^N)\) uniformly, with the powers of \(w\) chosen past every fixed cutoff loss. In particular the slice coefficient can be taken \(>3/4\). The primitive is literal in the full relative cut collar of the time faces and side.

The physical graph may change total flux. Write \((dB)^2=2h\,dI\wedge dt\wedge\omega\) in the physical product. Since its flat cut has \(V\), Stokes on its signed graph track gives
\[
 V(B_D;S_s)=V+\Delta V_D,\qquad
 \Delta V_D=\int_{[t_0,t_1]\times\mathcal R}
       \int_{I_0}^{I_0+D(t,W)} 2h(I,t,W)\,dI\,dt\wedge\omega .
\]
There are no lateral contributions because \(D=0\) on a full relative collar. This is an integral of the *actual* curvature; \(\Delta V_D\) may have either sign. It is \(O(w^N)\) for every fixed \(N\) by the graph bounds. The proof-only excess before adding a bump is
\[
 \Delta_{\rm p,0}=
 \int_{[t_0,t_1]\times\mathcal R}
           (a_{\rm p,0}\wedge da_{\rm p,0}-a_\lambda\wedge\omega),
\]
also \(O(w^N)\). These two defects need not agree.

Choose a fixed nonnegative smooth \(k(t,W)\) of compact support in an interior left patch with \(x<x_*\), at positive distance from \(x_*\), and with \(J_k=\int k\,dt\wedge\omega>0\). Keep it separated from the strip for every tested \(w\). The proof-only trace is literal there before this addition. Set
\[
 \sigma=\frac{\Delta V_D-\Delta_{\rm p,0}}{2J_k},\qquad
 a_{\rm p}=a_{\rm p,0}+\sigma k\,dt .
\]
The added local graph-form term modifies the signed cut integral by \(2\sigma J_k\), by integration by parts with compact support. It contributes no change to the slice coefficient, and the mixed terms are \(O(w^N)\) since \(\sigma=O(w^N)\). Thus \(a_{\rm p}\) has excess exactly \(\Delta V_D\), and its trace traverses the whole rectangle with longitudinal coefficient \(\rho_{\rm p}>1/2\). If \(\Delta_{\rm p,0}=\Delta V_D\) take \(\sigma=0\). For a flat choice \(D=0\) the target excess is zero. The bump is only in the proof trace. No pulse is inserted in the actual first box. [E76 action and flux](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md#absolute-inverse-and-the-flux-it-corrects)

Now let \(\mathcal U_{\rm ent}\) be the relative open set of entering labels in \(\mathcal R\) with \(x>x_*-w\). It is nonempty with nonempty interior on the inward side of the support edge. On \(x\ge x_*-3w\) the proof trace equals the actual displaced trace, including the primitive in radial gauge. Let \(L_t=t_1-t_0\), and use the \(t\)-parametrized equation \(dx/dt=-b_{ty}/\rho\) for the characteristic defined with \(dt\wedge\omega\). For sufficiently small \(w\) one has \(L_t\sup|b_{ty}/\rho|<w/2\) for the proof flow. Every entering label in \(\mathcal U_{\rm ent}\) therefore stays in \(x>x_*-3w/2\) throughout, with more than \(w\) of spare margin from the equality boundary. The side collars are invariant, and the two literal time collars give a fixed entrance and exit with standard fields. By uniqueness the same trajectories are actual first-box passages in physical \(t\), with actual elapsed characteristic time at most \(2L_t\), and have exactly the proof exit and the normalized marked action. For the action, the exact difference from the radial gauge has zero endpoint potentials. In a sufficiently thin common two-sided physical band, the translated actual graph field on the outer strip retains \(\rho>1/2\) and the strict \(w/2\) drift bound by the uniform flat estimates and compactness. One can likewise define the proof cutoff through that small band to agree on the same outer strip. The full actual and proof cut exits agree at the original \(I_0\); the later construction needs only that radius. This argument also supplies actual adjacent-radius outer passage, not an assertion that their exits are independent of \(I\).

Choose time collars of fixed positive lengths at both ends of the first box, available from the E59 margin of the whole band. The supports of the graph, both proof changes and the resulting nonstandard first passage miss these collars. The later slot is separated by a literal time gap. Its time schedule may be supported in a strict interior subinterval by the small-cost bounds below. No long excursion can eat the spatial margin before the end of the actual first passage.

## Install the absolute inverse and compute the physical flux

Let \(\gamma_{\rm p}\) be the complete absolute exit of \(da_{\rm p}\) in the original labels and let \(S_{\rm p}\) be its centered, side-zero action, with the normalization of E60. It is area preserving by completeness and the two standard face forms. E61 produces a compactly supported generator for its exact inverse in the original rectangle with integrated absolute height at most
\[
 (y_r-y_l)\int_{t_0}^{t_1}\sup_{W\in\mathcal R}|(da_{\rm p})_{ty}|\,dt+\varepsilon_1 ,
\]
with arbitrary \(\varepsilon_1>0\) and fixed compact support after the relative edge correction. The integral tends to zero with \(w\). This argument allows a folded final mixed projection. Take strict inward and outward widths \(d_{\rm slot}^-,d_{\rm slot}^+>0\) inside the actual E59 later rectangle, and reserve an interior time interval of positive length \(\ell_{\rm slot}<2T_*\). By reducing \(w,\varepsilon_1\), the bound fits with strict spare margin below \(\ell_{\rm slot}\min(d_{\rm slot}^-,d_{\rm slot}^+)\). Scheduling using a smooth positive majorant of the norm gives a smooth slot Hamiltonian \(H\) supported in that interior time interval, with \(\|H\|_\infty<\min(d_{\rm slot}^-,d_{\rm slot}^+)\). A radial cutoff \(\chi_*\) rising to one inward and falling outward can be chosen with each derivative close enough to the reciprocal of its own width so that the actual later modification \(B_D+\chi_*H\,dt\) has half-square \(1+\chi_*'H>0\) throughout its support in the literal slot. It is literal near all slot faces and the side. The angular marking, full original curved box, \(C,J\), end and both attachments keep their original germs. [E61 generator and split support](RETURN_E61_SLICE_TRANSPORT_20261201.md#signed-cost-physical-slot-and-first-missing-input) · [E60 physical cutoff](RETURN_E60_INVERSE_SLOT_REPLAY_20261201.md#strict-width-and-the-relative-comparison)

The actual first exit and action on \(\mathcal U_{\rm ent}\) are \(\gamma_{\rm p}\) and \(S_{\rm p}\) by the regional proof. The later absolute map is \(\gamma_{\rm p}^{-1}\) on the actual slot and its centered side-zero action is \(-S_{\rm p}\circ\gamma_{\rm p}^{-1}\). Thus for each of these entering labels the combined absolute exit is identity and its normalized action is zero. The normalized action holds in the original uncentered mark as well, since the endpoint terms telescope. The connector is literal and the identified labels stay inside the actual supported rectangle. Subject to the original E59 regular native placement, these corrected labels continue along their original downstream native flight. Labels meeting the actual unmeasured core get the same later Hamiltonian, whose effect there need not restore their first scatter.

The proof-only defect is related to the proof action by \(\int S_{\rm p}\,\omega=\Delta V_D\) over the full label rectangle, using its complete traversal and volume-preserving characteristic coordinates. Hence
\[
 2\int_{\rm slot} H\,dt\wedge\omega
   = \int_{\mathcal R}(-S_{\rm p}\circ\gamma_{\rm p}^{-1})\,\omega
   = -\Delta V_D.
\]
At the **actual physical cut** the added slot term is \(H\,dt\) and the base primitive there is literal. Direct integration by parts gives precisely \(2\int H\,dt\wedge\omega\) for its helicity change, regardless of first-box passage or an invariant remainder in the actual core. Consequently the actual cut had \(V+\Delta V_D\) after graph pullback and has \(V\) after the partial exit correction. Matching the proof excess merely to zero would leave \(\Delta V_D\) on a general displaced cut. No complete actual action balance was used for this scalar result. [E60 slot action](RETURN_E60_INVERSE_SLOT_REPLAY_20261201.md#strict-width-and-the-relative-comparison) · [E76 full-comparison action derivation](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md#absolute-inverse-and-the-flux-it-corrects)

## Degenerate projections and scope

If the relative support is empty, the chosen first product is literal. The entire box has the standard exit and action with \(D=0\) and no inverse needed. If the band support is nonempty but all mismatch at its right edge is off the physical cut, the argument still applies. Where the angular primitive on the cut is \(a_\lambda\), the root is \(D_0=0\). The regional exit and action there can already be standard even when the full two-sided field has genuine nearby variation. A mismatch confined to the normal primitive coefficient on the cut is likewise absent from its tangential dynamics. More generally if just \(B_t(I_0,t,W)=I_0\), the root vanishes even though the transverse trace may be nonstandard. For nonempty band support, every sufficiently thin interval immediately inward of \(x_*\) meets full-band primitive variation somewhere. The test does not require or certify a nonidentity angular exit or a nonzero graph on that interval.

The proof gives actual trajectories on a regional open set and the absolute marked inverse/action there, exact total physical cut flux after the correction, and literal held and face/side germs. It obtains no explicit realized value of \(x_*\), strip width or coefficients in the omitted labels. It does not construct a relative primitive seam on a whole regional exterior or infer full traversal. Such a seam would require a supported ambient reconstruction and a relative collar match beyond the scalar and marked flight identities. The same comparator's residual core remains to be measured. E40 and E41 retain their whole-data and original compact-carrier checks.
