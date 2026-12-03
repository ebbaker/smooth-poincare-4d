// 3 December 2026, for Edward B. Baker III with OpenAI Codex.
// Reuse the E78 suffix join and read the changed first station through its exact opening.
// Renaming main removes its implicit return, and this inherited entry point is unused.
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wreturn-type"
#elif defined(__GNUC__)
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#endif
#define main e78_original_main
#include "m2c_e78_reverse.cpp"
#undef main
#ifdef __clang__
#pragma clang diagnostic pop
#elif defined(__GNUC__)
#pragma GCC diagnostic pop
#endif

struct Opening {
    Prefix prefix;
    Color past;
};

Edge opening_edge(const Graph &graph, const Tape &first, int i, Local from, Color q) {
    if (i != 0) return graph.get(i, from, q);
    const auto effect = read_station(first, graph.initial[0], from, q);
    Local to{q, ad[effect.dx][from[1]], ad[effect.dy][from[2]]};
    return {from, to, effect};
}

std::vector<Opening> exact_openings(const Graph &graph, const Tape &first, Time deadline) {
    const auto [h, x, y] = graph.initial;
    std::vector<Opening> result;
    for (Color q1 : graph.roots.values) for (Color q2 : graph.roots.values)
        for (Color q3 : graph.roots.values) {
            check_time(deadline, "opening", 3);
            Roots roots{h, q1, q2, q3};
            Cut cut{h, x, y};
            Color m = 0, p = 0, u = 0;
            Key permitted = (Key(1) << 60) - 1;
            for (int i = 0; i < 3; ++i) {
                const auto edge = opening_edge(graph, first, i, local_of(cut), roots[i+1]);
                const auto e = edge.effect;
                const Color initial = ad[inv[p]][e.a];
                m = mul[e.c][m];
                permitted &= transporter[ad[inv[m]][e.b]][initial];
                u = mul[initial][u];
                p = mul[e.d][p];
                cut = forward(edge, cut, 5);
            }
            // For i>3, M_i = A_i A_3^-1 M_3 = A_i anchor^-1.
            const Color anchor = mul[inv[m]][graph.right_word(local_of(cut))];
            for (int d = 0; d < 60; ++d)
                if (permitted & (Key(1) << d))
                    result.push_back({{cut, roots, Color(d), anchor, u}, p});
        }
    return result;
}

void audit_first(const Graph &graph, const Tape &first, Time deadline) {
    Key tested = 0, past_differs = 0, old_rail_identity_fails = 0, reachable_fails = 0;
    for (Color p : graph.roots.values) for (Color x : graph.xs.values)
        for (Color y : graph.ys.values) {
            check_time(deadline, "first_audit", 1);
            Local from{p, x, y};
            for (Color q : graph.roots.values) {
                const auto edge = opening_edge(graph, first, 0, from, q);
                const auto e = edge.effect;
                const auto d_hat = mul[inv[edge.to[2]]][y];
                const auto c_hat = mul[graph.right_word(edge.to)][inv[graph.right_word(from)]];
                assert(e.c == 0);
                past_differs += (e.d != d_hat);
                const bool failed = mul[d_hat][e.a] != mul[e.b][c_hat];
                old_rail_identity_fails += failed;
                reachable_fails += from == graph.initial && failed;
                ++tested;
            }
        }
    std::cout << "first_audit tested " << tested << " past_differs " << past_differs
              << " old_rail_identity_fails " << old_rail_identity_fails
              << " reachable_old_rail_identity_fails " << reachable_fails << '\n';
}

Assignment exact_assignment(const Graph &graph, const Tape &first, const Roots &roots,
                            Color d1, Color d2, Cut terminal) {
    const auto [h, x, y] = graph.initial;
    Assignment values{};
    std::copy(roots.begin(), roots.end(), values.begin());
    values[30] = x;
    values[31] = y;
    Cut cut{h, x, y};
    Color m = 0, p = 0;
    for (int i = 0; i < 29; ++i) {
        const auto edge = opening_edge(graph, first, i, local_of(cut), roots[i+1]);
        const auto e = edge.effect;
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

void search(Local seed, const Tape &first) {
    const auto begin = Clock::now();
    const auto deadline = begin + std::chrono::milliseconds(179'900);
    Key station_inputs = 0, openings = 0, completed = 0, eligible = 0;
    std::size_t prefix_index = 0;
    int cut_v = -1;
    Counts counts;
    Limit limit = Limit::complete;
    try {
        const Graph graph(seed, deadline);
        station_inputs = graph.checked;
        audit_first(graph, first, deadline);
        const auto prefixes = exact_openings(graph, first, deadline);
        openings = prefixes.size();
        for (const auto &opening : prefixes) {
            const auto &prefix = opening.prefix;
            ++prefix_index;
            for (int v = 0; v < 60; ++v) {
                cut_v = v;
                check_time(deadline, "endpoint", 29);
                const auto end = invert_late(seed, prefix.u, v, prefix.d1, 0, 0);
                if (end.m == mul[end.cut[1]][inv[prefix.first]]) {
                    ++eligible;
                    // For i>3, P_(i-1) = y_(i-1)^-1 y_3 P_3.
                    const Color fixed = mul[mul[mul[prefix.cut[2]][opening.past]][end.d2]][prefix.first];
                    const Color prefix_m = mul[graph.right_word(local_of(prefix.cut))][inv[prefix.first]];
                    assert(ad[end.cut[3]][seed[1]] == end.cut[1]);
                    assert(ad[end.cut[4]][seed[2]] == end.cut[2]);
                    assert(ad[mul[end.m][inv[prefix_m]]][prefix.cut[5]] == end.cut[5]);
                    const auto left = descendants(graph, prefix, fixed, counts, deadline);
                    Roots roots{};
                    if (reverse_join(graph, end.cut, fixed, left, roots, counts, deadline)) {
                        ++completed;
                        std::cout << "join D1 " << int(prefix.d1) << " U " << int(prefix.u)
                                  << " V " << v << " D2 " << int(end.d2) << " M " << int(end.m) << '\n';
                        print_trace("witness", exact_assignment(graph, first, roots, prefix.d1, end.d2, end.cut));
                        throw Frontier{"join", split, Limit::witness};
                    }
                }
                ++completed;
            }
        }
    } catch (const Frontier &frontier) {
        limit = frontier.reason;
        std::cout << "frontier " << prefix_index << ' ' << cut_v << ' ' << frontier.phase
                  << ' ' << frontier.cut << ' ' << static_cast<int>(limit) << '\n';
    }
    std::cout << "counts station_inputs " << station_inputs << " prefixes " << openings
              << " rows " << 60 * openings << " eligible " << eligible << " completed " << completed
              << " left_rows " << counts.left_rows << " right_rows " << counts.right_rows
              << " forward_states " << counts.reached << " reverse_states " << counts.reverse
              << " peak_forward " << counts.peak_forward << " peak_reverse " << counts.peak_reverse
              << " limit " << static_cast<int>(limit)
              << " milliseconds "
              << std::chrono::duration_cast<std::chrono::milliseconds>(Clock::now() - begin).count()
              << '\n';
}

int main(int argc, char **argv) {
    assert(argc == 4);
    const auto color = [](const char *text) {
        const int n = std::stoi(text);
        assert(0 <= n && n < 60);
        return static_cast<Color>(n);
    };
    const Local seed{color(argv[1]), color(argv[2]), color(argv[3])};
    for (auto &row : mul) for (auto &value : row) value = integer();
    for (Color a = 0; a < 60; ++a) for (Color b = 0; b < 60; ++b)
        if (!mul[a][b]) inv[a] = b;
    for (Color a = 0; a < 60; ++a) for (Color b = 0; b < 60; ++b) {
        ad[a][b] = mul[mul[a][b]][inv[a]];
        transporter[b][ad[a][b]] |= Key(1) << a;
    }
    for (int i = 0; i < 6; ++i) integer();
    const auto read_tape = [] {
        Tape tape{};
        tape.dead = integer();
        tape.retained = integer();
        tape.events.resize(integer());
        for (auto &event : tape.events) event = {integer(), integer(), integer()};
        return tape;
    };
    for (auto &tape : stations) tape = read_tape();
    late.resize(integer());
    for (auto &event : late) event = {integer(), integer(), integer()};
    search(seed, read_tape());
}
