# Is the E70 group with L=1 the group  Gamma^ = < Q8 x C17 , J~ >  of order 816 ?
F4 := FreeGroup("F","L","b","c");
F:=F4.1;; L:=F4.2;; b:=F4.3;; c:=F4.4;;
b1 := L*b*L^-1;;  btop := F*b1*F^-1;;  ctop := F*c*F^-1;;
lamF := c^-1*b^-1*L^-1;;  lamL := b1^-1*F^-1;;
common := [ b^2, c^2, Comm(F,lamF), Comm(L,lamL), F^3*lamF^-2, (b*btop)^2*(ctop*btop)^-3 ];;
G := F4 / Concatenation(common, [ L ]);;
P := Image(IsomorphismPermGroup(G));;
Print("E70, L=1: order ", Size(P), "  id ", IdGroup(P), "  ", StructureDescription(P), "\n");
# abstract model: i,j,k quaternions, z of order 17, t with t i t^-1 = j, t j t^-1 = k, t z t^-1 = z^-1, t^6 = -1, [Q8, z]=1
A := FreeGroup("i","j","z","t");; i:=A.1;; j:=A.2;; z:=A.3;; t:=A.4;;
k := i*j;;
H := A / [ i^4, i^2*j^-2, j*i*j^-1*i, z^17, Comm(i,z), Comm(j,z), t*i*t^-1*j^-1, t*j*t^-1*k^-1, t*z*t^-1*z, t^6*i^-2 ];;
Q := Image(IsomorphismPermGroup(H));;
Print("model     : order ", Size(Q), "  id ", IdGroup(Q), "  ", StructureDescription(Q), "\n");
QUIT;
