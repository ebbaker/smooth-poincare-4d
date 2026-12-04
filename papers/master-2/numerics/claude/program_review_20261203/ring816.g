# With the regular tube restored (L = 1), surgery (1,q) on the ring beta' is a twist along a disk met once by the
# singular knot, so the orbifold is again Y/J and the group must again be SmallGroup(816,104), for every q.
FG := FreeGroup("F","L","b","c","z");
F:=FG.1;; L:=FG.2;; b:=FG.3;; c:=FG.4;; z:=FG.5;;
Lhi := z^-1*L*z;;   chi := z^-1*c*z;;
b1 := L*b*L^-1;;  btop := F*b1*F^-1;;  ctop := F*chi*F^-1;;
lamF := c^-1*b^-1*L^-1;;  lamL := z*b1^-1*F^-1;;  lamZ := Lhi*chi;;
common := [ b^2, c^2, Comm(F,lamF), Comm(L,lamL), Comm(z,lamZ), F^3*lamF^-2, (b*btop)^2*(ctop*btop)^-3 ];;
for q in [-3..3] do
  G := FG / Concatenation(common, [ z*lamZ^q, L ]);;
  P := Image(IsomorphismPermGroup(G));;
  Print("A4 ring, L=1, q=", q, ": order ", Size(P), " id ", IdGroup(P), "\n");
od;
QUIT;
