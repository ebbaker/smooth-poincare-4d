# Hand-derived presentation for candidate A4 (independent of wirt.py):
# ring beta' around the left side of L (E70's chosen arc L, oriented upward at X=-1/2) and the old minus strand (meridian c),
# in the region inside F and outside L, at height v=0.  Lower side of the ring OVER both strands, upper side UNDER both.
Read("lib.g");
FG := FreeGroup("F","L","b","c","z");
F:=FG.1;; L:=FG.2;; b:=FG.3;; c:=FG.4;; z:=FG.5;;
Lhi := z^-1*L*z;;   chi := z^-1*c*z;;
b1 := L*b*L^-1;;  btop := F*b1*F^-1;;  ctop := F*chi*F^-1;;
lamF := c^-1*b^-1*L^-1;;
lamL := z*b1^-1*F^-1;;
lamZ := Lhi*chi;;
common := [ b^2, c^2, Comm(F,lamF), Comm(L,lamL), Comm(z,lamZ), F^3*lamF^-2, (b*btop)^2*(ctop*btop)^-3 ];;
rels := function(q,s) return Concatenation(common, [ z*lamZ^q, L^(s-1)*lamL ]); end;;
for q in [2,-2] do for s in [-4,-2,0,2,4] do
  Print("hand A4 q=",q," s=",s," ab=",AbelianInvariants(FG/rels(q,s)),"  ",Describe(FG, rels(q,s), 60000),"\n");
od; od;
G := FG / rels(2,2);;
iso := IsomorphismPermGroup(G);; P := Image(iso);;
Print("order ", Size(P), "  ", StructureDescription(P), "\n");
gg := GeneratorsOfGroup(G);;
for i in [1..5] do Print("  order of image of ", ["F","L","b","c","z"][i], " = ", Order(Image(iso, gg[i])), "\n"); od;
Print("  b = c ? ", Image(iso,gg[3]) = Image(iso,gg[4]), "   order of b*c = ", Order(Image(iso,gg[3]*gg[4])), "\n");
# Tietze-simplified presentation
T := PresentationFpGroup(G);; TzOptions(T).printLevel := 0;; TzGo(T);; TzPrintRelators(T);
QUIT;
