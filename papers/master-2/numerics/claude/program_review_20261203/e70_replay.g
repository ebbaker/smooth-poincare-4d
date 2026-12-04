# Replay of the E70 presentation (repo: investigations-1/08/03 notes/E70_EQUIVARIANT_SURGERY.md, Sections 3-5)
# Generators F, L, b, c. All eight crossings have epsilon=-1:  passing under w:  new = w * old * w^-1 ; longitude accumulates w^-1.
F4 := FreeGroup("F","L","b","c");
F:=F4.1;; L:=F4.2;; b:=F4.3;; c:=F4.4;;
b1 := L*b*L^-1;;  btop := F*b1*F^-1;;  ctop := F*c*F^-1;;
lamF := c^-1*b^-1*L^-1;;  lamL := b1^-1*F^-1;;
common := [ b^2, c^2, Comm(F,lamF), Comm(L,lamL), F^3*lamF^-2, (b*btop)^2*(ctop*btop)^-3 ];;
fill := function(s) return F4 / Concatenation(common, [ L^(s-1)*lamL ]); end;;
# (a) regular tube restored: L = 1  -> orbifold group of Y/J, expected order 816
G := F4 / Concatenation(common, [ L ]);;
Print("L=1 : size ", Size(G), "  abelian invariants ", AbelianInvariants(G), "\n");
# (b) s = 0 : expected S_3
G0 := fill(0);; Print("s=0 : size ", Size(G0), "  ", StructureDescription(G0), "\n");
# abelianizations for a range of s : expected 2*|3s-1|
for s in [-4..4] do
  Print("s=", s, "  ab = ", AbelianInvariants(fill(s)), "  expected order ", 2*AbsInt(3*s-1), "\n");
od;
QUIT;
