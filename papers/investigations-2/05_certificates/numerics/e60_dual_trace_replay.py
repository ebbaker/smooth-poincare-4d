"""Independent dual-number trace census on the two exact mounted groups."""

from collections import Counter, defaultdict
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

HERE = Path(__file__).parent
PRIMES = (2, 3, 5, 7, 11, 13, 17)
CAP = 150_000
WORD_CAP = 15_000
SECONDS = 600
I = (1, 0, 0, 1)
Z = (0, 0, 0, 0)
INPUTS = {
    "e47_realized_partners_receipt.json": "969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6",
    "e54_prefix_mount_replay_receipt.json": "d6596706ee2beb6c4e591c044d9a869da010e8a05e483b0301a61036c312a1a0",
    "e56_partial_group_spectra_replay_receipt.json": "95ef0bb00526796cf4e5f9f987b797cecbbb01be623054282eff224506560bf4",
}


class Cutoff(Exception):
    pass


class Budget:
    def __init__(self):
        self.start = monotonic()
        self.nodes = 0
        self.word_columns = 0
        self.mount_evaluations = 0

    def check(self):
        if monotonic() - self.start >= SECONDS:
            raise Cutoff("time")

    def node(self, mounts):
        self.check()
        assert 0 < mounts <= 2
        if self.nodes == CAP:
            raise Cutoff("base-pair nodes")
        self.nodes += 1
        self.mount_evaluations += mounts

    def columns(self):
        self.check()
        if self.word_columns + 6 > CAP:
            raise Cutoff("tangent word columns")
        self.word_columns += 6


def mul(L, R, p):
    a, b, c, d = L
    e, f, g, h = R
    return ((a*e+b*g) % p, (a*f+b*h) % p, (c*e+d*g) % p, (c*f+d*h) % p)


def add(L, R, p):
    return tuple((l+r) % p for l,r in zip(L,R))


def neg(A,p):
    return tuple(-a % p for a in A)


def det(A, p):
    a,b,c,d=A
    return (a*d-b*c) % p


def inv(A,p):
    a,b,c,d=A
    return (d,-b % p,-c % p,a)


def tr(A,p):
    return (A[0]+A[3]) % p


def trace_zero_basis(p):
    return ((1,0,0,-1 % p), (0,1,0,0), (0,0,1,0))


def base_lookup(x,y,p):
    return (x,inv(x,p),y,inv(y,p))


def field_word(codes,lookup,p):
    value=I
    for i in codes:
        value=mul(value,lookup[i],p)
    return value


def code(word):
    assert len(word) <= WORD_CAP
    return tuple("xXyY".index(c) for c in word)


def generator_derivatives(lookup,p):
    tangents=trace_zero_basis(p)
    x,xi,y,yi=lookup
    return (tuple(mul(x,a,p) for a in tangents)+(Z,)*3,
            tuple(neg(mul(a,xi,p),p) for a in tangents)+(Z,)*3,
            (Z,)*3+tuple(mul(y,a,p) for a in tangents),
            (Z,)*3+tuple(neg(mul(a,yi,p),p) for a in tangents))


def tangent_word(codes,lookup,derivatives,p,budget):
    budget.columns()
    base, slopes=I,(Z,)*6
    for i in codes:
        m,d=lookup[i],derivatives[i]
        slopes=tuple(add(mul(old,m,p),mul(base,s,p),p) if s!=Z else mul(old,m,p)
                     for old,s in zip(slopes,d))
        base=mul(base,m,p)
    return base,slopes


def nullspace(columns,p):
    rows=[list(row) for row in zip(*columns)]
    pivots=[]
    for column in range(6):
        depth=len(pivots)
        pivot=next((i for i in range(depth,len(rows)) if rows[i][column]),None)
        if pivot is None:
            continue
        rows[depth],rows[pivot]=rows[pivot],rows[depth]
        multiplier=pow(rows[depth][column],-1,p)
        rows[depth]=[(multiplier*v) % p for v in rows[depth]]
        for i,row in enumerate(rows):
            if i!=depth and row[column]:
                rows[i]=[(x-row[column]*y) % p for x,y in zip(row,rows[depth])]
        pivots.append(column)
    assert len(pivots)<=3  # D_H has trace zero on a base representation.
    vectors=[]
    for j in range(6):
        if j in pivots:
            continue
        vec=[int(i==j) for i in range(6)]
        for i,col in enumerate(pivots):
            vec[col]=-rows[i][j] % p
        assert all(sum(a*b for a,b in zip(row,vec)) % p==0 for row in zip(*columns))
        vectors.append(tuple(vec))
    return vectors


def dot(a,b,p):
    return sum(x*y for x,y in zip(a,b)) % p


def direction(coords,p):
    return tuple(dot(coords,col,p) for col in zip(*trace_zero_basis(p)))


# Separate scalar dual-ring arithmetic for explicit witnesses and enumeration.
def radd(x,y,p):
    return ((x[0]+y[0]) % p,(x[1]+y[1]) % p)


def rmul(x,y,p):
    return (x[0]*y[0] % p,(x[0]*y[1]+x[1]*y[0]) % p)


def rneg(x,p):
    return (-x[0] % p,-x[1] % p)


def rdet(M,p):
    a,b,c,d=M
    return radd(rmul(a,d,p),rneg(rmul(b,c,p),p),p)


def rinv(M,p):
    a,b,c,d=M
    assert rdet(M,p)==(1,0)
    return (d,rneg(b,p),rneg(c,p),a)


def rmatmul(L,R,p):
    a,b,c,d=L
    e,f,g,h=R
    return tuple(radd(rmul(x,y,p),rmul(s,t,p),p) for x,y,s,t in
                 ((a,e,b,g),(a,f,b,h),(c,e,d,g),(c,f,d,h)))


RID=tuple((entry,0) for entry in I)


def rword(codes,X,Y,p):
    lookup=(X,rinv(X,p),Y,rinv(Y,p))
    out=RID
    for i in codes:
        out=rmatmul(out,lookup[i],p)
    assert rdet(out,p)==(1,0)
    return out


def rtrace(M,p):
    return radd(M[0],M[3],p)


def lift(M,A,p):
    lifted=tuple(zip(M,mul(M,A,p)))
    assert rdet(lifted,p)==(1,0)
    return lifted


def direct_witness(codes,x,y,vector,p,expected):
    A,B=direction(vector[:3],p),direction(vector[3:],p)
    X,Y=lift(x,A,p),lift(y,B,p)
    images=[rword(w,X,Y,p) for w in codes]
    traces=[rtrace(w,p) for w in images[1:]]
    assert images[0]==RID and traces==expected and traces[0]!=traces[1]
    assert [rtrace(rinv(w,p),p) for w in images[1:]]==traces
    return {"X":x,"Y":y,"A":A,"B":B,"kernel_coordinates":vector,
            "lifted_X":X,"lifted_Y":Y,"HUV":images,"traces":traces}


def matrices(p):
    all_matrices=tuple(M for M in product(range(p),repeat=4) if det(M,p)==1)
    assert len(all_matrices)==p*(p*p-1)
    members=defaultdict(list)
    for M in all_matrices:
        a,b,c,d=M
        key=("scalar",a) if a==d and b==c==0 else ("trace",(a+d) % p)
        members[key].append(M)
    weights=[]
    full=(p*p-1)*(p*p-p)
    for label,elements in sorted(members.items()):
        rep=elements[0]
        if label[0]=="scalar":
            central=full
        else:
            a,b,c,d=rep
            central=sum(det(((r+s*a)%p,s*b%p,s*c%p,(r+s*d)%p),p)!=0
                        for r,s in product(range(p),repeat=2))
        assert len(elements)*central==full
        weights.append((rep,len(elements),label))
    assert sum(w for _,w,_ in weights)==len(all_matrices)
    assert len(weights)==p+(1 if p==2 else 2)
    return weights,all_matrices


def fresh_field(p):
    return {"prime":p,"base_hits":0,"weighted_base_hits":0,"weighted_lifts":0,
            "weighted_kernel_dimensions":Counter(),"base_hits_with_pointwise_difference":0,
            "weighted_base_hits_with_pointwise_difference":0,
            "U":[[0]*p for _ in range(p)],"V":[[0]*p for _ in range(p)]}


def mass(hist,base,linear,kernel,p,weight):
    if any(dot(linear,z,p) for z in kernel):
        each=weight*p**(len(kernel)-1)
        for j in range(p):
            hist[base][j]+=each
    else:
        hist[base][0]+=weight*p**len(kernel)


def accept(mount,field,lookup,x,y,p,weight,budget):
    h,u,v=mount["codes"]
    if field_word(h,lookup,p)!=I:
        return
    field["base_hits"]+=1
    field["weighted_base_hits"]+=weight
    derivatives=generator_derivatives(lookup,p)
    (H,Hd),(U,Ud),(V,Vd)=[tangent_word(w,lookup,derivatives,p,budget) for w in (h,u,v)]
    assert H==I and all(tr(col,p)==0 for col in Hd)
    kernel=nullspace(Hd,p)
    dim=len(kernel)
    ub,vb=tr(U,p),tr(V,p)
    us,vs=tuple(tr(col,p) for col in Ud),tuple(tr(col,p) for col in Vd)
    field["weighted_kernel_dimensions"][dim]+=weight
    field["weighted_lifts"]+=weight*p**dim
    mass(field["U"],ub,us,kernel,p,weight)
    mass(field["V"],vb,vs,kernel,p,weight)
    if ub!=vb:
        direction0=(0,)*6
    else:
        direction0=next((z for z in kernel if dot(us,z,p)!=dot(vs,z,p)),None)
    if direction0 is not None:
        field["base_hits_with_pointwise_difference"]+=1
        field["weighted_base_hits_with_pointwise_difference"]+=weight
        if "first_witness" not in mount:
            expected=[(ub,dot(us,direction0,p)),(vb,dot(vs,direction0,p))]
            mount["first_witness"]={"prime":p,**direct_witness(mount["codes"],x,y,direction0,p,expected)}


def sweep(p,mounts,budget):
    reps,elements=matrices(p)
    working=[fresh_field(p) for _ in mounts]
    for (x,weight,_),y in product(reps,elements):
        budget.node(len(mounts))
        look=base_lookup(x,y,p)
        for mount,field in zip(mounts,working):
            accept(mount,field,look,x,y,p,weight,budget)
    for mount,field in zip(mounts,working):
        assert all(sum(map(sum,field[key]))==field["weighted_lifts"] for key in ("U","V"))
        assert sum(field["weighted_kernel_dimensions"].values())==field["weighted_base_hits"]
        difference=next(((i,j,field["U"][i][j],field["V"][i][j])
                         for i,j in product(range(p),repeat=2) if field["U"][i][j]!=field["V"][i][j]),None)
        field["first_differing_bin"]=difference
        if difference is not None:
            assert "first_witness" in mount
            mount["first_separating_prime"]=p
        mount["fields"].append(field)
    return {"prime":p,"normalized_nodes":len(reps)*len(elements),"mounts_at_each":len(mounts),
            "weighted_base_pair_domain":len(elements)**2,
            "X_classes":[(label,w) for _,w,label in reps]}


def mount(name,tag,words):
    return {"name":name,"tag":tag,"words":words,"codes":tuple(map(code,words)),"fields":[]}


def control(budget):
    p=2
    examples=[mount("signed positive control",None,("x","y","xYX")),
              mount("changed infinitesimal control",None,("x","y","yy"))]
    census=sweep(p,examples,budget)
    _,group=matrices(p)
    tangents=tuple(direction(c,p) for c in product(range(p),repeat=3))
    lifts=[lift(M,A,p) for M,A in product(group,tangents)]
    assert len(set(lifts))==48
    for calculator in examples:
        row=calculator["fields"][0]
        raw=[[[0]*p for _ in range(p)] for _ in range(2)]
        for X,Y in product(lifts,repeat=2):
            if rword(calculator["codes"][0],X,Y,p)!=RID:
                continue
            for hist,codes in zip(raw,calculator["codes"][1:]):
                a,b=rtrace(rword(codes,X,Y,p),p)
                hist[a][b]+=1
        assert raw==[row["U"],row["V"]]
        assert row["weighted_lifts"]==48
        del calculator["codes"]
    assert examples[0]["fields"][0]["first_differing_bin"] is None
    changed=examples[1]["fields"][0]
    assert changed["first_differing_bin"] is not None
    assert [sum(row) for row in changed["U"]]==[sum(row) for row in changed["V"]]
    return {"census":census,"direct_ring_pairs":48**2,"examples":examples}


def load_mounts():
    contents={}
    for name,digest in INPUTS.items():
        raw=(HERE/name).read_bytes()
        assert sha256(raw).hexdigest()==digest
        contents[name]=json.loads(raw)
    a=next(m for m in contents["e47_realized_partners_receipt.json"]["mounts"] if m["tag"]==182)
    b=next(m for m in contents["e54_prefix_mount_replay_receipt.json"]["mounts"] if m["tag"]==81)
    mounts=[mount("P1",182,(a["shared_H"],*a["partners"])),
            mount("E31",81,(b["H"],b["U"],b["V"]))]
    prior=contents["e56_partial_group_spectra_replay_receipt.json"]
    for m in mounts:
        frozen=next(q for q in prior["mounts"] if (q["class"],q["tag"])==(m["name"],m["tag"]))
        assert m["words"]==tuple(frozen[k] for k in ("H","U","V"))
    return mounts


def main():
    budget=Budget()
    fixtures=control(budget)
    controls_charged=(budget.nodes,budget.word_columns,budget.mount_evaluations)
    mounts=load_mounts()
    sweeps=[]
    cutoff=None
    try:
        for prime in PRIMES:
            active=[m for m in mounts if "first_separating_prime" not in m]
            if not active:
                break
            sweeps.append(sweep(prime,active,budget))
    except Cutoff as reason:
        cutoff={"reason":str(reason),"prime":prime,"active":[m["tag"] for m in active]}
    for m in mounts:
        del m["codes"]
    result={"task":"SP4-CERT-E60 independent","input_sha256":INPUTS,"controls":fixtures,
            "controls_charged_nodes_columns_mounts":controls_charged,"mounts":mounts,"sweeps":sweeps,
            "caps":{"base_pair_nodes":CAP,"evaluated_word_columns":CAP,"mounts_per_node":2,
                    "input_symbols":WORD_CAP,"seconds":SECONDS},
            "base_pair_nodes":budget.nodes,"evaluated_word_columns":budget.word_columns,
            "mounted_base_evaluations":budget.mount_evaluations,
            "expanded_word_max":max(len(w) for m in mounts for w in m["words"]),
            "cutoff":cutoff,"seconds":round(monotonic()-budget.start,6),"python":platform.python_version()}
    print(json.dumps(result,sort_keys=True,separators=(",",":")))


if __name__=="__main__":
    main()
