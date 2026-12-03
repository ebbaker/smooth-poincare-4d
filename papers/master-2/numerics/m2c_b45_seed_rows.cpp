// B45 endpoint-first transfer. Edward B. Baker III with OpenAI assistance, 3 Dec 2026.
// Compile as C++17, feed the frozen E70 compiler output and pass seed index 1, 2 or 3.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>

using Color = std::uint8_t;
using Pair = std::array<Color,2>;
using Four = std::array<Color,4>;
using Triple = std::array<Color,3>;
using Word = std::array<Color,61>;
Color product[60][60], inverse[60], conjugate[60][60];
int read_int() { int n; std::cin >> n; assert(std::cin); return n; }
Color read_color() { int n=read_int(); assert(n>=0 && n<60); return n; }
struct Circuit {
    std::vector<std::array<int,2>> operations;
    std::array<int,6> outputs;
};
struct Effect { Color required, continuing, earlier, later, fx, fy; };
Effect evaluate(const Circuit &c, Color h, Color p, Color q, Color x, Color y) {
    std::vector<Color> values{0,h,p,q,x,y};
    values.reserve(6+c.operations.size());
    auto get = [&](int i){return i<0 ? inverse[values[-i]] : values[i];};
    for(auto [left,right]:c.operations) values.push_back(product[get(left)][get(right)]);
    const auto &o=c.outputs;
    return {get(o[0]),get(o[1]),get(o[2]),get(o[3]),get(o[4]),get(o[5])};
}
struct Orbit {
    std::vector<Color> colors;
    std::array<int,60> indices{};
    explicit Orbit(Color c) {
        indices.fill(-1);
        std::set<Color> distinct;
        for(int a=0;a<60;++a) distinct.insert(conjugate[a][c]);
        for(Color k:distinct) {indices[k]=colors.size(); colors.push_back(k);}
    }
};
struct Table {
    Orbit r,x,y;
    std::array<std::vector<Effect>,29> layers;
    std::uint64_t verified=0;
    explicit Table(Triple seed):r(seed[0]),x(seed[1]),y(seed[2]) {}
    const Effect &at(int s, Color p, Color q, Color a, Color b) const {
        auto i=((r.indices[p]*r.colors.size()+r.indices[q])*x.colors.size()+x.indices[a])
               *y.colors.size()+y.indices[b];
        return layers[s][i];
    }
    void build(int s, const Circuit &c, Color h) {
        for(Color p:r.colors) for(Color q:r.colors) for(Color a:x.colors) for(Color b:y.colors) {
            Effect e=evaluate(c,h,p,q,a,b);
            Color a_new=conjugate[e.fx][a], b_new=conjugate[e.fy][b];
            Color before=product[product[p][inverse[h]]][a];
            Color after=product[product[q][inverse[h]]][a_new];
            // The absent side uses the compiler's unit, even at an endpoint.
            assert(e.earlier == (s==0 ? 0 : product[after][inverse[before]]));
            assert(e.later == (s==28 ? 0 : product[inverse[b_new]][b]));
            ++verified;
            layers[s].push_back(e);
        }
    }
};
struct Crossing { int high,low,sign; };
struct Endpoint { Four pre, factors; Color m,d2; };
Endpoint invert_braid(Four cut, Color d1, const std::vector<Crossing> &braid) {
    Four colors=cut, factors{};
    for(auto it=braid.rbegin();it!=braid.rend();++it) {
        Color by=colors[it->low];
        colors[it->high]=conjugate[it->sign>0 ? inverse[by] : by][colors[it->high]];
    }
    Four pre=colors;
    for(auto [hi,lo,sign]:braid) {
        Color by=sign>0 ? colors[lo] : inverse[colors[lo]];
        colors[hi]=conjugate[by][colors[hi]];
        factors[hi]=product[by][factors[hi]];
    }
    assert(colors==cut);
    Color m=product[inverse[factors[2]]][d1];
    return {pre,factors,m,product[factors[3]][m]};
}
struct State {
    Color root, x, y, m=0, p=0, fx=0, fy=0;
    Pair normalized{};
};
struct Prefix {State state; Word colors; Color d1, first_a, u;};
struct Census {
    Triple seed;
    Pair slope_target{};
    Table table;
    std::vector<Crossing> braid;
    std::vector<Prefix> prefixes;
    std::uint64_t rows=0, eligible=0, tested=0, leaves=0, unique=0;
    static constexpr int budget=5'000'000;
    std::array<std::set<std::array<Color,9>>,29> visited;
    bool hit_limit=false, witnessed=false, emit_leaves=false;
    explicit Census(Triple s):seed(s),table(s) {}
    bool advance(int i,Color d,Color q,const State &s,State &next,Color &initial) const {
        auto e=table.at(i,s.root,q,s.x,s.y);
        next=s;
        next.root=q;
        next.m=product[e.earlier][s.m];
        initial=conjugate[inverse[s.p]][e.required];
        if(initial!=conjugate[product[d][inverse[next.m]]][e.continuing]) return false;
        next.p=product[e.later][s.p];
        next.fx=product[e.fx][s.fx]; next.fy=product[e.fy][s.fy];
        next.x=conjugate[e.fx][s.x]; next.y=conjugate[e.fy][s.y];
        int family=i<3 ? 0 : 1;
        Color z=conjugate[inverse[next.m]][e.continuing];
        next.normalized[family]=product[z][s.normalized[family]];
        return true;
    }
    void first(int i,Color d,const State &s,Word path,Color first_a,Color u) {
        if(i==3) {prefixes.push_back({s,path,d,first_a,u}); return;}
        for(Color q:table.r.colors) {
            State next; Color initial;
            if(!advance(i,d,q,s,next,initial)) continue;
            path[i+1]=q; path[i+32]=initial;
            Color a=i==0 ? product[product[q][inverse[seed[0]]]][next.x] : first_a;
            first(i+1,d,next,path,a,product[initial][u]);
        }
    }
    void second(int i,const Endpoint &end,const State &s,Word &path) {
        if(i==29) {
            ++leaves;
            if(emit_leaves) {
                std::cout<<"terminal";
                for(Color c:path) std::cout<<' '<<int(c);
                std::cout<<'\n';
            }
            assert(s.m==end.m || s.x!=end.pre[0]);
            if(s.m!=end.m || s.x!=end.pre[0] || s.y!=end.pre[1] ||
               product[end.factors[0]][s.fx]!=slope_target[0] ||
               product[end.factors[1]][s.fy]!=slope_target[1]) return;
            for(int f=0;f<2;++f)
                if(conjugate[s.m][s.normalized[f]]!=end.pre[f+2]) return;
            witnessed=true;
            std::cout<<(slope_target==Pair{} ? "witness" : "unfilled_control");
            for(Color c:path) std::cout<<' '<<int(c);
            std::cout<<'\n';
            return;
        }
        if(!visited[i].insert({s.root,s.x,s.y,s.m,s.p,s.fx,s.fy,s.normalized[0],s.normalized[1]}).second) return;
        ++unique;
        for(Color q:table.r.colors) {
            if(i==28 && q!=seed[0]) continue;
            if(tested>=budget) {
                hit_limit=true;
                std::cout<<"frontier_station "<<i+1<<" next_root "<<int(q)<<" prior_roots";
                for(int j=0;j<=i;++j) std::cout<<' '<<int(path[j]);
                std::cout<<'\n';
                return;
            }
            ++tested;
            State next; Color initial;
            if(!advance(i,end.d2,q,s,next,initial)) continue;
            path[i+1]=q; path[32+i]=initial;
            second(i+1,end,next,path);
            if(hit_limit || witnessed) return;
        }
    }
    void run() {
        auto [h,x,y]=seed;
        Word path{};
        path[0]=h; path[30]=x; path[31]=y;
        for(int d=0;d<60;++d) first(0,d,{h,x,y},path,0,0);
        for(const auto &prefix:prefixes) {
            for(int v=0;v<60;++v) {
                ++rows;
                auto end=invert_braid({x,y,prefix.u,Color(v)},prefix.d1,braid);
                // At the last cap q29=h. Thus A29 equals the pre-braid x color.
                if(end.m!=product[end.pre[0]][inverse[prefix.first_a]]) continue;
                ++eligible;
                for(auto &layer:visited) layer.clear();
                path=prefix.colors;
                second(3,end,prefix.state,path);
                if(hit_limit || witnessed) {
                    std::cout<<"stop_d1 "<<int(prefix.d1)<<" cut_u "<<int(prefix.u)
                             <<" cut_v "<<v<<" d2 "<<int(end.d2)<<'\n';
                    break;
                }
            }
            if(hit_limit || witnessed) break;
        }
        std::cout<<"seed "<<int(h)<<' '<<int(x)<<' '<<int(y)
                 <<" station_inputs "<<table.verified<<" prefixes "<<prefixes.size()
                 <<" rows "<<rows<<" eligible "<<eligible<<" distinct_states "<<unique
                 <<" transitions "<<tested<<" leaves "<<leaves<<" limit "<<hit_limit
                 <<" witness "<<witnessed<<'\n';
    }
};
int main(int argc,char** argv) {
    assert(argc==2 || (argc==3 && std::string(argv[2])=="--leaves"));
    bool control=std::string(argv[1])=="control";
    int n=control ? 1 : std::stoi(argv[1]); assert(n>=1 && n<=3);
    for(auto &row:product) for(auto &c:row) c=read_color();
    for(int a=0;a<60;++a) for(int b=0;b<60;++b) if(product[a][b]==0) inverse[a]=b;
    for(int a=0;a<60;++a) for(int b=0;b<60;++b) conjugate[a][b]=product[product[a][b]][inverse[a]];
    std::array<Triple,3> seeds{};
    for(auto &seed:seeds) for(auto &c:seed) c=read_color();
    // E68 closes an unfilled interval at this control seed with slopes (0,2).
    Census census(control ? Triple{1,0,1} : seeds[n-1]);
    census.emit_leaves=argc==3;
    if(control) census.slope_target={0,2};
    for(int s=0;s<29;++s) {
        Circuit c; c.operations.resize(read_int());
        for(auto &op:c.operations) op={read_int(),read_int()};
        for(auto &o:c.outputs) o=read_int();
        census.table.build(s,c,census.seed[0]);
    }
    census.braid.resize(read_int());
    for(auto &e:census.braid) e={read_int(),read_int(),read_int()};
    census.run();
}
