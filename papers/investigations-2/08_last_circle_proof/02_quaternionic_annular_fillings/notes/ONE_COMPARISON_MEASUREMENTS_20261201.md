# Two estimates on the same straight inlet

1 December 2026, America/New_York. Analytical derivation for Edward B. Baker III with OpenAI Codex assistance. Inputs at e44375e3bdc3 and working E61, E65, E68–E71. Exact lead serving settings unavailable. The calculations concern a smooth real positive exact comparison for the fixed E38 exterior in its physical marking.

## A sufficient bound allowing growth of a mixed coefficient

Choose a rectangle of transverse height \(L\) strictly inside \(B_R(w_*)\) containing the projection of the whole remaining disk. The later literal cylinder over \(B_{R_1}(w_*)\) has time \(2T_*\) and inward \(I\)-width \(d_*>0\). If \(b_{xy}>0\), the normalized slice map at both ends is the identity. The signed inverse generator after the boundary correction has sup norm bounded in integral by \(L\int\|b_{ty}\|_\infty\,dt+\delta\), for arbitrarily small \(\delta>0\). Its oscillation length is at most twice this. The support correction stays in the rectangle; otherwise the following reduction of cost would not follow. Extending by the identity into the later disk gives, for any integer \(N\) with \(NR^2<R_1^2\), the strict sufficient inequality
\[
       2\pi R^2+\frac{2L}{N}\int\|b_{ty}(t)\|_\infty\,dt
          <2T_*d_* .
\]
All lengths and coordinates on the left belong to the measured comparison cut; the right side uses the later physical slot. With \(R,L,l_\epsilon=O(\epsilon)\), choose \(N\) comparable to \(R^{-2}\) since \(R_1\) is fixed. The left side is \(O(\epsilon^2+\epsilon^4\|b_{ty}\|_\infty)\). Strict slice positivity and \(\epsilon^4\|b_{ty}\|_\infty\to0\) would close one shrinking member. E57 gives neither input on the residual labels. Positive slice curvature alone does not bound the mixed integral even under reparametrizations keeping the absolute exit fixed. [Slice coordinate calculation](../research-progress/handoffs/RETURN_E61_SLICE_TRANSPORT_20261201.md) · [Finite physical disk](../research-progress/handoffs/RETURN_E65_FINITE_DISK_20261201.md)

## Which endpoint a path may move

Fix the path with constant Hopf flux on \(S_s\) for a single comparator. Following a prescribed family of cuts from \(S_s\) back to \(S_s\) requires a relative solution of the angular transport equation. For a compactly supported change inside a traversing literal inlet, differentiating the marked flight action gives
\[
  \dot S_v(w)=J_v(w)+\eta_{\psi_v(w)}(\dot\psi_v(w)),\qquad
  dJ_v=\psi_v^*\iota_{\dot\psi_v\circ\psi_v^{-1}}\omega .
\]
A stationary absolute exit is equivalent to \(J_v=0\) on each flight, by the side normalization. The cut flux only gives \(\int J_v\,\omega=0\). Tracking back to a displaced surface inside the filled ball is less restrictive. For each radius and parameter with full inlet traversal, \(J/M\) on a flight is the mean radial defect in the positive weight \(h=p(Y)\), \(M=\int h\). A smooth relative gauge can approximate both signed extremal ratios simultaneously. Comparing their integrals over the parameter to the actual radial clearances permits nonzero chords and a displaced initial cut. The correction uses the larger free inlet to return the gauge to zero on all its faces. [Moving-cut derivation](../manuscript/moving_cut.tex) · [Non-author chord replay](../research-progress/handoffs/RETURN_E71_CHORD_DRIFT_20261201.md)

The constant-flux path is a genuine band object. Verified inverse suspension is available for the added folded sector of one filled ball; the field over the remaining nested disk and the original fixed native seed still require their own estimates. [Actual controls](../manuscript/inlet_controls.tex) · [Sole register](../research-progress/REGISTER.md)
