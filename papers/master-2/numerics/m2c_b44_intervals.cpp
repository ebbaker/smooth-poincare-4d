// A5 census for the 406 intervals of B44, for Edward B. Baker III, 3 December 2026.
// Compile as C++17. The input is stdout of m2c_b44_intervals.py, which proves
// the block form of the late braid against the full free-word action per slot.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>

using Color = std::uint8_t;
using ColorList = std::array<Color,31>;
int product[60][60], inv[60], conjugation[60][60];
struct Pair { int x,y,weight; };
struct Orbit { int h,k; std::vector<Pair> pairs; };
struct Circuit { std::vector<std::array<int,2>> ops; std::array<int,33> outputs; };
struct Effect { Color need,give; ColorList left; };
struct Event { int high,low,power; };
using Counts = std::array<long long,6>; // all, both slopes, closed, closed+x, closed+y, all equations

int read_int() { int x; std::cin >> x; assert(std::cin); return x; }
Color conj(int by,int value) { return conjugation[by][value]; }
Effect evaluate(const Circuit &c,int h,int k,int x,int y) {
    std::vector<Color> v{0,Color(h),Color(k),Color(x),Color(y)};
    v.reserve(5+c.ops.size());
    auto get = [&](int a) -> Color { return a<0 ? inv[v[-a]] : v[a]; };
    for (auto op:c.ops) v.push_back(product[get(op[0])][get(op[1])]);
    Effect e{get(c.outputs[0]),get(c.outputs[1]),{}};
    for (int i=0;i<31;++i) e.left[i]=get(c.outputs[i+2]);
    return e;
}

struct LateResult { bool x,y,closed; };
LateResult late_result(const ColorList &start,const ColorList &end,
                       const std::array<int,2> &early,const std::vector<Event> &late) {
    // end is the end of the station quarter; start is the initial page.
    int total[4]={end[0],end[1],0,0}, left[4]={};
    for (int d=2;d<31;++d) {
        int block=d<5 ? 2 : 3;
        total[block]=product[end[d]][total[block]];
    }
    for (auto e:late) {
        int by=total[e.low];
        if (e.power<0) by=inv[by];
        left[e.high]=product[by][left[e.high]];
        total[e.high]=conj(by,total[e.high]);
    }
    bool closed=total[0]==start[0] && total[1]==start[1];
    for (int d=2;d<31 && closed;++d) closed=conj(left[d<5?2:3],end[d])==start[d];
    return {product[left[0]][early[0]]==0,product[left[1]][early[1]]==0,closed};
}

void tally(Counts &c,LateResult r,int w) {
    c[0]+=w; c[1]+=w*(r.x&&r.y); c[2]+=w*r.closed;
    c[3]+=w*(r.closed&&r.x); c[4]+=w*(r.closed&&r.y); c[5]+=w*(r.closed&&r.x&&r.y);
}

int main() {
    for(auto &row:product) for(auto &v:row) v=read_int();
    for(int a=0;a<60;++a) for(int b=0;b<60;++b) if(product[a][b]==0) inv[a]=b;
    for(int a=0;a<60;++a) for(int b=0;b<60;++b) conjugation[a][b]=product[product[a][b]][inv[a]];
    std::vector<Orbit> orbits(read_int());
    for(auto &o:orbits) {
        o.h=read_int(); o.k=read_int(); o.pairs.resize(read_int());
        for(auto &p:o.pairs) p={read_int(),read_int(),read_int()};
    }
    Circuit circuits[29][4];
    for(auto &row:circuits) for(auto &c:row) {
        c.ops.resize(read_int());
        for(auto &op:c.ops) op={read_int(),read_int()};
        for(auto &v:c.outputs) v=read_int();
    }
    std::vector<Event> late(read_int());
    for(auto &e:late) e={read_int(),read_int(),read_int()};
    Counts weighted[29][29]={}, unweighted[29][29]={};
    long long total_reps=0, total_weight=0;
    bool emitted=false;
    for(auto &o:orbits) {
        // Reuse the same exact station map for every occurrence of its four inputs.
        std::vector<Effect> tables(29*4*3600);
        auto get=[&](int j,int mode,int x,int y)->Effect& {
            return tables[((j*4+mode)*60+x)*60+y];
        };
        for(int j=0;j<29;++j) for(int mode=0;mode<4;++mode)
            for(int x=0;x<60;++x) for(int y=0;y<60;++y) {
                auto &e=get(j,mode,x,y);
                e=evaluate(circuits[j][mode],o.h,o.k,x,y);
                if(mode==0 || mode==2) {
                    assert(e.need==e.give);
                    for(auto z:e.left) assert(z==0);
                }
            }
        for(auto pair:o.pairs) {
            ++total_reps; total_weight+=pair.weight;
            int x=pair.x,y=pair.y;
            for(int i=0;i<28;++i) {
                auto &first=get(i,1,x,y);
                int x1=conj(first.left[0],x), y1=conj(first.left[1],y);
                for(int j=i+1;j<29;++j) {
                    auto &last=get(j,3,x1,y1);
                    int x2=conj(last.left[0],x1),y2=conj(last.left[1],y1);
                    ColorList start{Color(x),Color(y)},end{Color(x2),Color(y2)};
                    for(int s=0;s<29;++s) {
                        int d=s+2;
                        const Effect *e;
                        if(s<i) e=&get(s,0,x,y);
                        else if(s==i) e=&first;
                        else if(s<j) e=&get(s,2,x1,y1);
                        else if(s==j) e=&last;
                        else e=&get(s,0,x2,y2);
                        int a=e->need, b=e->give;
                        if(s>j) a=conj(inv[last.left[d]],a);
                        if(s>i) a=conj(inv[first.left[d]],a);
                        if(s<i) b=conj(first.left[d],b);
                        if(s<j) b=conj(last.left[d],b);
                        start[d]=a; end[d]=b;
                    }
                    std::array<int,2> early{
                        product[last.left[0]][first.left[0]],product[last.left[1]][first.left[1]]};
                    auto r=late_result(start,end,early,late);
                    tally(weighted[i][j],r,pair.weight); tally(unweighted[i][j],r,1);
                    if(r.x && r.y && r.closed && !emitted) {
                        std::cout<<"witness "<<i+1<<' '<<j+1<<' '<<o.h<<' '<<o.k;
                        for(auto color:start) std::cout<<' '<<int(color);
                        std::cout<<'\n'; emitted=true;
                    }
                }
            }
        }
    }
    std::cout<<"orbit_totals "<<orbits.size()<<' '<<total_reps<<' '<<total_weight<<'\n';
    for(int i=0;i<28;++i) for(int j=i+1;j<29;++j) {
        std::cout<<i+1<<' '<<j+1;
        for(auto v:unweighted[i][j]) std::cout<<' '<<v;
        for(auto v:weighted[i][j]) std::cout<<' '<<v;
        std::cout<<'\n';
    }
}
