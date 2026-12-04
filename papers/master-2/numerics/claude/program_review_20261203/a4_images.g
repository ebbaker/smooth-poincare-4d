# Candidate A4, ring surgery (1,2), filling slope s=2: explicit images in the dihedral group of order 22.
FG := FreeGroup("F","L","b","c","z");
F:=FG.1;; L:=FG.2;; b:=FG.3;; c:=FG.4;; z:=FG.5;;
Lhi := z^-1*L*z;;   chi := z^-1*c*z;;
b1 := L*b*L^-1;;  btop := F*b1*F^-1;;  ctop := F*chi*F^-1;;
lamF := c^-1*b^-1*L^-1;;  lamL := z*b1^-1*F^-1;;  lamZ := Lhi*chi;;
rels := [ b^2, c^2, Comm(F,lamF), Comm(L,lamL), Comm(z,lamZ), F^3*lamF^-2, (b*btop)^2*(ctop*btop)^-3, z*lamZ^2, L^(2-1)*lamL ];;
G := FG / rels;;
# target: D22 = < B, C | B^2, C^2, (BC)^11 >
FD := FreeGroup("B","C");; B:=FD.1;; C:=FD.2;;
D := FD / [ B^2, C^2, (B*C)^11 ];;
dd := GeneratorsOfGroup(D);; Bd:=dd[1];; Cd:=dd[2];; R := Bd*Cd;;
holds := function(imgs) return ForAll(rels, r -> MappedWord(r, GeneratorsOfGroup(FG), imgs) = One(D)); end;;
found := false;;
for k in [0..10] do for m in [0..10] do
  # images of F, L, b, c, z
  if holds([ One(D), Bd*R^k, Bd, Cd, R^m ]) then
    Print("relators hold with F=1, L = B*(BC)^", k, ", b=B, c=C, z=(BC)^", m, "\n"); found := true;
  fi;
od; od;
Print("found: ", found, "\n");
QUIT;
