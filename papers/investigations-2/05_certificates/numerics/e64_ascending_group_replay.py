"""Literal rank-two ascending-group certificate for the frozen native tag 182."""

from hashlib import sha256
import json
from pathlib import Path
import platform
from time import monotonic

from e39_five_boundary_replay import reduce_word

HERE = Path(__file__).parent
WORD_CAP = 15_000
OPERATION_CAP = 50_000
TIME_CAP = 600
PINNED = {
    "e47_realized_partners_receipt.json": "969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6",
    "e51_held_mount_receipt.json": "bafc9887ce31280e3a3584b42629dafc9f10613b4ee6600ee3e9269eea8b363f",
}
# t=x, a=y. In the finite carrier use p,q.
R = "xyXyyyyXyxYXYxYYY"
C = "pqPQ"
W = "qqqpqPQQQQ"
F = ("q", W)
I = (1,0,0,1)


class Budget:
    def __init__(self):
        self.start = monotonic()
        self.operations = 0
        self.max_raw = 0

    def word(self,*parts):
        if self.operations >= OPERATION_CAP or monotonic() - self.start >= TIME_CAP:
            raise RuntimeError("operation or time cap")
        size = sum(map(len,parts))
        if size > WORD_CAP:
            raise RuntimeError("word cap")
        self.operations += 1
        self.max_raw = max(self.max_raw,size)
        raw = "".join(parts)
        # Own reducer acts on the p,q spelling via a letter-for-letter change.
        if "p" in raw.lower() or "q" in raw.lower():
            assert not set(raw) & set("xXyY")
            return reduce_word(raw.translate(str.maketrans("pqPQ","xyXY"))).translate(
                str.maketrans("xyXY","pqPQ"))
        return reduce_word(raw)


def inv(w):
    return w[::-1].swapcase()


def poww(w,n):
    return (w if n>=0 else inv(w))*abs(n)


def comm(a,b,budget):
    return budget.word(a,b,inv(a),inv(b))


def substitute(word,arrows,budget):
    image=dict(zip("pqPQ",(*arrows,*map(inv,arrows))))
    return budget.word(*(image[c] for c in word))


def shell(word):
    i,j=0,len(word)
    while j-i>1 and word[i].swapcase()==word[j-1]:
        i+=1
        j-=1
    return word[:i],word[i:j]


def canonical(word):
    _,w=shell(word)
    return min((w[i:]+w[:i] for i in range(len(w))),default="")


def exponents(word,gens):
    return tuple(word.count(c)-word.count(c.upper()) for c in gens)


def read(name):
    raw=(HERE/name).read_bytes()
    assert sha256(raw).hexdigest()==PINNED[name]
    return json.loads(raw)


def relation(H,budget):
    assert budget.word(H)==H
    g,short=shell(H)
    assert short==R and budget.word(g,R,inv(g))==H
    assert budget.word("qqq",C,"QQQ")==W and comm("p","q",budget)==C
    left="xpXQ"
    right="xqX"+inv(W)
    # Eliminate the two newly named generators in the original free group.
    expansion={"p":"Xyx","q":"y","P":"XYx","Q":"Y","x":"x","X":"X"}
    assert budget.word(*(expansion[c] for c in left))==""
    assert budget.word(*(expansion[c] for c in right))==R
    return {"literal_H":H,"conjugator":g,"cyclic_R":short,
            "relators_after_naming_generators":(left,right),"f_images":F,
            "f_exponent_rows":tuple(exponents(w,"pq") for w in F),
            "f_squared_exponent_rows":tuple(exponents(substitute(w,F,budget),"pq") for w in F)}


def heights(word):
    time=0
    letters=[]
    for c in word:
        if c in "xX":
            time+=1 if c=="x" else -1
        else:
            letters.append((time,c))
    return time,letters


def a_height(h):
    return poww("x",h)+"y"+poww("x",-h)


def in_carrier(word,N,budget):
    time,letters=heights(word)
    powers={-N-1:"p",-N:"q"}
    for h,c in letters:
        assert h>=-N-1
        for i in range(-N+1,h+1):
            if i not in powers:
                powers[i]=substitute(powers[i-1],F,budget)
    offset=budget.word(*(w if c=="y" else inv(w) for h,c in letters for w in (powers[h],)))
    return offset,time,tuple(sorted(powers.items()))


def offsets(U,V,budget):
    s,r=inv(U),inv(V)
    time_data=[heights(w) for w in (s,r)]
    assert all(t==1 for t,_ in time_data)
    spans=[(min(i for i,_ in a),max(i for i,_ in a)) for _,a in time_data]
    N=max(0,-min(lo for lo,hi in spans)-1)
    assert N==1
    certificate=[]
    for name,w,(_,letters),span in zip(("s","r"),(s,r),time_data,spans):
        heights_literal=budget.word(*(a_height(i) if c=="y" else inv(a_height(i)) for i,c in letters),"x")
        assert heights_literal==w
        offset,time,powers=in_carrier(w,N,budget)
        expected_offset=budget.word(w,"X")
        assert in_carrier(expected_offset,N,budget)[0:2]==(offset,0)
        realized=budget.word(substitute(offset,(a_height(-N-1),a_height(-N)),budget),"x")
        assert in_carrier(realized,N,budget)[0:2]==(offset,time)
        certificate.append({"name":name,"positive_word":w,"height_span":span,"height_sequence":letters,
                            "offset":offset,"height_images":powers,
                            "conjugation_images":tuple(budget.word(offset,f,inv(offset)) for f in F)})
    return N,certificate


def matrix_times(L,R,m):
    a,b,c,d=L
    e,f,g,h=R
    return ((a*e+b*g)%m,(a*f+b*h)%m,(c*e+d*g)%m,(c*f+d*h)%m)


def det(A,m):
    return (A[0]*A[3]-A[1]*A[2])%m


def matrix_eval(w,X,Y,m):
    def inverse(A):
        a,b,c,d=A
        assert det(A,m)==1
        return (d,-b%m,-c%m,a)
    lookup=dict(zip("xXyY",(X,inverse(X),Y,inverse(Y))))
    v=I
    for c in w:
        v=matrix_times(v,lookup[c],m)
    assert det(v,m)==1
    return v


def lag_zero(H,U,V,data,budget):
    controls=[]
    for e in (1,-1):
        for k in range(-2,3):
            w=budget.word(poww("q",e),poww(C,k))
            length=len(shell(w)[1])
            expected=1 if k==0 else 4*abs(k)-3 if (k>0)==(e>0) else 4*abs(k)+1
            assert length==expected
            controls.append((e,k,length))
    out=[]
    for e,k in ((1,0),(1,1),(-1,0),(-1,-1)):
        lift=(poww("p",e)+poww("q",k),poww("q",e))
        left=tuple(substitute(w,lift,budget) for w in F)
        right=tuple(substitute(w,F,budget) for w in lift)
        assert left[0]==poww("q",e) and canonical(left[0])==canonical(right[0])
        result={"eta":e,"k":k,"P0_images":lift,"P0_f":left,"f_P0":right,
                "q_cyclic_images":(canonical(left[1]),canonical(right[1]))}
        if e==-1:
            assert canonical(left[1])!=canonical(right[1])
            result["verdict"]="q images have distinct oriented cyclic classes"
        elif k==1:
            h0="qqqqp"
            assert budget.word(h0,"q",inv(h0))==right[0]
            assert left[1]==right[1]==W
            assert set(shell(W)[1])==set("pPqQ") and len(shell(W)[1])==4
            assert exponents(W,"pq")[0]==0 and exponents(inv(h0),"pq")[0]==-1
            result.update(verdict="common conjugator cannot centralize W",
                          reverse_first_conjugator=h0,forced_p_exponent=-1)
        else:
            assert lift==("p","q") and left==right
            w=next(c["witness"] for c in data["signed_candidates"] if c.get("witness"))
            p,X,Y=w["prime"],tuple(w["x"]),tuple(w["y"])
            images=tuple(matrix_eval(d,X,Y,p) for d in (H,U,V))
            assert images==tuple(tuple(w[k]) for k in ("held_image","native_image","control_image"))
            traces=tuple((m[0]+m[3])%p for m in images[1:])
            assert images[0]==I and traces[0]!=traces[1]
            result.update(verdict="identity outer lift commutes, unrestricted inner correction excluded",
                          stable_image="t",prime=p,matrix_X=X,matrix_Y=Y,H_U_V=images,traces=traces)
        out.append(result)
    return controls,out


def main():
    budget=Budget()
    source=next(m for m in read("e47_realized_partners_receipt.json")["mounts"] if m["tag"]==182)
    prior=next(m for m in read("e51_held_mount_receipt.json")["mounts"] if m["tag"]==182)
    H,(U,V)=source["shared_H"],source["partners"]
    assert (H,U,V)==tuple(prior[k] for k in ("held","native_partner","control_partner"))
    proof=relation(H,budget)
    N,offset=offsets(U,V,budget)
    controls,candidates=lag_zero(H,U,V,prior,budget)
    receipt={"task":"SP4-CERT-E64 independent","source_hashes":PINNED,"tag":182,
             "literal_H_U_V":(H,U,V),"relation":proof,"carrier_N":N,"offsets":offset,
             "shear_controls":controls,"lag_zero":candidates,"lag_one":"excluded analytically",
             "residual":"existence of exact shift equivalence of lag at least two on F_1",
             "evaluations_of_earlier_finite_pairs":1,
             "operations":budget.operations,"max_raw":budget.max_raw,
             "seconds":round(monotonic()-budget.start,6),"python":platform.python_version()}
    print(json.dumps(receipt,sort_keys=True,indent=2))


if __name__=="__main__":
    main()
