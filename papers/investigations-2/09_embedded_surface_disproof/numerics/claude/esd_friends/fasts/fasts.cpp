// fasts.cpp -- Rasmussen s-invariant over F_p (p = 2 or an odd prime) from a PD code.
//
// Algorithm: Bar-Natan's scanning ("divide and conquer") algorithm, applied to the FILTERED
// Bar-Natan complex with Frobenius algebra A = F[X]/(X^2 - X), in the category of abstract
// dotted cobordisms (morphisms between loopless matchings = F-combinations of dotted minimal
// cobordisms).  Only q-degree preserving isomorphisms (scalar * identity between equal objects
// with equal q-shift) are cancelled, so every step is a filtered homotopy equivalence.
// Homological truncation (Schuetz 2021): after i crossings only unshifted degrees in
// [n_- - 1 - (n - i), n_- + 1] are kept.  At the end, the filtration on H^0 is read off by
// cancelling the remaining entries in order of increasing filtration jump.
//
// Usage: fasts <pd.json> <p> [options]   (see usage())
#include <bits/stdc++.h>
using namespace std;
typedef uint64_t u64;
typedef uint32_t u32;
typedef int64_t i64;

// ---------------------------------------------------------------- field F_p
static u32 P = 2;
static inline u32 addm(u32 a, u32 b) { u32 c = a + b; return c >= P ? c - P : c; }
static inline u32 mulm(u32 a, u32 b) { return (u32)((u64)a * b % P); }
static inline u32 negm(u32 a) { return a ? P - a : 0; }
static u32 powm(u32 a, u64 e) { u32 r = 1; a %= P; while (e) { if (e & 1) r = mulm(r, a); a = mulm(a, a); e >>= 1; } return r; }
static inline u32 invm(u32 a) { if (a % P == 0) throw runtime_error("inverse of zero"); return powm(a, P - 2); }
static inline u32 sgnm(int e) { return (e & 1) ? P - 1 : 1; }   // (-1)^e in F_p

struct Fail : runtime_error { using runtime_error::runtime_error; };
#define CHECK(c, msg) do { if (!(c)) throw Fail(string("internal check failed: ") + (msg)); } while (0)

static double MAX_MEM_MB = 3000, TIME_LIMIT = 1e18, T_START = 0;
static string STAGE_INFO;
static double rssMB() {
    FILE* f = fopen("/proc/self/statm", "r");
    if (!f) return 0;
    long a = 0, b = 0;
    if (fscanf(f, "%ld %ld", &a, &b) != 2) b = 0;
    fclose(f);
    return b * (double)sysconf(_SC_PAGESIZE) / 1048576.0;
}
static double now();
struct ResourceExceeded : runtime_error { using runtime_error::runtime_error; };
static void resourceCheck() {
    double m = rssMB();
    if (m > MAX_MEM_MB) throw ResourceExceeded("memory limit exceeded (" + to_string((int)m) + " MB) " + STAGE_INFO);
    if (now() - T_START > TIME_LIMIT) throw ResourceExceeded("time limit exceeded " + STAGE_INFO);
}
static double now() { return chrono::duration<double>(chrono::steady_clock::now().time_since_epoch()).count(); }

// ---------------------------------------------------------------- morphisms
// A morphism between two generators with (loopless) matchings S, T on the same N boundary points
// is a combination of dotted minimal cobordisms: one disc per cycle of S u T, each with 0 or 1 dot.
// A term stores the set of dotted cycles as a bitmask: bit = minimal boundary point of the cycle.
#pragma pack(push, 4)
struct Term { u64 mask; u32 coef; };   // 12 bytes
#pragma pack(pop)
// small vector of terms with inline storage for two terms (most morphisms have 1-2 terms)
struct TermVec {
    u32 n, cap;                 // cap == 2 <=> inline storage
    union { Term inl[2]; Term* p; };
    TermVec() : n(0), cap(2) {}
    Term* data() { return cap == 2 ? inl : p; }
    const Term* data() const { return cap == 2 ? inl : p; }
    TermVec(const TermVec& o) : n(0), cap(2) { reserve(o.n); if (o.n) memcpy((void*)data(), o.data(), o.n * sizeof(Term)); n = o.n; }
    TermVec(TermVec&& o) noexcept : n(o.n), cap(o.cap) { if (o.cap == 2) memcpy((void*)inl, o.inl, sizeof(inl)); else { p = o.p; o.cap = 2; } o.n = 0; }
    TermVec& operator=(const TermVec& o) { if (this != &o) { n = 0; reserve(o.n); if (o.n) memcpy((void*)data(), o.data(), o.n * sizeof(Term)); n = o.n; } return *this; }
    TermVec& operator=(TermVec&& o) noexcept {
        if (this != &o) {
            if (cap != 2) free(p);
            n = o.n; cap = o.cap;
            if (o.cap == 2) memcpy((void*)inl, o.inl, sizeof(inl)); else { p = o.p; o.cap = 2; }
            o.n = 0;
        }
        return *this;
    }
    ~TermVec() { if (cap != 2) free(p); }
    void reserve(u32 k) {
        if (k <= cap) return;
        u32 nc = max(k, cap * 2);
        Term* q = (Term*)malloc(nc * sizeof(Term));
        if (!q) throw bad_alloc();
        if (n) memcpy((void*)q, data(), n * sizeof(Term));
        if (cap != 2) free(p);
        p = q; cap = nc;
    }
    void push_back(const Term& t) { Term tt = t; if (n == cap) reserve(n + 1); data()[n++] = tt; }
    void pop_back() { --n; }
    Term& back() { return data()[n - 1]; }
    Term& operator[](size_t i) { return data()[i]; }
    const Term& operator[](size_t i) const { return data()[i]; }
    size_t size() const { return n; }
    bool empty() const { return n == 0; }
    void clear() { n = 0; }
    Term* begin() { return data(); }
    Term* end() { return data() + n; }
    const Term* begin() const { return data(); }
    const Term* end() const { return data() + n; }
};
struct Morph {
    TermVec t;
    void add(u64 mask, u32 c) {
        if (!c) return;
        for (size_t i = 0; i < t.size(); ++i)
            if (t[i].mask == mask) {
                u32 v = addm(t[i].coef, c);
                if (v) t[i].coef = v; else { t[i] = t.back(); t.pop_back(); }
                return;
            }
        t.push_back({mask, c});
    }
    void addAll(const Morph& o) { for (auto& x : o.t) add(x.mask, x.coef); }
    void scale(u32 c) { for (auto& x : t) x.coef = mulm(x.coef, c); }
};

struct Edge { int tgt; Morph m; };
struct Gen { int match; int h; int q; bool alive; vector<Edge> out; vector<int> in; int indeg = 0, outdeg = 0; };

struct Complex {
    int N = 0;                 // number of boundary points (open edge ends)
    vector<int> bnd;           // edge label at each boundary position
    vector<vector<uint8_t>> M; // interned matchings
    unordered_map<string, int> Midx;
    vector<Gen> G;
    int matchId(const uint8_t* m, int n) {
        string key((const char*)m, (size_t)n);
        auto it = Midx.find(key);
        if (it != Midx.end()) return it->second;
        int id = (int)M.size();
        M.emplace_back(m, m + n);
        Midx.emplace(std::move(key), id);
        return id;
    }
    Edge* findEdge(int x, int y) { for (auto& e : G[x].out) if (e.tgt == y) return &e; return nullptr; }
    void removeIn(int y, int x) {   // remove the reference x from in[y] (edge x -> y deleted)
        auto& v = G[y].in;
        for (size_t i = 0; i < v.size(); ++i) if (v[i] == x) { v[i] = v.back(); v.pop_back(); G[y].indeg--; return; }
        CHECK(false, "removeIn");
    }
    void removeOut(int x, int y) {  // remove the edge x -> y from out[x]
        auto& v = G[x].out;
        for (size_t i = 0; i < v.size(); ++i)
            if (v[i].tgt == y) { if (i + 1 != v.size()) v[i] = std::move(v.back()); v.pop_back(); G[x].outdeg--; return; }
        CHECK(false, "removeOut");
    }
    // lazy removal: neighbours keep stale references to x (skipped / purged later), only their
    // alive-degree counters are updated
    void isolate(int x) {
        for (auto& e : G[x].out) if (G[e.tgt].alive) G[e.tgt].indeg--;
        for (int w : G[x].in) if (G[w].alive) G[w].outdeg--;
        vector<Edge>().swap(G[x].out);
        vector<int>().swap(G[x].in);
        G[x].alive = false; G[x].indeg = G[x].outdeg = 0;
    }
    void addEdgeNew(int s, int t, const Morph& m) { G[s].out.push_back({t, m}); G[t].in.push_back(s); G[s].outdeg++; G[t].indeg++; }
    // drop stale references to dead generators from all adjacency lists
    void purge() {
        for (auto& g : G) {
            if (!g.alive) continue;
            size_t k = 0;
            for (size_t i = 0; i < g.out.size(); ++i) if (G[g.out[i].tgt].alive) { if (k != i) g.out[k] = std::move(g.out[i]); ++k; }
            g.out.resize(k);
            k = 0;
            for (size_t i = 0; i < g.in.size(); ++i) if (G[g.in[i]].alive) g.in[k++] = g.in[i];
            g.in.resize(k);
            CHECK((int)g.out.size() == g.outdeg && (int)g.in.size() == g.indeg, "degree counters");
        }
    }
    size_t numAlive() const { size_t k = 0; for (auto& g : G) k += g.alive; return k; }
    size_t numEdges() const { size_t k = 0; for (auto& g : G) k += g.out.size(); return k; }
    size_t numTerms() const { size_t k = 0; for (auto& g : G) for (auto& e : g.out) k += e.m.t.size(); return k; }
};

// cycle labels of the union of two perfect matchings on N points: lab[p] = min point of p's cycle
static inline void cycles2(const uint8_t* A, const uint8_t* B, int N, int* lab) {
    for (int p = 0; p < N; ++p) lab[p] = -1;
    for (int p = 0; p < N; ++p)
        if (lab[p] < 0) { int x = p; do { lab[x] = p; int y = A[x]; lab[y] = p; x = B[y]; } while (x != p); }
}

// Value of a connected undotted surface of genus g with b >= 1 boundary circles, in the dot basis:
//   X^{(x)b} + (-1)^{g+b-1} (1-X)^{(x)b};  coefficient of "dots on the subset S" (|S| = s) is
//   [S = all] + (-1)^{g+b-1+s}.   A component carrying >= 1 dot evaluates to X^{(x)b}.
static inline u32 undottedCoef(int g, int b, int s) { u32 c = sgnm(g + b - 1 + s); if (s == b) c = addm(c, 1); return c; }

struct Stats {
    u64 compositions = 0, eliminations = 0, glueEvals = 0, topos = 0, simplifySteps = 0;
};
static Stats ST;

// Topology of a glued surface, precomputed once per configuration of matchings.
// Component k: inMask = input bits (dotted discs) lying in k, outMask = output bits (its boundary
// circles).  A component with a dot evaluates to "all its circles dotted"; an undotted component
// with b circles and genus g has the expansion  sum_S ([S=all] + (-1)^{g+b-1+|S|}) X^S,
// which is just "no dots" when b = 1 and g is even (trivial components are skipped).
struct Topo {
    int nc = 0;
    u64 inMask[33], outMask[33];
    int nnt = 0; int nt[33]; int eoff[34];
    vector<pair<u64, u32>> ebuf;
};

static void topoFinish(Topo& T, const int* b, const int* g) {
    T.nnt = 0; T.ebuf.clear();
    for (int k = 0; k < T.nc; ++k) {
        if (b[k] == 1 && (g[k] & 1) == 0) continue;
        T.eoff[T.nnt] = (int)T.ebuf.size(); T.nt[T.nnt++] = k;
        u64 cm = T.outMask[k], sub = cm;
        while (true) {
            u32 c = undottedCoef(g[k], b[k], __builtin_popcountll(sub));
            if (c) T.ebuf.push_back({sub, c});
            if (!sub) break;
            sub = (sub - 1) & cm;
        }
    }
    T.eoff[T.nnt] = (int)T.ebuf.size();
}

template <class F> static inline void topoEval(const Topo& T, u64 dots, u32 c0, F&& emit) {
    u64 fixed = 0;
    for (int k = 0; k < T.nc; ++k) if (dots & T.inMask[k]) fixed |= T.outMask[k];
    int idx[33], ni = 0;
    for (int i = 0; i < T.nnt; ++i) if (!(dots & T.inMask[T.nt[i]])) idx[ni++] = i;
    if (ni == 0) { emit(fixed, c0); return; }
    static thread_local vector<pair<u64, u32>> cur, nxt;
    cur.clear(); cur.push_back({fixed, c0});
    for (int a = 0; a < ni; ++a) {
        int i = idx[a];
        nxt.clear();
        for (auto& x : cur)
            for (int e = T.eoff[i]; e < T.eoff[i + 1]; ++e) {
                u32 c = mulm(x.second, T.ebuf[e].second);
                if (c) nxt.push_back({x.first | T.ebuf[e].first, c});
            }
        cur.swap(nxt);
    }
    for (auto& x : cur) emit(x.first, x.second);
}

// ---------------------------------------------------------------- vertical composition
// Topology of g o f for f: A -> B (discs = cycles of A u B, labels lab1) and g: B -> C (lab2).
// Discs are glued along the arcs of B; chi = #discs - #B-arcs; boundary = cycles of A u C.
static void composeTopo(const uint8_t* A, const uint8_t* C, int N, const int* lab1, const int* lab2, Topo& T) {
    ++ST.topos;
    int lab3[64]; cycles2(A, C, N, lab3);
    int par[64]; for (int p = 0; p < N; ++p) par[p] = p;
    auto find = [&](int x) { while (par[x] != x) { par[x] = par[par[x]]; x = par[x]; } return x; };
    auto unite = [&](int a, int b) { a = find(a); b = find(b); if (a != b) par[a] = b; };
    for (int p = 0; p < N; ++p) { unite(p, lab1[p]); unite(p, lab2[p]); }
    int cid[64]; for (int p = 0; p < N; ++p) cid[p] = -1;
    int nc = 0, n1[33], n2[33], np[33], b[33], g[33];
    for (int p = 0; p < N; ++p) {
        int r = find(p);
        if (cid[r] < 0) { cid[r] = nc; T.inMask[nc] = T.outMask[nc] = 0; n1[nc] = n2[nc] = np[nc] = 0; ++nc; }
        int k = cid[r];
        T.inMask[k] |= 1ULL << p; np[k]++;
        if (lab1[p] == p) n1[k]++;
        if (lab2[p] == p) n2[k]++;
        if (lab3[p] == p) T.outMask[k] |= 1ULL << p;
    }
    T.nc = nc;
    for (int k = 0; k < nc; ++k) {
        int chi = n1[k] + n2[k] - np[k] / 2;
        b[k] = __builtin_popcountll(T.outMask[k]);
        int tg = 2 - b[k] - chi;
        CHECK(b[k] >= 1 && tg >= 0 && !(tg & 1), "bad topology in compose");
        g[k] = tg / 2;
    }
    topoFinish(T, b, g);
}

// out += factor * (g o f) given the precomputed topology
static inline void composeEval(const Topo& T, int N, const Morph& f, const Morph& g, u32 factor, Morph& out) {
    ++ST.compositions;
    if (N == 0) {
        for (auto& a : f.t) for (auto& b : g.t) out.add(0, mulm(mulm(a.coef, b.coef), factor));
        return;
    }
    for (auto& a : f.t)
        for (auto& b : g.t) {
            u32 c0 = mulm(mulm(a.coef, b.coef), factor);
            if (!c0) continue;
            topoEval(T, a.mask | b.mask, c0, [&](u64 w, u32 c) { out.add(w, c); });
        }
}

// convenience (used by the checks): out += factor * (g o f)
static void composeInto(const uint8_t* A, const uint8_t* B, const uint8_t* C, int N,
                        const int* lab1, const int* lab2, const Morph& f, const Morph& g, u32 factor, Morph& out) {
    (void)B;
    Topo T;
    if (N) composeTopo(A, C, N, lab1, lab2, T);
    composeEval(T, N, f, g, factor, out);
}

// ---------------------------------------------------------------- tensoring with a crossing
// slots 0..3 = PD entries (a,b,c,d) (counterclockwise from the incoming under-strand).
// 0-smoothing joins a-b and c-d, 1-smoothing joins a-d and b-c.
static const int SM[2][4] = {{1, 0, 3, 2}, {3, 2, 1, 0}};

struct ObjInfo { int newMatch = -1; int nloops = 0; int loopRep[4]; int8_t loopOf[72]; };

// output word of a glue evaluation: bits 0..55 = dots on cycles of (new source u new target)
// (bit = minimal new position of the cycle), bits 56,57 = decorations X on source loops,
// bits 58,59 = decorations X on target loops.
static const int SRC_SHIFT = 56, TGT_SHIFT = 58;

struct Gluer {
    int N = 0, T = 0, NN = 0;
    int gp[72], newPos[72], pointOf[72];
    Complex* C = nullptr; Complex* D = nullptr;
    vector<ObjInfo> info;

    ObjInfo& get(int m, int s) {
        ObjInfo& o = info[(size_t)m * 2 + s];
        if (o.newMatch >= 0) return o;
        const uint8_t* A = C->M[m].data();
        auto obj = [&](int x) { return x < N ? (int)A[x] : N + SM[s][x - N]; };
        uint8_t nm[64]; bool vis[72]; for (int x = 0; x < T; ++x) vis[x] = false;
        for (int j = 0; j < NN; ++j) {
            int x0 = pointOf[j];
            if (vis[x0]) continue;
            int x = x0, end; vis[x] = true;
            while (true) { int y = obj(x); vis[y] = true; if (gp[y] < 0) { end = y; break; } x = gp[y]; vis[x] = true; }
            int j2 = newPos[end]; CHECK(j2 >= 0 && j2 != j, "path end");
            nm[j] = (uint8_t)j2; nm[j2] = (uint8_t)j;
        }
        o.nloops = 0;
        for (int x = 0; x < T; ++x) o.loopOf[x] = -1;
        for (int x = 0; x < T; ++x)
            if (!vis[x]) {
                int l = o.nloops++; CHECK(l < 2, "more than two loops");
                o.loopRep[l] = x;
                int z = x;
                do { vis[z] = true; o.loopOf[z] = (int8_t)l; int w = obj(z); vis[w] = true; o.loopOf[w] = (int8_t)l; z = gp[w]; CHECK(z >= 0, "loop gp"); } while (z != x);
            }
        o.newMatch = D->matchId(nm, NN);
        return o;
    }

    // Topology of the glued cobordism (A u a) -> (B u b): old part = dotted minimal cobordism
    // A -> B (discs = cycles of A u B), crossing part = identity strips of smoothing sa (sa == sb)
    // or the saddle disc (sa=0, sb=1).  Discs are glued along the vertical segments at the shared
    // edge-ends; chi = #discs - #glued segments.  Boundary circles: cycles of the new source and
    // target matchings, plus the closed loops of the source and of the target.
    void topo(const uint8_t* A, const uint8_t* B, int sa, int sb, const ObjInfo& oS, const ObjInfo& oT, Topo& Tp) {
        ++ST.topos;
        int labAB[64]; if (N) cycles2(A, B, N, labAB);
        int disc[72];
        for (int x = 0; x < N; ++x) disc[x] = labAB[x];
        for (int j = 0; j < 4; ++j) disc[N + j] = (sa == sb) ? N + min(j, SM[sa][j]) : N;
        int par[72]; for (int x = 0; x < T; ++x) par[x] = x;
        auto find = [&](int x) { while (par[x] != x) { par[x] = par[par[x]]; x = par[x]; } return x; };
        for (int x = 0; x < T; ++x) if (gp[x] > x) { int a = find(disc[x]), b = find(disc[gp[x]]); if (a != b) par[a] = b; }
        int cid[72]; for (int x = 0; x < T; ++x) cid[x] = -1;
        int nc = 0, ndisc[40], nglue[40];
        for (int x = 0; x < T; ++x)
            if (disc[x] == x) {
                int r = find(x);
                if (cid[r] < 0) { CHECK(nc < 33, "too many components"); cid[r] = nc; ndisc[nc] = nglue[nc] = 0; Tp.inMask[nc] = Tp.outMask[nc] = 0; ++nc; }
                ndisc[cid[r]]++;
            }
        for (int x = 0; x < T; ++x) if (gp[x] > x) nglue[cid[find(disc[x])]]++;
        for (int x = 0; x < N; ++x) Tp.inMask[cid[find(disc[x])]] |= 1ULL << x;
        if (NN) {
            int lab3[64]; cycles2(D->M[oS.newMatch].data(), D->M[oT.newMatch].data(), NN, lab3);
            for (int j = 0; j < NN; ++j) if (lab3[j] == j) Tp.outMask[cid[find(disc[pointOf[j]])]] |= 1ULL << j;
        }
        for (int l = 0; l < oS.nloops; ++l) Tp.outMask[cid[find(disc[oS.loopRep[l]])]] |= 1ULL << (SRC_SHIFT + l);
        for (int l = 0; l < oT.nloops; ++l) Tp.outMask[cid[find(disc[oT.loopRep[l]])]] |= 1ULL << (TGT_SHIFT + l);
        Tp.nc = nc;
        int b[40], g[40];
        for (int k = 0; k < nc; ++k) {
            b[k] = __builtin_popcountll(Tp.outMask[k]);
            int chi = ndisc[k] - nglue[k], tg = 2 - b[k] - chi;
            CHECK(b[k] >= 1 && tg >= 0 && !(tg & 1), "bad topology in glue");
            g[k] = tg / 2;
        }
        topoFinish(Tp, b, g);
    }

    // entries between delooped copies: index sigma*4 + tau
    struct Acc {
        Morph m[16]; int used[16]; int nu = 0;
        void reset() { for (int i = 0; i < nu; ++i) m[used[i]].t.clear(); nu = 0; }
        void add(int s, int t, u64 mask, u32 c) {
            int k = s * 4 + t;
            if (m[k].t.empty()) { bool found = false; for (int i = 0; i < nu; ++i) if (used[i] == k) { found = true; break; } if (!found) used[nu++] = k; }
            m[k].add(mask, c);
        }
    };

    // Delooping: circle = empty{+1} (+) empty{-1} via the basis (1, X) of A.  Target loop decorated
    // 1 -> copy +1 (bit 0), decorated X -> copy -1 (bit 1).  Source loop decorated 1 -> only from
    // copy -1 (eps(1*1)=0, eps(1*X)=1), decorated X -> from both copies (eps(X)=eps(X*X)=1).
    void evalTerms(const Topo& Tp, const Morph& phi, u32 factor, const ObjInfo& oS, Acc& acc) {
        ++ST.glueEvals;
        int fullS = (1 << oS.nloops) - 1;
        for (auto& t : phi.t) {
            u32 c0 = mulm(t.coef, factor);
            if (!c0) continue;
            topoEval(Tp, t.mask, c0, [&](u64 w, u32 c) {
                u64 newMask = w & ((1ULL << SRC_SHIFT) - 1);
                int srcDec = (int)((w >> SRC_SHIFT) & 3), tgtDec = (int)((w >> TGT_SHIFT) & 3);
                int req = fullS & ~srcDec, fr = srcDec;
                for (int sub = fr;; sub = (sub - 1) & fr) { acc.add(req | sub, tgtDec, newMask, c); if (sub == 0) break; }
            });
        }
    }
};

struct Opts {
    bool verbose = false, check = false, noTrunc = false, laCheck = true, stats = false, noReduce = false, noSlack = false;
    int tries = -1; u64 seed = 12345;
    string orderFile;
};

static Complex addCrossing(Complex& C, const array<int, 4>& lab, int lo, int hi) {
    Gluer gl;
    int N = C.N, T = N + 4;
    CHECK(T <= 56, "girth too large (more than 52 open ends)");
    gl.N = N; gl.T = T; gl.C = &C;
    for (int x = 0; x < T; ++x) gl.gp[x] = -1;
    for (int j = 0; j < 4; ++j) for (int k = j + 1; k < 4; ++k) if (lab[j] == lab[k]) { gl.gp[N + j] = N + k; gl.gp[N + k] = N + j; }
    for (int j = 0; j < 4; ++j)
        if (gl.gp[N + j] < 0)
            for (int p = 0; p < N; ++p) if (C.bnd[p] == lab[j]) { gl.gp[N + j] = p; gl.gp[p] = N + j; break; }
    Complex D;
    int NN = 0;
    for (int x = 0; x < T; ++x) {
        gl.newPos[x] = -1;
        if (gl.gp[x] < 0) { gl.newPos[x] = NN; gl.pointOf[NN] = x; D.bnd.push_back(x < N ? C.bnd[x] : lab[x - N]); ++NN; }
    }
    D.N = NN; gl.NN = NN; gl.D = &D;
    gl.info.assign(C.M.size() * 2, ObjInfo());
    int nOld = (int)C.G.size();
    vector<int> base((size_t)nOld * 2, -1);
    for (int x = 0; x < nOld; ++x) {
        const Gen& g = C.G[x];
        if (!g.alive) continue;
        for (int s = 0; s < 2; ++s) {
            int h = g.h + s;
            if (h < lo || h > hi) continue;
            ObjInfo& o = gl.get(g.match, s);
            base[(size_t)x * 2 + s] = (int)D.G.size();
            for (int e = 0; e < (1 << o.nloops); ++e)
                D.G.push_back(Gen{o.newMatch, h, g.q + s + o.nloops - 2 * __builtin_popcount(e), true, {}, {}});
        }
    }
    auto flush = [&](Gluer::Acc& acc, int bs, int bt, u32 scale) {
        for (int i = 0; i < acc.nu; ++i) {
            int k = acc.used[i];
            Morph& m = acc.m[k];
            if (m.t.empty()) continue;
            int s = bs + k / 4, t = bt + k % 4;
            D.addEdgeNew(s, t, m);
            if (scale != 1) D.G[s].out.back().m.scale(scale);
        }
    };
    Topo Tp;
    Gluer::Acc acc;
    // (a) old differential tensored with the identity of each smoothing; grouped by matching pair
    {
        struct OE { int mx, my, x, y; const Morph* m; };
        vector<OE> oes;
        for (int x = 0; x < nOld; ++x) {
            const Gen& g = C.G[x];
            if (!g.alive) continue;
            for (auto& e : g.out) oes.push_back({g.match, C.G[e.tgt].match, x, e.tgt, &e.m});
        }
        sort(oes.begin(), oes.end(), [](const OE& a, const OE& b) { return a.mx < b.mx || (a.mx == b.mx && a.my < b.my); });
        for (size_t a = 0; a < oes.size();) {
            size_t b = a;
            while (b < oes.size() && oes[b].mx == oes[a].mx && oes[b].my == oes[a].my) ++b;
            for (int s = 0; s < 2; ++s) {
                bool any = false;
                for (size_t i = a; i < b && !any; ++i) any = base[(size_t)oes[i].x * 2 + s] >= 0 && base[(size_t)oes[i].y * 2 + s] >= 0;
                if (!any) continue;
                ObjInfo& oS = gl.get(oes[a].mx, s);
                ObjInfo& oT = gl.get(oes[a].my, s);
                gl.topo(C.M[oes[a].mx].data(), C.M[oes[a].my].data(), s, s, oS, oT, Tp);
                for (size_t i = a; i < b; ++i) {
                    int bx = base[(size_t)oes[i].x * 2 + s], by = base[(size_t)oes[i].y * 2 + s];
                    if (bx < 0 || by < 0) continue;
                    acc.reset();
                    gl.evalTerms(Tp, *oes[i].m, 1, oS, acc);
                    flush(acc, bx, by, 1);
                }
            }
            a = b;
        }
    }
    // (b) the saddle, with Koszul sign (-1)^h; evaluated once per matching
    {
        Morph id; id.t.push_back({0, 1});
        vector<int> cacheIdx(C.M.size(), -1);
        vector<Gluer::Acc> cache;
        cache.reserve(64);
        for (int x = 0; x < nOld; ++x) {
            const Gen& g = C.G[x];
            if (!g.alive) continue;
            int b0 = base[(size_t)x * 2], b1 = base[(size_t)x * 2 + 1];
            if (b0 < 0 || b1 < 0) continue;
            if (cacheIdx[g.match] < 0) {
                cacheIdx[g.match] = (int)cache.size();
                cache.emplace_back();
                ObjInfo& oS = gl.get(g.match, 0);
                ObjInfo& oT = gl.get(g.match, 1);
                gl.topo(C.M[g.match].data(), C.M[g.match].data(), 0, 1, oS, oT, Tp);
                gl.evalTerms(Tp, id, 1, oS, cache.back());
            }
            flush(cache[cacheIdx[g.match]], b0, b1, sgnm(g.h));
        }
    }
    return D;
}

// ---------------------------------------------------------------- Gaussian elimination
static bool isIso(const Complex& C, int x, int y, const Morph& m) {
    const Gen& a = C.G[x]; const Gen& b = C.G[y];
    if (a.match != b.match || a.q != b.q) return false;
    CHECK(m.t.size() == 1 && m.t[0].mask == 0, "filtration violated: non-identity entry between equal objects of equal q");
    return true;
}

// cancel the entry b1 -> b2, which must be c * identity (or a nonzero scalar when N == 0):
// for every d -> b2 (d != b1) and b1 -> e (e != b2) add  -c^{-1} (b1->e) o (d->b2)  to d -> e.
static vector<int> POS;     // POS[e] = index of the edge d -> e in out[d] while d is processed, else -1
static vector<int> MSLOT;   // scratch index by matching id
static void eliminate(Complex& C, int b1, int b2, vector<pair<int, int>>* work, bool allEdges) {
    ++ST.eliminations;
    Edge* pe = C.findEdge(b1, b2);
    CHECK(pe && pe->m.t.size() == 1 && pe->m.t[0].mask == 0, "eliminate: entry is not a scalar identity");
    u32 f = negm(invm(pe->m.t[0].coef));
    int N = C.N;
    const uint8_t* O = C.M[C.G[b1].match].data();
    static thread_local vector<pair<int, Morph>> dl, gl;
    dl.clear(); gl.clear();
    for (int d : C.G[b2].in) if (d != b1 && C.G[d].alive) { Edge* e = C.findEdge(d, b2); CHECK(e, "in-list without edge"); dl.push_back({d, e->m}); }
    for (auto& e : C.G[b1].out) if (e.tgt != b2 && C.G[e.tgt].alive) gl.push_back({e.tgt, e.m});
    C.isolate(b1); C.isolate(b2);
    if (dl.empty() || gl.empty()) return;
    if (POS.size() < C.G.size()) POS.resize(C.G.size(), -1);
    if (MSLOT.size() < C.M.size()) MSLOT.resize(C.M.size(), -1);
    // distinct matchings among sources and targets; topology once per pair of matchings
    static thread_local vector<int> dmi, gmi, dms, gms, lab1, lab2, stamp;
    static thread_local vector<Topo> topos;
    static int stampCounter = 0;
    dmi.resize(dl.size()); gmi.resize(gl.size()); dms.clear(); gms.clear();
    for (size_t i = 0; i < dl.size(); ++i) { int m = C.G[dl[i].first].match; if (MSLOT[m] < 0) { MSLOT[m] = (int)dms.size(); dms.push_back(m); } dmi[i] = MSLOT[m]; }
    for (int m : dms) MSLOT[m] = -1;
    for (size_t j = 0; j < gl.size(); ++j) { int m = C.G[gl[j].first].match; if (MSLOT[m] < 0) { MSLOT[m] = (int)gms.size(); gms.push_back(m); } gmi[j] = MSLOT[m]; }
    for (int m : gms) MSLOT[m] = -1;
    int NS = max(N, 1);
    size_t nd = dms.size(), ng = gms.size();
    lab1.resize(nd * NS); lab2.resize(ng * NS);
    if (N) {
        for (size_t i = 0; i < nd; ++i) cycles2(C.M[dms[i]].data(), O, N, &lab1[i * NS]);
        for (size_t j = 0; j < ng; ++j) cycles2(O, C.M[gms[j]].data(), N, &lab2[j * NS]);
    }
    if (topos.size() < nd * ng) { topos.resize(nd * ng); stamp.resize(nd * ng, 0); }
    if (++stampCounter == INT_MAX) { stampCounter = 1; fill(stamp.begin(), stamp.end(), 0); }
    static thread_local Morph r;
    for (size_t i = 0; i < dl.size(); ++i) {
        int d = dl[i].first;
        auto& outd = C.G[d].out;
        for (size_t k = 0; k < outd.size();) {   // purge stale entries while indexing
            if (!C.G[outd[k].tgt].alive) { if (k + 1 != outd.size()) outd[k] = std::move(outd.back()); outd.pop_back(); continue; }
            POS[outd[k].tgt] = (int)k; ++k;
        }
        for (size_t j = 0; j < gl.size(); ++j) {
            int e = gl[j].first;
            size_t ti = (size_t)dmi[i] * ng + gmi[j];
            if (N && stamp[ti] != stampCounter) {
                composeTopo(C.M[dms[dmi[i]]].data(), C.M[gms[gmi[j]]].data(), N, &lab1[dmi[i] * NS], &lab2[gmi[j] * NS], topos[ti]);
                stamp[ti] = stampCounter;
            }
            r.t.clear();
            composeEval(topos[ti], N, dl[i].second, gl[j].second, f, r);
            if (r.t.empty()) continue;
            int k = POS[e];
            if (k >= 0) {
                Morph& m = outd[k].m;
                m.addAll(r);
                if (m.t.empty()) {
                    C.removeIn(e, d);
                    POS[e] = -1;
                    if ((size_t)k + 1 != outd.size()) { outd[k] = std::move(outd.back()); POS[outd[k].tgt] = k; }
                    outd.pop_back();
                    C.G[d].outdeg--;
                } else if (work && (allEdges || isIso(C, d, e, m))) work->push_back({d, e});
            } else {
                bool iso = work && (allEdges || isIso(C, d, e, r));
                C.addEdgeNew(d, e, r);
                POS[e] = (int)outd.size() - 1;
                if (iso) work->push_back({d, e});
            }
        }
        for (auto& ed : outd) POS[ed.tgt] = -1;
    }
}

static int SIMPLIFY_MODE = 1;  // 0 = FIFO, 1 = Markowitz (smallest fill-in product first)
static void simplify(Complex& C) {
    vector<pair<int, int>> work;
    for (int x = 0; x < (int)C.G.size(); ++x)
        if (C.G[x].alive) for (auto& e : C.G[x].out) if (isIso(C, x, e.tgt, e.m)) work.push_back({x, e.tgt});
    if (SIMPLIFY_MODE == 0) {
        size_t head = 0;
        while (head < work.size()) {
            auto pr = work[head++];
            if (!C.G[pr.first].alive || !C.G[pr.second].alive) continue;
            Edge* e = C.findEdge(pr.first, pr.second);
            if (!e || !isIso(C, pr.first, pr.second, e->m)) continue;
            eliminate(C, pr.first, pr.second, &work, false);
            if (head > (1u << 20) && head * 2 > work.size()) { work.erase(work.begin(), work.begin() + head); head = 0; }
        }
        C.purge();
        return;
    }
    typedef tuple<u64, int, int> T3;
    priority_queue<T3, vector<T3>, greater<T3>> pq;
    auto cost = [&](int x, int y) -> u64 { return (u64)(C.G[y].indeg - 1) * (u64)(C.G[x].outdeg - 1); };
    for (auto& pr : work) pq.push(T3(cost(pr.first, pr.second), pr.first, pr.second));
    work.clear();
    while (!pq.empty()) {
        auto [c, x, y] = pq.top(); pq.pop();
        if (!C.G[x].alive || !C.G[y].alive) continue;
        Edge* e = C.findEdge(x, y);
        if (!e || !isIso(C, x, y, e->m)) continue;
        u64 c2 = cost(x, y);
        if (c2 > c) { pq.push(T3(c2, x, y)); continue; }
        work.clear();
        eliminate(C, x, y, &work, false);
        for (auto& w : work) pq.push(T3(cost(w.first, w.second), w.first, w.second));
        if ((++ST.simplifySteps & 1023) == 0) resourceCheck();
    }
    C.purge();
}

static void compact(Complex& C) {
    C.purge();
    vector<int> nid(C.G.size(), -1);
    int k = 0;
    for (size_t x = 0; x < C.G.size(); ++x) if (C.G[x].alive) nid[x] = k++;
    // matchings in use
    vector<int> mid(C.M.size(), -1);
    vector<vector<uint8_t>> NM;
    vector<Gen> NG; NG.reserve(k);
    for (size_t x = 0; x < C.G.size(); ++x) {
        if (!C.G[x].alive) continue;
        Gen g = std::move(C.G[x]);
        if (mid[g.match] < 0) { mid[g.match] = (int)NM.size(); NM.push_back(C.M[g.match]); }
        g.match = mid[g.match];
        for (auto& e : g.out) e.tgt = nid[e.tgt];
        for (auto& w : g.in) w = nid[w];
        g.out.shrink_to_fit(); g.in.shrink_to_fit();
        NG.push_back(std::move(g));
    }
    C.G.swap(NG);
    C.M.swap(NM);
    unordered_map<string, int>().swap(C.Midx);   // not needed any more for this stage
}


static void dumpStats(Complex& C, int nminus) {
    map<int, size_t> gensByDeg; map<int, size_t> edgesByDeg; map<int, size_t> termsByJump;
    int N = C.N;
    for (auto& g : C.G) {
        if (!g.alive) continue;
        gensByDeg[g.h - nminus]++;
        edgesByDeg[g.h - nminus] += g.out.size();
        for (auto& e : g.out) {
            const Gen& h = C.G[e.tgt];
            int lab[64]; int ncyc = 0;
            if (N) { cycles2(C.M[g.match].data(), C.M[h.match].data(), N, lab); for (int p = 0; p < N; ++p) ncyc += lab[p] == p; }
            for (auto& t : e.m.t) termsByJump[ncyc - N / 2 - 2 * __builtin_popcountll(t.mask) + h.q - g.q]++;
        }
    }
    fprintf(stderr, "   gens/deg:"); for (auto& kv : gensByDeg) fprintf(stderr, " %d:%zu", kv.first, kv.second);
    fprintf(stderr, "\n   edges/srcdeg:"); for (auto& kv : edgesByDeg) fprintf(stderr, " %d:%zu", kv.first, kv.second);
    fprintf(stderr, "\n   terms/jump:"); for (auto& kv : termsByJump) fprintf(stderr, " %d:%zu", kv.first, kv.second);
    fprintf(stderr, "\n");
}


// ---------------------------------------------------------------- boundary-degree reduction
// Generators in the lowest window degree lo have no incoming arrows.  For generators x_i, x_j in
// degree lo with the same matching and q_j >= q_i, replacing row(x_i) by row(x_i) - c*row(x_j) is
// the differential after the filtered automorphism x_i -> x_i + c*x_j (identity cobordism of
// degree q_j - q_i >= 0).  A generator whose row becomes zero is a direct summand concentrated in
// degree lo, i.e. in final degrees <= -1, and is dropped.  Dually, in the top degree hi
// (no outgoing arrows) columns of equal matching are reduced against columns of smaller or equal q,
// and generators that end up with no incoming arrows (final degrees >= +1) are dropped.
struct Coord {
    int g; u64 mask;
    bool operator<(const Coord& o) const { return g < o.g || (g == o.g && mask < o.mask); }
    bool operator==(const Coord& o) const { return g == o.g && mask == o.mask; }
};
struct CoordHash { size_t operator()(const Coord& c) const { return std::hash<u64>()(c.mask * 0x9E3779B97F4A7C15ULL ^ (u64)(unsigned)c.g); } };
typedef vector<pair<Coord, u32>> SVec;

static void axpyS(SVec& v, u32 c, const SVec& w, SVec& tmp) {   // v += c * w
    tmp.clear();
    size_t i = 0, j = 0;
    while (i < v.size() || j < w.size()) {
        if (j >= w.size() || (i < v.size() && v[i].first < w[j].first)) tmp.push_back(v[i++]);
        else if (i >= v.size() || w[j].first < v[i].first) { u32 x = mulm(c, w[j].second); if (x) tmp.push_back({w[j].first, x}); ++j; }
        else { u32 x = addm(v[i].second, mulm(c, w[j].second)); if (x) tmp.push_back({v[i].first, x}); ++i; ++j; }
    }
    v.swap(tmp);
}

static size_t reduceBoundary(Complex& C, int deg, bool bottom) {
    unordered_map<int, vector<int>> groups;
    for (int x = 0; x < (int)C.G.size(); ++x) if (C.G[x].alive && C.G[x].h == deg) groups[C.G[x].match].push_back(x);
    size_t dropped = 0;
    SVec v, tmp;
    for (auto& kv : groups) {
        auto& grp = kv.second;
        if (bottom) stable_sort(grp.begin(), grp.end(), [&](int a, int b) { return C.G[a].q > C.G[b].q; });
        else stable_sort(grp.begin(), grp.end(), [&](int a, int b) { return C.G[a].q < C.G[b].q; });
        vector<SVec> basis;
        unordered_map<Coord, int, CoordHash> piv;
        for (int x : grp) {
            v.clear();
            if (bottom) { for (auto& e : C.G[x].out) if (C.G[e.tgt].alive) for (auto& t : e.m.t) v.push_back({Coord{e.tgt, t.mask}, t.coef}); }
            else { for (int w : C.G[x].in) if (C.G[w].alive) { Edge* e = C.findEdge(w, x); for (auto& t : e->m.t) v.push_back({Coord{w, t.mask}, t.coef}); } }
            sort(v.begin(), v.end(), [](const pair<Coord, u32>& a, const pair<Coord, u32>& b) { return a.first < b.first; });
            bool changed = false;
            while (!v.empty()) {
                auto it = piv.find(v[0].first);
                if (it == piv.end()) break;
                const SVec& b = basis[it->second];
                u32 c = negm(mulm(v[0].second, invm(b[0].second)));
                axpyS(v, c, b, tmp);
                changed = true;
            }
            if (v.empty()) { C.isolate(x); ++dropped; continue; }
            if (changed) {
                if (bottom) {
                    for (auto& e : C.G[x].out) if (C.G[e.tgt].alive) C.removeIn(e.tgt, x);
                    C.G[x].out.clear(); C.G[x].outdeg = 0;
                    for (size_t i = 0; i < v.size();) {
                        int y = v[i].first.g; Morph m;
                        while (i < v.size() && v[i].first.g == y) { m.t.push_back({v[i].first.mask, v[i].second}); ++i; }
                        C.addEdgeNew(x, y, m);
                    }
                } else {
                    for (int w : C.G[x].in) if (C.G[w].alive) C.removeOut(w, x);
                    C.G[x].in.clear(); C.G[x].indeg = 0;
                    for (size_t i = 0; i < v.size();) {
                        int w = v[i].first.g; Morph m;
                        while (i < v.size() && v[i].first.g == w) { m.t.push_back({v[i].first.mask, v[i].second}); ++i; }
                        C.addEdgeNew(w, x, m);
                    }
                }
            }
            piv[v[0].first] = (int)basis.size();
            basis.push_back(v);
        }
    }
    return dropped;
}

// ---------------------------------------------------------------- consistency checks (--check)
static void checkComplex(Complex& C, const char* where) {
    int N = C.N;
    for (int x = 0; x < (int)C.G.size(); ++x) {
        Gen& g = C.G[x];
        if (!g.alive) { CHECK(g.out.empty() && g.in.empty(), "dead gen with edges"); continue; }
        for (auto& e : g.out) {
            Gen& h = C.G[e.tgt];
            CHECK(h.alive, "edge to dead gen");
            CHECK(h.h == g.h + 1, "edge degree");
            CHECK(!e.m.t.empty(), "empty edge");
            CHECK(find(h.in.begin(), h.in.end(), x) != h.in.end(), "in-list missing");
            int lab[64]; int ncyc = 0;
            if (N) { cycles2(C.M[g.match].data(), C.M[h.match].data(), N, lab); for (int p = 0; p < N; ++p) ncyc += lab[p] == p; }
            for (auto& t : e.m.t) {
                for (int p = 0; p < N; ++p) if ((t.mask >> p) & 1) CHECK(lab[p] == p, "dot not on a cycle label");
                CHECK((t.mask >> max(N, 0)) == 0 || N == 64, "dot outside range");
                int deg = ncyc - N / 2 - 2 * __builtin_popcountll(t.mask) + h.q - g.q;
                if (deg < 0 || (deg & 1)) {
                    fprintf(stderr, "[%s] bad filtration degree %d on edge %d->%d\n", where, deg, x, e.tgt);
                    CHECK(false, "filtration degree");
                }
            }
        }
        for (int w : g.in) CHECK(C.G[w].alive && C.findEdge(w, x), "in-list stale");
    }
    // d^2 = 0
    for (int x = 0; x < (int)C.G.size(); ++x) {
        Gen& g = C.G[x];
        if (!g.alive) continue;
        map<int, Morph> acc;
        for (auto& e : g.out) {
            int y = e.tgt;
            int lab1[64]; if (N) cycles2(C.M[g.match].data(), C.M[C.G[y].match].data(), N, lab1);
            for (auto& e2 : C.G[y].out) {
                int z = e2.tgt;
                int lab2[64]; if (N) cycles2(C.M[C.G[y].match].data(), C.M[C.G[z].match].data(), N, lab2);
                composeInto(C.M[g.match].data(), C.M[C.G[y].match].data(), C.M[C.G[z].match].data(), N, lab1, lab2, e.m, e2.m, 1, acc[z]);
            }
        }
        for (auto& kv : acc) if (!kv.second.t.empty()) { fprintf(stderr, "[%s] d^2 != 0 at %d -> %d\n", where, x, kv.first); CHECK(false, "d^2 = 0"); }
    }
}

// ---------------------------------------------------------------- final step: filtration on H^0
static int rankRows(vector<vector<u32>> rows, int ncols) {
    int r = 0;
    for (int c = 0; c < ncols && r < (int)rows.size(); ++c) {
        int piv = -1;
        for (int i = r; i < (int)rows.size(); ++i) if (rows[i][c]) { piv = i; break; }
        if (piv < 0) continue;
        swap(rows[r], rows[piv]);
        u32 inv = invm(rows[r][c]);
        for (int k = c; k < ncols; ++k) rows[r][k] = mulm(rows[r][k], inv);
        for (int i = 0; i < (int)rows.size(); ++i)
            if (i != r && rows[i][c]) { u32 f = negm(rows[i][c]); for (int k = c; k < ncols; ++k) if (rows[r][k]) rows[i][k] = addm(rows[i][k], mulm(f, rows[r][k])); }
        ++r;
    }
    return r;
}

// kernel basis of the matrix A (rows x ncols), as vectors of length ncols
static vector<vector<u32>> kernel(vector<vector<u32>> A, int ncols) {
    int r = 0; vector<int> pivcol;
    for (int c = 0; c < ncols && r < (int)A.size(); ++c) {
        int piv = -1;
        for (int i = r; i < (int)A.size(); ++i) if (A[i][c]) { piv = i; break; }
        if (piv < 0) continue;
        swap(A[r], A[piv]);
        u32 inv = invm(A[r][c]);
        for (int k = c; k < ncols; ++k) A[r][k] = mulm(A[r][k], inv);
        for (int i = 0; i < (int)A.size(); ++i)
            if (i != r && A[i][c]) { u32 f = negm(A[i][c]); for (int k = c; k < ncols; ++k) if (A[r][k]) A[i][k] = addm(A[i][k], mulm(f, A[r][k])); }
        pivcol.push_back(c); ++r;
    }
    vector<char> isPiv(ncols, 0); for (int c : pivcol) isPiv[c] = 1;
    vector<vector<u32>> ker;
    for (int fcol = 0; fcol < ncols; ++fcol) {
        if (isPiv[fcol]) continue;
        vector<u32> v(ncols, 0); v[fcol] = 1;
        for (int i = 0; i < (int)pivcol.size(); ++i) v[pivcol[i]] = negm(A[i][fcol]);
        ker.push_back(v);
    }
    return ker;
}

struct FinalResult { int s; int qlo, qhi; int laS = INT_MIN; size_t c0, cm1, c1; };

static FinalResult finalS(Complex& C, int nplus, int nminus, bool laCheck, bool verbose) {
    CHECK(C.N == 0, "final complex has boundary");
    int shiftQ = nplus - 2 * nminus;
    vector<int> Cm, C0, C1;
    for (int x = 0; x < (int)C.G.size(); ++x) {
        if (!C.G[x].alive) continue;
        int hf = C.G[x].h - nminus;
        CHECK(hf >= -1 && hf <= 1, "final degree outside window");
        (hf == -1 ? Cm : hf == 0 ? C0 : C1).push_back(x);
        for (auto& e : C.G[x].out) CHECK(C.G[e.tgt].q > C.G[x].q, "final differential does not raise q");
    }
    FinalResult R; R.c0 = C0.size(); R.cm1 = Cm.size(); R.c1 = C1.size();
    if (verbose) fprintf(stderr, "final complex: dims (h=-1,0,1) = %zu %zu %zu\n", Cm.size(), C0.size(), C1.size());
    // (1) linear algebra: r(q) = dim image of H^0(F^{>=q}) in H^0
    if (laCheck && C0.size() <= 600 && Cm.size() <= 1500 && C1.size() <= 1500) {
        unordered_map<int, int> pos0; for (size_t i = 0; i < C0.size(); ++i) pos0[C0[i]] = (int)i;
        unordered_map<int, int> pos1; for (size_t i = 0; i < C1.size(); ++i) pos1[C1[i]] = (int)i;
        int n0 = (int)C0.size();
        vector<vector<u32>> Bv;  // image of d^{-1}
        for (int x : Cm) {
            vector<u32> v(n0, 0); bool nz = false;
            for (auto& e : C.G[x].out) { auto it = pos0.find(e.tgt); CHECK(it != pos0.end(), "d^-1 target"); v[it->second] = e.m.t[0].coef; nz = true; }
            if (nz) Bv.push_back(v);
        }
        vector<vector<u32>> D0(C1.size(), vector<u32>(n0, 0));
        for (int i = 0; i < n0; ++i) for (auto& e : C.G[C0[i]].out) { auto it = pos1.find(e.tgt); CHECK(it != pos1.end(), "d^0 target"); D0[it->second][i] = e.m.t[0].coef; }
        int rkB = rankRows(Bv, n0), rkD0 = rankRows(D0, n0);
        int h0 = n0 - rkD0 - rkB;
        CHECK(h0 == 2, "dim H^0 != 2 (LA)");
        set<int> qs; for (int x : C0) qs.insert(C.G[x].q + shiftQ);
        int smax = INT_MIN, smin = INT_MIN;
        for (int q : qs) {
            // columns with q-degree >= q
            vector<int> cols; for (int i = 0; i < n0; ++i) if (C.G[C0[i]].q + shiftQ >= q) cols.push_back(i);
            vector<vector<u32>> A(C1.size(), vector<u32>(cols.size(), 0));
            for (size_t r = 0; r < C1.size(); ++r) for (size_t j = 0; j < cols.size(); ++j) A[r][j] = D0[r][cols[j]];
            auto ker = kernel(A, (int)cols.size());
            vector<vector<u32>> rows = Bv;
            for (auto& kv : ker) { vector<u32> v(n0, 0); for (size_t j = 0; j < cols.size(); ++j) v[cols[j]] = kv[j]; rows.push_back(v); }
            int rq = rankRows(rows, n0) - rkB;
            if (rq >= 1) smax = max(smax, q);
            if (rq == 2) smin = max(smin, q);
        }
        CHECK(smax - smin == 2, "LA: s_max - s_min != 2");
        R.laS = smin + 1;
    }
    // (2) cancellation in order of increasing filtration jump (spectral sequence)
    typedef tuple<int, int, int> T3;
    priority_queue<T3, vector<T3>, greater<T3>> pq;
    for (int x = 0; x < (int)C.G.size(); ++x) if (C.G[x].alive) for (auto& e : C.G[x].out) pq.push(T3(C.G[e.tgt].q - C.G[x].q, x, e.tgt));
    vector<pair<int, int>> work;
    while (!pq.empty()) {
        auto [j, x, y] = pq.top(); pq.pop();
        if (!C.G[x].alive || !C.G[y].alive || !C.findEdge(x, y)) continue;
        work.clear();
        eliminate(C, x, y, &work, true);
        for (auto& w : work) pq.push(T3(C.G[w.second].q - C.G[w.first].q, w.first, w.second));
    }
    vector<int> surv;
    for (int x : C0) if (C.G[x].alive) surv.push_back(C.G[x].q + shiftQ);
    CHECK(surv.size() == 2, "E_infinity in degree 0 does not have rank 2");
    sort(surv.begin(), surv.end());
    CHECK(surv[1] - surv[0] == 2, "E_infinity generators in degree 0 do not differ by 2");
    R.qlo = surv[0]; R.qhi = surv[1]; R.s = surv[0] + 1;
    if (R.laS != INT_MIN) CHECK(R.laS == R.s, "LA and spectral-sequence values of s disagree");
    return R;
}

// ---------------------------------------------------------------- input, signs, ordering
static vector<array<int, 4>> parsePD(const string& text) {
    // accepts a JSON list of 4-element integer lists (whitespace/commas/brackets only)
    vector<array<int, 4>> pd;
    size_t i = 0, n = text.size();
    auto skip = [&]() { while (i < n && isspace((unsigned char)text[i])) ++i; };
    skip();
    if (i >= n || text[i] != '[') throw runtime_error("pd.json: expected '['");
    ++i; skip();
    if (i < n && text[i] == ']') return pd;
    while (true) {
        skip();
        if (i >= n || (text[i] != '[' && text[i] != '(')) throw runtime_error("pd.json: expected crossing list");
        ++i;
        array<int, 4> c; int k = 0;
        while (true) {
            skip();
            size_t j = i;
            if (i < n && (text[i] == '-' || text[i] == '+')) ++i;
            while (i < n && isdigit((unsigned char)text[i])) ++i;
            if (j == i) throw runtime_error("pd.json: expected integer");
            if (k >= 4) throw runtime_error("pd.json: crossing with more than 4 entries");
            c[k++] = stoi(text.substr(j, i - j));
            skip();
            if (i < n && text[i] == ',') { ++i; continue; }
            if (i < n && (text[i] == ']' || text[i] == ')')) { ++i; break; }
            throw runtime_error("pd.json: malformed crossing");
        }
        if (k != 4) throw runtime_error("pd.json: crossing without 4 entries");
        pd.push_back(c);
        skip();
        if (i < n && text[i] == ',') { ++i; continue; }
        if (i < n && text[i] == ']') { ++i; break; }
        throw runtime_error("pd.json: malformed list");
    }
    return pd;
}

// sign of each crossing; PD convention [a,b,c,d] counterclockwise from the incoming under-strand,
// labels consecutive along the (single) component.  Positive iff the over-strand runs d -> b.
static vector<int> crossingSigns(const vector<array<int, 4>>& pd) {
    int n = (int)pd.size(), E = 2 * n;
    vector<int> cnt(E, 0);
    for (auto& c : pd) for (int x : c) { if (x < 0 || x >= E) throw runtime_error("PD labels must be 0..2n-1 after normalisation"); cnt[x]++; }
    for (int e = 0; e < E; ++e) if (cnt[e] != 2) throw runtime_error("PD: every label must occur exactly twice");
    vector<int> sg(n);
    for (int i = 0; i < n; ++i) {
        int a = pd[i][0], b = pd[i][1], c = pd[i][2], d = pd[i][3];
        if ((a + 1) % E != c) throw runtime_error("PD: under-strand labels not consecutive (not a knot in SnapPy convention?)");
        if (E == 2) sg[i] = (b == a) ? 1 : -1;   // over-strand leaves along the edge that enters the under-strand
        else if ((d + 1) % E == b) sg[i] = 1;
        else if ((b + 1) % E == d) sg[i] = -1;
        else throw runtime_error("PD: over-strand labels not consecutive");
    }
    return sg;
}

static vector<int> girthProfile(const vector<array<int, 4>>& pd, const vector<int>& order) {
    int E = 2 * (int)pd.size();
    vector<int> cnt(E, 0); int open = 0; vector<int> prof;
    for (int i : order) {
        for (int x : pd[i]) { if (cnt[x] == 0) open++; else open--; cnt[x]++; }
        prof.push_back(open);
    }
    return prof;
}

static vector<int> greedyOrder(const vector<array<int, 4>>& pd, int start, mt19937_64& rng) {
    int n = (int)pd.size(), E = 2 * n;
    vector<int> cnt(E, 0); vector<char> used(n, 0); vector<int> order;
    int open = 0;
    auto addc = [&](int i) { for (int x : pd[i]) { if (cnt[x] == 0) open++; else open--; cnt[x]++; } used[i] = 1; order.push_back(i); };
    addc(start);
    uniform_real_distribution<double> U(0, 1);
    while ((int)order.size() < n) {
        int best = -1; double bk1 = 1e18;
        for (int i = 0; i < n; ++i) {
            if (used[i]) continue;
            int delta = 0, shared = 0; int tmp[4]; int nt = 0;
            for (int x : pd[i]) {
                int c0 = cnt[x]; for (int t = 0; t < nt; ++t) if (tmp[t] == x) c0++;
                if (c0 == 0) delta++; else { delta--; if (cnt[x] == 1) shared++; }
                tmp[nt++] = x;
            }
            double key = (open + delta) * 100.0 - shared * 10.0 + U(rng);
            if (key < bk1) { bk1 = key; best = i; }
        }
        addc(best);
    }
    return order;
}

static vector<int> chooseOrder(const vector<array<int, 4>>& pd, int tries, u64 seed, bool verbose) {
    int n = (int)pd.size();
    mt19937_64 rng(seed);
    vector<int> best; double bestKey = 1e300; int bestMax = 0;
    for (int t = 0; t < tries; ++t) {
        int start = (int)(rng() % n);
        auto o = greedyOrder(pd, start, rng);
        auto prof = girthProfile(pd, o);
        int mx = *max_element(prof.begin(), prof.end());
        double key = 0; for (int g : prof) key += pow(2.0, g / 2.0);
        key += mx * 1e12;
        if (key < bestKey) { bestKey = key; best = o; bestMax = mx; }
    }
    if (verbose) fprintf(stderr, "order: max girth %d after %d tries\n", bestMax, tries);
    return best;
}

static void usage() {
    fprintf(stderr,
            "usage: fasts <pd.json> <p> [--verbose] [--check] [--stats] [--tries T] [--seed S] [--order FILE]\n"
            "             [--max-mem MB (default 3000)] [--time-limit SEC] [--no-trunc] [--no-reduce] [--no-slack] [--fifo] [--no-la]\n"
            "  pd.json : JSON list of crossings [a,b,c,d] (SnapPy/spherogram PD convention, one component)\n"
            "  p       : 2 or an odd prime\n");
}

int main(int argc, char** argv) {
    if (argc < 3) { usage(); return 2; }
    double t0 = now();
    T_START = t0;
    Opts opt;
    string path = argv[1];
    long long pp = atoll(argv[2]);
    for (int i = 3; i < argc; ++i) {
        string a = argv[i];
        if (a == "--verbose" || a == "-v") opt.verbose = true;
        else if (a == "--check") opt.check = true;
        else if (a == "--no-trunc") opt.noTrunc = true;
        else if (a == "--no-la") opt.laCheck = false;
        else if (a == "--stats") opt.stats = true;
        else if (a == "--no-reduce") opt.noReduce = true;
        else if (a == "--no-slack") opt.noSlack = true;
        else if (a == "--fifo") SIMPLIFY_MODE = 0;
        else if (a == "--max-mem" && i + 1 < argc) MAX_MEM_MB = atof(argv[++i]);
        else if (a == "--time-limit" && i + 1 < argc) TIME_LIMIT = atof(argv[++i]);
        else if (a == "--tries" && i + 1 < argc) opt.tries = atoi(argv[++i]);
        else if (a == "--seed" && i + 1 < argc) opt.seed = strtoull(argv[++i], nullptr, 10);
        else if (a == "--order" && i + 1 < argc) opt.orderFile = argv[++i];
        else { usage(); return 2; }
    }
    if (pp < 2 || pp >= (1LL << 31)) { fprintf(stderr, "p out of range\n"); return 2; }
    for (long long d = 2; d * d <= pp; ++d) if (pp % d == 0) { fprintf(stderr, "p must be prime\n"); return 2; }
    P = (u32)pp;
    try {
        ifstream in(path);
        if (!in) throw runtime_error("cannot open " + path);
        stringstream ss; ss << in.rdbuf();
        auto pd = parsePD(ss.str());
        int n = (int)pd.size();
        if (n == 0) { printf("s_F%u = 0\n", P); printf("time %.3fs crossings 0\n", now() - t0); return 0; }
        int mn = INT_MAX; for (auto& c : pd) for (int x : c) mn = min(mn, x);
        for (auto& c : pd) for (int& x : c) x -= mn;
        auto sg = crossingSigns(pd);
        int nplus = 0, nminus = 0; for (int s : sg) (s > 0 ? nplus : nminus)++;
        vector<int> order;
        if (!opt.orderFile.empty()) {
            ifstream of(opt.orderFile); int v; while (of >> v) order.push_back(v);
            CHECK((int)order.size() == n, "order file length");
        } else {
            int tries = opt.tries > 0 ? opt.tries : max(50, min(2000, 200000 / max(1, n)));
            order = chooseOrder(pd, tries, opt.seed, opt.verbose);
        }
        auto prof = girthProfile(pd, order);
        int girth = *max_element(prof.begin(), prof.end());
        if (opt.verbose) fprintf(stderr, "crossings %d (n+ %d, n- %d), girth %d, p = %u\n", n, nplus, nminus, girth, P);
        Complex C;
        C.N = 0;
        uint8_t dummy = 0;
        int m0 = C.matchId(&dummy, 0);
        C.G.push_back(Gen{m0, 0, 0, true, {}, {}});
        size_t peakGens = 1, peakTerms = 0;
        for (int i = 0; i < n; ++i) {
            double ts = now();
            int lo = opt.noTrunc ? INT_MIN / 2 : nminus - 1 - (n - (i + 1));
            int hi = opt.noTrunc ? INT_MAX / 2 : nminus + 1;
            int slack = (opt.noTrunc || opt.noSlack) ? 0 : 1;
            char buf[200];
            snprintf(buf, sizeof buf, "at crossing %d/%d (N before = %d, %zu gens / %zu edges before this crossing)", i + 1, n, C.N, C.G.size(), C.numEdges());
            STAGE_INFO = buf;
            resourceCheck();
            Complex D = addCrossing(C, pd[order[i]], lo - slack, hi + slack);
            resourceCheck();
            { Complex().G.swap(C.G); }
            size_t g1 = D.G.size(), e1 = D.numEdges();
            if (opt.check) checkComplex(D, "after tensor");
            simplify(D);
            if (slack) for (int x = 0; x < (int)D.G.size(); ++x) if (D.G[x].alive && (D.G[x].h < lo || D.G[x].h > hi)) D.isolate(x);
            size_t dropB = 0, dropT = 0;
            if (!opt.noReduce && !opt.noTrunc) {
                dropB = reduceBoundary(D, lo, true);
                dropT = reduceBoundary(D, hi, false);
            }
            compact(D);
            if (opt.check) checkComplex(D, "after simplify");
            C = std::move(D);
            peakGens = max(peakGens, g1);
            size_t terms = C.numTerms();
            peakTerms = max(peakTerms, terms);
            if (opt.verbose)
                fprintf(stderr, "[%3d/%d] N=%2d  tensor: %zu gens %zu edges -> %zu gens %zu edges %zu terms (dropped %zu bottom, %zu top) (%.2fs, total %.1fs)\n",
                        i + 1, n, C.N, g1, e1, C.G.size(), C.numEdges(), terms, dropB, dropT, now() - ts, now() - t0);
            if (opt.stats) dumpStats(C, nminus);
        }
        FinalResult R = finalS(C, nplus, nminus, opt.laCheck, opt.verbose);
        printf("s_F%u = %d\n", P, R.s);
        printf("time %.3fs crossings %d girth %d peak_gens %zu peak_terms %zu final_dims %zu,%zu,%zu E_inf_q %d,%d la_check %s\n",
               now() - t0, n, girth, peakGens, peakTerms, R.cm1, R.c0, R.c1, R.qlo, R.qhi, R.laS == INT_MIN ? "skipped" : "ok");
        if (opt.verbose) fprintf(stderr, "compositions %llu eliminations %llu glue evals %llu\n",
                                 (unsigned long long)ST.compositions, (unsigned long long)ST.eliminations, (unsigned long long)ST.glueEvals);
    } catch (ResourceExceeded& e) {
        printf("INCOMPLETE %s; elapsed %.1fs\n", e.what(), now() - t0);
        fprintf(stderr, "INCOMPLETE %s\n", e.what());
        return 3;
    } catch (exception& e) {
        printf("ERROR %s\n", e.what());
        fprintf(stderr, "ERROR %s\n", e.what());
        return 1;
    }
    return 0;
}
