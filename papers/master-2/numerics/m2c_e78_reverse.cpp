// 3 December 2026, for Edward B. Baker III with OpenAI assistance.
// B46 bounded adaptation of E77. Run with h, x, y and read the E77 tape on stdin.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

using Color = std::uint8_t;
using Key = std::uint64_t;
using Local = std::array<Color, 3>;
using Four = std::array<Color, 4>;
using Cut = std::array<Color, 7>;
using Roots = std::array<Color, 30>;
using Assignment = std::array<Color, 61>;
constexpr int split = 17;
constexpr std::size_t state_limit = 1'000'000;
using Clock = std::chrono::steady_clock;
using Time = Clock::time_point;
enum class Limit { complete, states, time, witness };

struct Frontier {
    const char *phase;
    int cut;
    Limit reason;
};

void check_time(Time deadline, const char *phase, int cut) {
    if (Clock::now() >= deadline) throw Frontier{phase, cut, Limit::time};
}
Color mul[60][60], inv[60], ad[60][60];
Key transporter[60][60];

int integer() {
    int result;
    std::cin >> result;
    assert(std::cin);
    return result;
}

struct Crossing { int high, low, sign; };
struct Tape { int dead, retained; std::vector<Crossing> events; };
struct Effect { Color a, b, c, d, dx, dy; };
struct Edge { Local from, to; Effect effect; };
std::array<Tape, 29> stations;
std::vector<Crossing> late;

Effect read_station(const Tape &tape, Color h, const Local &old, Color q) {
    std::array<Color, 6> labels{old[1], old[2], inv[h], q, old[0], inv[q]};
    std::array<Color, 9> factors{};
    for (auto [high, low, sign] : tape.events) {
        Color by = sign == 1 ? labels[low] : inv[labels[low]];
        if (high < 6) labels[high] = ad[by][labels[high]];
        factors[high] = mul[by][factors[high]];
    }
    assert(labels[2] == inv[h] && labels[3] == q);
    return {ad[inv[factors[8]]][inv[labels[tape.dead]]], labels[tape.retained],
            factors[6], factors[7], factors[0], factors[1]};
}

Local local_of(Cut cut) { return {cut[0], cut[1], cut[2]}; }

struct Orbit {
    std::vector<Color> values;
    std::array<int, 60> rank{};
    explicit Orbit(Color seed) {
        std::array<bool, 60> present{};
        for (int by = 0; by < 60; ++by) present[ad[by][seed]] = true;
        rank.fill(-1);
        for (int color = 0; color < 60; ++color) {
            if (!present[color]) continue;
            rank[color] = values.size();
            values.push_back(color);
        }
    }
};

struct Layer {
    std::vector<Edge> edges;
    std::vector<std::vector<int>> incoming;
};

struct Graph {
    Local initial;
    Orbit roots, xs, ys;
    std::array<Layer, 29> layers;
    Key checked = 0;

    Graph(Local seed, Time deadline) : initial(seed), roots(seed[0]), xs(seed[1]), ys(seed[2]) {
        auto local_size = roots.values.size() * xs.values.size() * ys.values.size();
        for (int i = 0; i < 29; ++i) {
            auto &layer = layers[i];
            layer.edges.reserve(local_size * roots.values.size());
            layer.incoming.resize(local_size);
            for (Color p : roots.values) for (Color x : xs.values) for (Color y : ys.values) {
                check_time(deadline, "station_graph", i + 1);
                Local from{p, x, y};
                for (Color q : roots.values) {
                    auto e = read_station(stations[i], seed[0], from, q);
                    Local to{q, ad[e.dx][x], ad[e.dy][y]};
                    const Color d_hat = mul[inv[to[2]]][from[2]];
                    const Color c_hat = mul[right_word(to)][inv[right_word(from)]];
                    assert(e.c == (i == 0 ? 0 : c_hat));
                    assert(e.d == (i == 28 ? 0 : d_hat));
                    assert(mul[d_hat][e.a] == mul[e.b][c_hat]);
                    layer.incoming[index(to)].push_back(layer.edges.size());
                    layer.edges.push_back({from, to, e});
                    ++checked;
                }
            }
        }
    }

    std::size_t index(Local color) const {
        return (roots.rank[color[0]] * xs.values.size() + xs.rank[color[1]]) * ys.values.size()
               + ys.rank[color[2]];
    }

    Color right_word(Local local) const { return mul[mul[local[0]][inv[initial[0]]]][local[1]]; }

    const Edge &get(int station, Local from, Color q) const {
        return layers[station].edges[index(from) * roots.values.size() + roots.rank[q]];
    }

    bool valid(const Edge &edge, Color fixed) const {
        Color by = mul[mul[inv[edge.from[2]]][fixed]][inv[right_word(edge.to)]];
        return edge.effect.a == ad[by][edge.effect.b];
    }
};

struct Prefix { Cut cut; Roots roots; Color d1, first, u; };

Cut forward(const Edge &edge, Cut current, int family) {
    const auto [a, b, c, d, dx, dy] = edge.effect;
    auto [q, x, y] = edge.to;
    Cut next{q, x, y, mul[dx][current[3]], mul[dy][current[4]],
             ad[c][current[5]], ad[c][current[6]]};
    next[family] = mul[b][next[family]];
    return next;
}

Cut backward(const Edge &edge, Cut next) {
    const auto [a, b, c, d, dx, dy] = edge.effect;
    const auto [p, x, y] = edge.from;
    return {p, x, y, mul[inv[dx]][next[3]], mul[inv[dy]][next[4]], ad[inv[c]][next[5]],
            ad[inv[c]][mul[inv[b]][next[6]]]};
}

std::vector<Prefix> openings(const Graph &graph, Time deadline) {
    auto [h, x, y] = graph.initial;
    std::vector<Prefix> result;
    for (Color q1 : graph.roots.values) for (Color q2 : graph.roots.values)
        for (Color q3 : graph.roots.values) {
            check_time(deadline, "opening", 3);
            Roots roots{h, q1, q2, q3};
            Cut cut{h, x, y};
            Color m = 0, past = 0, u = 0, first = 0;
            Key permitted = (Key(1) << 60) - 1;
            for (int i = 0; i < 3; ++i) {
                auto &edge = graph.get(i, local_of(cut), roots[i+1]);
                const auto [a, b, c, d, dx, dy] = edge.effect;
                Color initial = ad[inv[past]][a];
                m = mul[c][m];
                Color normalized = ad[inv[m]][b];
                permitted &= transporter[normalized][initial];
                u = mul[initial][u];
                past = mul[d][past];
                if (i == 0) first = graph.right_word(edge.to);
                cut = forward(edge, cut, 5);
            }
            for (int d = 0; d < 60; ++d)
                if (permitted & (Key(1) << d)) result.push_back({cut, roots, Color(d), first, u});
        }
    return result;
}

struct Endpoint { Cut cut; Color m, d2; };
Endpoint invert_late(Local seed, Color u, Color v, Color d1, Color sx, Color sy) {
    Four wanted{seed[1], seed[2], u, v}, colors = wanted, factors{};
    for (auto it = late.rbegin(); it != late.rend(); ++it) {
        Color by = colors[it->low];
        colors[it->high] = ad[it->sign > 0 ? inv[by] : by][colors[it->high]];
    }
    Four before = colors;
    for (auto [high, low, sign] : late) {
        Color by = sign > 0 ? colors[low] : inv[colors[low]];
        colors[high] = ad[by][colors[high]];
        factors[high] = mul[by][factors[high]];
    }
    assert(colors == wanted);
    Color m = mul[inv[factors[2]]][d1];
    return {{seed[0], before[0], before[1], mul[inv[factors[0]]][sx], mul[inv[factors[1]]][sy],
             before[2], before[3]},
            m, mul[factors[3]][m]};
}

Key key(Cut cut) {
    Key value = 0;
    for (Color color : cut) value = 60 * value + color;
    return value;
}

struct Trace { Cut cut; Roots roots; };
using States = std::unordered_map<Key, Trace>;
struct Counts {
    Key reached = 0, reverse = 0, left_rows = 0, right_rows = 0;
    std::size_t peak_forward = 0, peak_reverse = 0;
};

void insert_state(States &layer, const Trace &trace, const char *phase, int cut) {
    const auto code = key(trace.cut);
    if (layer.size() == state_limit && layer.find(code) == layer.end()) {
        throw Frontier{phase, cut, Limit::states};
    }
    layer.try_emplace(code, trace);
}

States descendants(const Graph &graph, const Prefix &prefix, Color fixed, Counts &counts,
                   Time deadline) {
    States layer{{key(prefix.cut), {prefix.cut, prefix.roots}}};
    for (int i = 3; i < split && !layer.empty(); ++i) {
        States next;
        for (const auto &entry : layer) {
            check_time(deadline, "forward", i + 1);
            auto &trace = entry.second;
            for (Color q : graph.roots.values) {
                auto &edge = graph.get(i, local_of(trace.cut), q);
                if (!graph.valid(edge, fixed)) continue;
                Cut out = forward(edge, trace.cut, 6);
                Trace next_trace{out, trace.roots};
                next_trace.roots[i+1] = q;
                insert_state(next, next_trace, "forward", i + 1);
            }
        }
        counts.reached += next.size();
        counts.peak_forward = std::max(counts.peak_forward, next.size());
        layer = std::move(next);
    }
    return layer;
}

bool reverse_join(const Graph &graph, Cut terminal, Color fixed, const States &left,
                  Roots &winner, Counts &counts, Time deadline) {
    if (left.empty()) return false;
    ++counts.left_rows;
    States layer{{key(terminal), {terminal, {}}}};
    for (int i = 28; i >= split && !layer.empty(); --i) {
        States prior;
        auto &station = graph.layers[i];
        for (const auto &entry : layer) {
            check_time(deadline, "reverse", i);
            auto &trace = entry.second;
            for (int choice : station.incoming[graph.index(local_of(trace.cut))]) {
                auto &edge = station.edges[choice];
                if (!graph.valid(edge, fixed)) continue;
                Cut in = backward(edge, trace.cut);
                assert(forward(edge, in, 6) == trace.cut);
                Trace prior_trace{in, trace.roots};
                prior_trace.roots[i+1] = trace.cut[0];
                insert_state(prior, prior_trace, "reverse", i);
            }
        }
        counts.reverse += prior.size();
        counts.peak_reverse = std::max(counts.peak_reverse, prior.size());
        layer = std::move(prior);
    }
    if (!layer.empty()) ++counts.right_rows;
    for (const auto &entry : layer) {
        check_time(deadline, "join", split);
        auto match = left.find(entry.first);
        if (match == left.end()) continue;
        winner = match->second.roots;
        std::copy(entry.second.roots.begin() + split + 1, entry.second.roots.end(),
                  winner.begin() + split + 1);
        return true;
    }
    return false;
}

Assignment assignment(const Graph &graph, const Roots &roots, Color d1, Color d2, Cut terminal) {
    auto [h, x, y] = graph.initial;
    Assignment values{};
    std::copy(roots.begin(), roots.end(), values.begin());
    values[30] = x; values[31] = y;
    Cut cut{h, x, y};
    Color m = 0, p = 0;
    for (int i = 0; i < 29; ++i) {
        auto &edge = graph.get(i, local_of(cut), roots[i+1]);
        auto e = edge.effect;
        values[32+i] = ad[inv[p]][e.a];
        m = mul[e.c][m];
        const Color guess = i < 3 ? d1 : d2;
        assert(values[32+i] == ad[mul[guess][inv[m]]][e.b]);
        p = mul[e.d][p];
        cut = forward(edge, cut, i < 3 ? 5 : 6);
    }
    assert(cut == terminal);
    return values;
}

void print_trace(const char *name, const Assignment &trace) {
    std::cout << name;
    for (Color color : trace) std::cout << ' ' << int(color);
    std::cout << '\n';
}

void run(Local seed, Color sx, Color sy) {
    const auto begin = Clock::now();
    const auto deadline = begin + std::chrono::milliseconds(89'900);
    std::size_t station_inputs = 0, prefix_count = 0, prefix_index = 0;
    Key eligible = 0, rejected = 0, joined = 0, completed = 0;
    int v_current = -1;
    Counts counts;
    Limit limit = Limit::complete;
    Prefix *current_prefix = nullptr;
    Endpoint current_endpoint{};
    std::vector<Prefix> prefixes;
    try {
        Graph graph(seed, deadline);
        station_inputs = graph.checked;
        prefixes = openings(graph, deadline);
        prefix_count = prefixes.size();
        for (auto &prefix : prefixes) {
            current_prefix = &prefix;
            ++prefix_index;
            for (int v = 0; v < 60; ++v) {
                v_current = v;
                current_endpoint = invert_late(seed, prefix.u, v, prefix.d1, sx, sy);
                check_time(deadline, "endpoint", 29);
                const auto &end = current_endpoint;
                if (end.m != mul[end.cut[1]][inv[prefix.first]]) {
                    ++rejected;
                    ++completed;
                    continue;
                }
                ++eligible;
                const Color fixed = mul[mul[seed[2]][end.d2]][prefix.first];
                const Color prefix_m = mul[graph.right_word(local_of(prefix.cut))][inv[prefix.first]];
                assert(ad[end.cut[3]][seed[1]] == end.cut[1] && ad[end.cut[4]][seed[2]] == end.cut[2]);
                assert(ad[mul[end.m][inv[prefix_m]]][prefix.cut[5]] == end.cut[5]);
                auto left = descendants(graph, prefix, fixed, counts, deadline);
                Roots roots{};
                if (reverse_join(graph, end.cut, fixed, left, roots, counts, deadline)) {
                    ++joined;
                    ++completed;
                    print_trace("witness", assignment(graph, roots, prefix.d1, end.d2, end.cut));
                    throw Frontier{"join", split, Limit::witness};
                }
                ++completed;
            }
        }
    } catch (const Frontier &frontier) {
        limit = frontier.reason;
        std::cout << "frontier " << prefix_index << ' ' << v_current << ' ' << frontier.phase << ' '
                  << frontier.cut << ' ' << static_cast<int>(limit) << '\n';
        if (current_prefix) {
            const auto &p = *current_prefix;
            const auto &end = current_endpoint;
            std::cout << "frontier_row";
            for (int i = 1; i <= 3; ++i) std::cout << ' ' << int(p.roots[i]);
            std::cout << ' ' << int(p.d1) << ' ' << int(p.u) << ' ' << int(end.m) << ' ' << int(end.d2);
            for (auto color : end.cut) std::cout << ' ' << int(color);
            std::cout << '\n';
        }
    }
    std::cout << "seed " << int(seed[0]) << ' ' << int(seed[1]) << ' ' << int(seed[2])
              << " station_inputs " << station_inputs << " prefixes " << prefix_count
              << " rows " << 60 * prefix_count << " eligible " << eligible << " rejected " << rejected
              << " completed " << completed
              << " left_rows " << counts.left_rows << " right_rows " << counts.right_rows
              << " forward_states " << counts.reached << " reverse_states " << counts.reverse
              << " peak_forward " << counts.peak_forward << " peak_reverse " << counts.peak_reverse
              << " joined_rows " << joined << " limit " << static_cast<int>(limit)
              << " milliseconds " << std::chrono::duration_cast<std::chrono::milliseconds>(Clock::now() - begin).count()
              << '\n';
}

int main(int argc, char **argv) {
    assert(argc == 4 || argc == 6);
    const auto color = [](const char *text) {
        int n = std::stoi(text);
        assert(0 <= n && n < 60);
        return static_cast<Color>(n);
    };
    const Local seed{color(argv[1]), color(argv[2]), color(argv[3])};
    const Color sx = argc == 6 ? color(argv[4]) : 0, sy = argc == 6 ? color(argv[5]) : 0;
    for (auto &row : mul) for (auto &color : row) color = integer();
    for (Color a = 0; a < 60; ++a) for (Color b = 0; b < 60; ++b)
        if (!mul[a][b]) inv[a] = b;
    for (Color a = 0; a < 60; ++a) for (Color b = 0; b < 60; ++b) {
        ad[a][b] = mul[mul[a][b]][inv[a]];
        transporter[b][ad[a][b]] |= Key(1) << a;
    }
    std::array<Local, 2> seeds{};
    for (auto &seed : seeds) for (auto &color : seed) color = integer();
    for (auto &tape : stations) {
        tape.dead = integer(); tape.retained = integer(); tape.events.resize(integer());
        for (auto &event : tape.events) event = {integer(), integer(), integer()};
    }
    late.resize(integer());
    for (auto &event : late) event = {integer(), integer(), integer()};
    assert(ad[sx][seed[1]] == seed[1] && ad[sy][seed[2]] == seed[2]);
    run(seed, sx, sy);
}
