// E76 direct forward check using the frozen signed crossings on stdin.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>

using Color = std::uint8_t;
using Count = std::uint64_t;
using Four = std::array<Color, 4>;
constexpr int L = 31, R = 32, A = 33, B = 34;
constexpr int root_count = 20, hole_count = 12;
Color mul[60][60], inv[60], adj[60][60];
Color h, y;
std::vector<Color> roots, holes;
std::array<int, 60> root_index{}, hole_index{};

struct Event { int high, low, sign; };
struct Map { Color need, keep, later, fx, fy; };
using Layer = std::array<Map, root_count * root_count * hole_count>;
std::array<Layer, 29> maps;
std::array<Color, 30> path;
std::vector<Event> late;

int read_int() {
    int v;
    std::cin >> v;
    assert(std::cin);
    return v;
}

std::vector<Event> read_events() {
    std::vector<Event> events(read_int());
    for (auto &event : events) {
        event.high = read_int();
        event.low = read_int();
        event.sign = read_int();
        assert(event.high != event.low && (event.sign == 1 || event.sign == -1));
    }
    return events;
}

int slot(Color p, Color q, Color s) {
    return (root_index[p] * root_count + root_index[q]) * hole_count + hole_index[s];
}

template<std::size_t n>
void cross(std::array<Color, n> &labels, std::array<Color, n> &factors, Event event) {
    Color by = labels[event.low];
    if (event.sign < 0) by = inv[by];
    labels[event.high] = adj[by][labels[event.high]];
    factors[event.high] = mul[by][factors[event.high]];
}

void load_maps() {
    for (int i = 0; i < 29; ++i) {
        int sign = read_int();
        assert(sign == 1 || sign == -1);
        const std::vector<Event> tape = read_events();
        const int target = i + 2;
        const int dead = sign == 1 ? B : A;
        const int live = sign == 1 ? A : B;
        for (Color p : roots) for (Color q : roots) for (Color s : holes) {
            std::array<Color, 35> labels{}, factors{};
            labels[1] = s;
            labels[L] = inv[h];
            labels[R] = q;
            labels[A] = p;
            labels[B] = inv[q];
            for (Event event : tape) cross(labels, factors, event);
            assert(labels[L] == inv[h] && labels[R] == q && labels[0] == 0);
            // At station one no earlier donor exists, so its accumulated factor is 1.
            for (int j = 2; j < target; ++j) assert(factors[j] == mul[q][inv[p]]);
            const Color later = target < 30 ? factors[target + 1] : 0;
            for (int j = target + 1; j <= 30; ++j) assert(factors[j] == later);
            maps[i][slot(p, q, s)] = {
                adj[inv[factors[target]]][inv[labels[dead]]], labels[live],
                later, factors[0], factors[1]
            };
        }
    }
}

struct State { Color root, p, ell_x, ell_y, u, v; };
struct Target { Color d1, d2, cut_v, ell_x, ell_y, v; Four pre; };

Target endpoint(Color u, Color v, Color d1, Color &m) {
    Four cut{0, y, u, v}, pre = cut, reverse_factors{};
    for (auto it = late.rbegin(); it != late.rend(); ++it) {
        cross(pre, reverse_factors, {it->high, it->low, -it->sign});
    }
    Four forwards = pre, factors{};
    for (Event event : late) cross(forwards, factors, event);
    assert(forwards == cut);
    for (int j = 0; j < 4; ++j) assert(inv[factors[j]] == reverse_factors[j]);
    m = mul[reverse_factors[2]][d1];
    return {d1, mul[factors[3]][m], v, reverse_factors[0], reverse_factors[1],
            adj[inv[m]][pre[3]], pre};
}

bool advance(State &s, int station, Color q, Color q1, Color guess) {
    const Map &map = maps[station - 1][slot(s.root, q, adj[s.ell_y][y])];
    const Color m = mul[q][inv[q1]];
    const Color initial = adj[inv[s.p]][map.need];
    const Color normalized = adj[inv[m]][map.keep];
    if (initial != adj[guess][normalized]) return false;
    s = {q, mul[map.later][s.p], mul[map.fx][s.ell_x], mul[map.fy][s.ell_y], s.u, s.v};
    if (station <= 3) s.u = mul[initial][s.u];
    else s.v = mul[normalized][s.v];
    path[station] = q;
    return true;
}

struct Counts {
    std::array<Count, 3> early_tried{}, early_pass{};
    Count rows = 0, match_m = 0, terminal = 0, hole = 0, x = 0, both = 0, all = 0;
    Count x_raw = 0, y_raw = 0, both_raw = 0, donor_products = 0, solutions = 0;
};

void forward(const State &state, int station, Color q1, const Target &t, Counts &c) {
    if (station == 30) {
        ++c.terminal;
        const bool hole = adj[state.ell_y][y] == t.pre[1];
        const bool x = state.ell_x == t.ell_x;
        const bool y_fill = state.ell_y == t.ell_y;
        const bool donor = state.v == t.v;
        c.hole += hole;
        c.x += hole && x;
        c.both += hole && x && y_fill;
        c.all += hole && x && y_fill && donor;
        c.x_raw += x;
        c.y_raw += y_fill;
        c.both_raw += x && y_fill;
        c.donor_products += donor;
        if (x && y_fill) {
            std::cout << "joint_slope " << int(t.d1) << ' ' << int(t.d2) << ' ' << int(t.cut_v)
                      << ' ' << int(t.v) << ' ' << int(state.v);
            for (Color q : path) std::cout << ' ' << int(q);
            std::cout << '\n';
        }
        if (x && y_fill && donor) {
            assert(hole);
            ++c.solutions;
            std::cout << "roots";
            for (Color q : path) std::cout << ' ' << int(q);
            std::cout << '\n';
        }
        return;
    }
    if (station == 29) {
        State next = state;
        if (advance(next, station, h, q1, t.d2)) forward(next, station + 1, q1, t, c);
        return;
    }
    for (Color q : roots) {
        State next = state;
        if (advance(next, station, q, q1, t.d2)) forward(next, station + 1, q1, t, c);
    }
}

void prefix(const State &state, int station, Color q1, Color d1, Counts &c) {
    if (station == 4) {
        for (int v = 0; v < 60; ++v) {
            ++c.rows;
            Color m = 0;
            const Target end = endpoint(state.u, v, d1, m);
            assert(end.pre[2] == adj[m][adj[inv[d1]][state.u]]);
            if (m != mul[h][inv[q1]]) continue;
            ++c.match_m;
            forward(state, station, q1, end, c);
        }
        return;
    }
    for (Color q : roots) {
        const Color first = station == 1 ? q : q1;
        State next = state;
        ++c.early_tried[station - 1];
        if (!advance(next, station, q, first, d1)) continue;
        ++c.early_pass[station - 1];
        prefix(next, station + 1, first, d1, c);
    }
}

int main() {
    for (auto &row : mul) for (Color &value : row) value = read_int();
    for (int a = 0; a < 60; ++a) for (int b = 0; b < 60; ++b) if (!mul[a][b]) inv[a] = b;
    for (int a = 0; a < 60; ++a) for (int b = 0; b < 60; ++b) adj[a][b] = mul[mul[a][b]][inv[a]];
    h = read_int();
    Color x = read_int();
    y = read_int();
    assert(h == 1 && x == 0 && y == 16);
    std::array<bool, 60> root_class{}, hole_class{};
    for (int a = 0; a < 60; ++a) {
        root_class[adj[a][h]] = true;
        hole_class[adj[a][y]] = true;
    }
    for (int a = 0; a < 60; ++a) {
        if (root_class[a]) {
            root_index[a] = roots.size();
            roots.push_back(a);
        }
        if (hole_class[a]) {
            hole_index[a] = holes.size();
            holes.push_back(a);
        }
    }
    assert(roots.size() == root_count && holes.size() == hole_count);
    load_maps();
    late = read_events();
    assert(late.size() == 34);
    std::cout << "station rows " << 29 * root_count * root_count * hole_count << '\n' << std::flush;
    Counts count;
    path[0] = h;
    for (int d1 = 0; d1 < 60; ++d1) {
        prefix({h, 0, 0, 0, 0, 0}, 1, 0, d1, count);
    }
    for (int i = 0; i < 3; ++i) {
        std::cout << "prefix " << i + 1 << " tried " << count.early_tried[i]
                  << " accepted " << count.early_pass[i] << '\n';
    }
    std::cout << "endpoint rows " << count.rows << " match_M " << count.match_m << '\n';
    std::cout << "suffix terminal " << count.terminal << " hole " << count.hole << " x " << count.x
              << " both " << count.both << " full " << count.all << '\n';
    std::cout << "suffix raw x " << count.x_raw << " y " << count.y_raw << " both " << count.both_raw
              << " product " << count.donor_products << " solutions " << count.solutions << '\n';
}
