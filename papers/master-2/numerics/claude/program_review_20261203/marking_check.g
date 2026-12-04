# Marking check on the E70 diagram: with the regular tube restored (L=1) the longitude of L is the loop ell,
# which should be the class of the lift J~=(b,j) of the monodromy in Gamma^ : order 12, sixth power the central
# involution of Q8, acting on the normal subgroup Q8 x C17 by an order-three automorphism of Q8 and inversion on C17.
F4 := FreeGroup("F","L","b","c");
F:=F4.1;; L:=F4.2;; b:=F4.3;; c:=F4.4;;
b1 := L*b*L^-1;;  btop := F*b1*F^-1;;  ctop := F*c*F^-1;;
lamF := c^-1*b^-1*L^-1;;  lamL := b1^-1*F^-1;;
common := [ b^2, c^2, Comm(F,lamF), Comm(L,lamL), F^3*lamF^-2, (b*btop)^2*(ctop*btop)^-3 ];;
G := F4 / Concatenation(common, [ L ]);;
iso := IsomorphismPermGroup(G);; P := Image(iso);;
gg := GeneratorsOfGroup(G);;
ell := Image(iso, MappedWord(lamL, GeneratorsOfGroup(F4), gg));;
Print("order of ell = ", Order(ell), "\n");
N := First(NormalSubgroups(P), x -> Size(x) = 136);;
Print("normal subgroup of order 136: ", StructureDescription(N), "   quotient ", StructureDescription(P/N), "\n");
Print("ell^6 central in N and of order 2: ", Order(ell^6) = 2 and ForAll(GeneratorsOfGroup(N), x -> x*ell^6 = ell^6*x) and ell^6 in N, "\n");
S2 := SylowSubgroup(N, 2);; S17 := SylowSubgroup(N, 17);;
z17 := GeneratorsOfGroup(S17)[1];;
Print("ell inverts C17: ", z17^ell = z17^-1, "\n");
act := List(Filtered(Elements(S2), x -> Order(x) = 4), x -> x^ell);;
Print("ell acts on Q8/center with order ", Order(ConjugatorAutomorphism(S2, ell)), " (automorphism order on Q8)\n");
Print("images b, c (singular meridians) orders: ", Order(Image(iso,gg[3])), " ", Order(Image(iso,gg[4])), "  ; in N? ", Image(iso,gg[3]) in N, "\n");
QUIT;
