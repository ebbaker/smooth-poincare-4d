# Tietze simplification of the E70 group at s = 1 (filling relation lambda_L = 1). Expected relators: c^2, (L^-1*c)^4, (L^-1*c*L^-1)^7.
F4 := FreeGroup("F","L","b","c");
F:=F4.1;; L:=F4.2;; b:=F4.3;; c:=F4.4;;
b1 := L*b*L^-1;;  btop := F*b1*F^-1;;  ctop := F*c*F^-1;;
lamF := c^-1*b^-1*L^-1;;  lamL := b1^-1*F^-1;;
common := [ b^2, c^2, Comm(F,lamF), Comm(L,lamL), F^3*lamF^-2, (b*btop)^2*(ctop*btop)^-3 ];;
G1 := F4 / Concatenation(common, [ L^0*lamL ]);;
Print("made G1\n");
P := PresentationFpGroup(G1);;
Print("made P\n");
TzOptions(P).printLevel := 0;;
TzGo(P);;
Print("TzGo done\n");
TzPrintRelators(P);
QUIT;
