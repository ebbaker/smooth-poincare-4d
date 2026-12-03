// Exact B45 forward/backward join, first E70 seed only. Edward B. Baker III, 3 Dec 2026.
// Input: output of m2c_e70_compile.py on the frozen marked exterior export.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>

using C = std::uint8_t;
using Count = std::uint64_t;
using Four = std::array<C,4>;
constexpr int states = 20*12*60;
C mul[60][60], inv[60], adj[60][60];
int integer() { int n; std::cin>>n; assert(std::cin); return n; }
struct Circuit { std::vector<std::array<int,2>> ops; std::array<int,6> outs; };
struct Effect { C need, give, earlier, later, fx, fy; };
struct Crossing { int hi,lo,power; };
using Colors = std::array<C,30>;

Effect evaluate(const Circuit& circuit,C h,C p,C q,C y) {
    std::vector<C> data{0,h,p,q,0,y};
    data.reserve(circuit.ops.size()+6);
    auto get=[&](int i){return i<0?inv[data[-i]]:data[i];};
    for(auto [a,b]:circuit.ops) data.push_back(mul[get(a)][get(b)]);
    const auto& o=circuit.outs;
    return {get(o[0]),get(o[1]),get(o[2]),get(o[3]),get(o[4]),get(o[5])};
}

C head, hole_y;
std::vector<C> roots, ys;
std::array<int,60> root_idx{}, y_idx{};
int node(C p,C y,C w) { return (12*root_idx[p]+y_idx[y])*60+w; }
struct Edge { int prev,next; Effect e; };
struct Layer {
    std::vector<Edge> edges;
    std::array<std::vector<int>,states> outgoing, incoming;
};
std::array<Layer,29> graph;
std::vector<Crossing> late;
void make_layer(int s,const Circuit& circuit) {
    auto& layer=graph[s];
    for(C p:roots) for(C q:roots) for(C y:ys) {
        if(s==28 && q!=head) continue;
        auto e=evaluate(circuit,head,p,q,y);
        for(int w=0;w<60;++w) {
            C z=mul[w][inv[e.earlier]];
            if(e.need!=adj[z][e.give]) continue;
            int a=node(p,y,w), b=node(q,adj[e.fy][y],mul[e.later][z]);
            int index=layer.edges.size();
            layer.edges.push_back({a,b,e});
            layer.outgoing[a].push_back(index);
            layer.incoming[b].push_back(index);
        }
    }
}

// We keep the current actual product of the donors already processed in this
// family. Unprocessed stations conjugate that whole product by their earlier factor.
struct Path {
    int n;
    C m, fx, fy, product;
};
Path step(Path s,const Edge& edge) {
    auto e=edge.e;
    return {edge.next,mul[e.earlier][s.m],mul[e.fx][s.fx],mul[e.fy][s.fy],
            mul[e.give][adj[e.earlier][s.product]]};
}
Path unstep(Path s,const Edge& edge) {
    auto e=edge.e;
    return {edge.prev,mul[inv[e.earlier]][s.m],mul[inv[e.fx]][s.fx],mul[inv[e.fy]][s.fy],
            adj[inv[e.earlier]][mul[inv[e.give]][s.product]]};
}
Count key(Path s) {
    Count k=s.n;
    for(C a:{s.m,s.fx,s.fy,s.product}) k=60*k+a;
    return k;
}
struct End { Four pre,factors; C m,d2; };
End endpoint(C u,C v,C d1) {
    Four cut{0,hole_y,u,v}, values=cut, factors{};
    for(auto it=late.rbegin();it!=late.rend();++it) {
        C by=values[it->lo]; if(it->power>0) by=inv[by];
        values[it->hi]=adj[by][values[it->hi]];
    }
    Four pre=values;
    for(auto c:late) {
        C by=values[c.lo]; if(c.power<0) by=inv[by];
        values[c.hi]=adj[by][values[c.hi]];
        factors[c.hi]=mul[by][factors[c.hi]];
    }
    assert(values==cut);
    C m=mul[inv[factors[2]]][d1], d2=mul[factors[3]][m];
    return {pre,factors,m,d2};
}
struct Prefix { C d1,past,u; Path state; Colors roots; };
std::vector<Prefix> prefixes;
void family_one(int s,C d1,C past,C u,Path state,Colors& path) {
    if(s==3) {
        prefixes.push_back({d1,past,u,state,path});
        return;
    }
    for(int index:graph[s].outgoing[state.n]) {
        const auto& edge=graph[s].edges[index];
        path[s+1]=roots[edge.next/(12*60)];
        C initial=adj[inv[past]][edge.e.need];
        family_one(s+1,d1,mul[edge.e.later][past],mul[initial][u],step(state,edge),path);
    }
}

struct Trial {
    int split;
    std::unordered_map<Count,Colors> left;
    Colors path{}, winner{};
    Count forwards=0,backwards=0,matches=0;
    void forward(int s,Path a) {
        if(s==split) {
            left.try_emplace(key(a),path);
            ++forwards;
            return;
        }
        for(int idx:graph[s].outgoing[a.n]) {
            const auto& e=graph[s].edges[idx];
            path[s+1]=roots[e.next/(12*60)];
            forward(s+1,step(a,e));
        }
    }
    void backward(int s,Path a) {
        if(s==split) {
            ++backwards;
            auto it=left.find(key(a));
            if(it!=left.end()) {
                ++matches;
                winner=it->second;
                std::copy(path.begin()+s+1,path.end(),winner.begin()+s+1);
            }
            return;
        }
        for(int idx:graph[s-1].incoming[a.n]) {
            const auto& e=graph[s-1].edges[idx];
            path[s]=roots[e.next/(12*60)];
            backward(s-1,unstep(a,e));
        }
    }
};

int main(int argc,char** argv) {
    for(auto& row:mul) for(auto& v:row) v=integer();
    for(int a=0;a<60;++a) for(int b=0;b<60;++b) if(!mul[a][b]) inv[a]=b;
    for(int a=0;a<60;++a) for(int b=0;b<60;++b) adj[a][b]=mul[mul[a][b]][inv[a]];
    std::array<std::array<C,3>,3> seeds{};
    for(auto& seed:seeds) for(auto& a:seed) a=integer();
    head=seeds[0][0]; hole_y=seeds[0][2]; assert(head==1 && seeds[0][1]==0 && hole_y==16);
    for(int a=0;a<60;++a) {
        bool isroot=false, ishole=false;
        for(int b=0;b<60;++b) { isroot|=adj[b][head]==a; ishole|=adj[b][hole_y]==a; }
        if(isroot) {root_idx[a]=roots.size();roots.push_back(a);}
        if(ishole) {y_idx[a]=ys.size();ys.push_back(a);}
    }
    assert(roots.size()==20 && ys.size()==12);
    for(int s=0;s<29;++s) {
        Circuit c; c.ops.resize(integer());
        for(auto& op:c.ops) op={integer(),integer()};
        for(auto& a:c.outs) a=integer();
        make_layer(s,c);
    }
    late.resize(integer());
    for(auto& c:late) c={integer(),integer(),integer()};
    Colors path{};path[0]=head;
    for(int d=0;d<60;++d) family_one(0,d,0,0,{node(head,hole_y,d),0,0,0,0},path);
    std::cout<<"seed "<<int(head)<<" 0 "<<int(hole_y)<<" prefixes "<<prefixes.size()<<std::endl;
    const int split=argc>1?std::stoi(argv[1]):18;
    assert(split>=3 && split<=29);
    Count nrow=0,nforward=0,nback=0;
    for(std::size_t i=0;i<prefixes.size();++i) {
        auto& prefix=prefixes[i];
        std::array<std::vector<End>,60> by_guess;
        for(int v=0;v<60;++v) {
            auto e=endpoint(prefix.u,v,prefix.d1);
            C normalized_first=adj[inv[prefix.state.m]][prefix.state.product];
            assert(adj[e.m][normalized_first]==e.pre[2]);
            by_guess[e.d2].push_back(e);
        }
        for(int d2=0;d2<60;++d2) {
            if(by_guess[d2].empty()) continue;
            auto a=prefix.state; a.n=a.n/60*60+mul[mul[prefix.past][d2]][inv[a.m]];
            a.product=0;
            Trial trial;trial.split=split;trial.path=prefix.roots;
            trial.forward(3,a);nforward+=trial.forwards;
            for(auto& e:by_guess[d2]) {
                ++nrow;
                C fx=inv[e.factors[0]], fy=inv[e.factors[1]];
                assert(adj[fy][hole_y]==e.pre[1]);
                if(trial.left.empty()) continue;
                for(int w=0;w<60;++w)
                    trial.backward(29,{node(head,e.pre[1],w),e.m,fx,fy,e.pre[3]});
                if(trial.matches) {
                    std::cout<<"witness_roots";
                    for(C q:trial.winner) std::cout<<' '<<int(q);
                    std::cout<<std::endl;
                    return 0;
                }
            }
            nback+=trial.backwards;
        }
        if(i==0 || (i+1)%50==0) std::cerr<<"prefixes_done "<<i+1<<" rows "<<nrow<<" forward "<<nforward<<" backward "<<nback<<std::endl;
    }
    std::cout<<"complete rows "<<nrow<<" forward "<<nforward<<" backward "<<nback<<" solutions 0"<<std::endl;
}
