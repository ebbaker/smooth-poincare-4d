# The E03 family G_s(d), k=(d-8)/3, with the A4 ring (around L and the old minus strand) surgered at slope (1,q).
# Only d=11 (k=1) and d=17 (k=3) have repo-checked marked geometry (05 certificates, E02/E07); other k are an
# extrapolation of the same words and are listed only to show the pattern.
Read("lib.g");
FG := FreeGroup("F","L","b","c","z");
F:=FG.1;; L:=FG.2;; b:=FG.3;; c:=FG.4;; z:=FG.5;;
Lhi := z^-1*L*z;;   chi := z^-1*c*z;;
b1 := L*b*L^-1;;  btop := F*b1*F^-1;;  ctop := F*chi*F^-1;;
lamF := c^-1*b^-1*L^-1;;  lamL := z*b1^-1*F^-1;;  lamZ := Lhi*chi;;
rels := function(k,q,s) return [ b^2, c^2, Comm(F,lamF), Comm(L,lamL), Comm(z,lamZ), F^3*lamF^-2, (b*btop)^2*(ctop*btop)^-k, z*lamZ^q, L^(s-1)*lamL ]; end;;
for k in [1,3,5,7,-1] do
  Print("k=",k," d=",3*k+8,"\n");
  Print("   untwisted (q=0): ");
  for s in [0,1,-1] do r := rels(k,0,s);; Print(" s=",s,": ab=",AbelianInvariants(FG/r)," ",Describe(FG,r,40000),";"); od; Print("\n");
  for q in [2,-2] do
    for s in [-4,-2,0,2,4] do
      r := rels(k,q,s);; ab := AbelianInvariants(FG/r);;
      Print("   q=",q," s=",s,": ab=",ab,"  ",Describe(FG,r,40000),"\n");
    od;
  od;
od;
QUIT;
