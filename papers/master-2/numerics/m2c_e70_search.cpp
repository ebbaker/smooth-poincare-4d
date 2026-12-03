// E70 bounded search on the frozen A5 seeds. Compile with C++17 and feed the
// output of m2c_e70_compile.py to stdin. A witness reports 30 roots and the 31
// original page colors for the literal verifier in that script.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>

using Color = std::uint8_t;
constexpr Color identity = 0;
constexpr Color unchosen = 60;
constexpr int transition_limit = 5'000'000;

Color multiply[60][60], inverse[60], conjugate[60][60];
struct Circuit {
    std::vector<std::array<int, 2>> operations;
    std::array<int, 6> outputs;
};
struct Effect {
    Color required, continuing, earlier, later;
    std::array<Color, 2> hole_factors;
};
struct Crossing { int high, low, power; };
struct State {
    Color root, earlier, later;
    std::array<Color, 2> holes, hole_factors, donor_products;
};

int read_int() {
    int value;
    std::cin >> value;
    assert(std::cin);
    return value;
}

Color read_color() {
    int value = read_int();
    assert(value >= 0 && value < 60);
    return static_cast<Color>(value);
}

Effect evaluate(const Circuit &circuit, Color h, Color p, Color q, Color x, Color y) {
    std::vector<Color> values{identity, h, p, q, x, y};
    values.reserve(6 + circuit.operations.size());
    auto get = [&](int name) { return name < 0 ? inverse[values[-name]] : values[name]; };
    for (auto [left, right] : circuit.operations)
        values.push_back(multiply[get(left)][get(right)]);
    const auto &out = circuit.outputs;
    return {get(out[0]), get(out[1]), get(out[2]), get(out[3]), {get(out[4]), get(out[5])}};
}

struct Search {
    const std::array<Circuit, 29> &circuits;
    const std::vector<Crossing> &late;
    const Color h, x, y;
    std::vector<Color> root_class;
    std::vector<Color> last_root;
    std::unordered_map<std::uint32_t, Effect> cache;
    std::array<Color, 30> roots{};
    std::array<Color, 29> initial_sections{};
    std::array<int, 29> tested{}, extended{};
    int transitions = 0, guesses1 = 0, guesses2 = 0;
    int leaves = 0, match_d1 = 0, match_d2 = 0, match_both = 0;
    int holes_closed = 0, x_filled = 0, y_filled = 0, both_filled = 0;
    int raw_holes_closed = 0, raw_x_filled = 0, raw_y_filled = 0, raw_both_filled = 0;
    bool exhausted_budget = false, witnessed = false;

    Search(const std::array<Circuit, 29> &c, const std::vector<Crossing> &l,
           std::array<Color, 3> seed) : circuits(c), late(l), h(seed[0]), x(seed[1]), y(seed[2]) {
        for (const auto &row : conjugate) root_class.push_back(row[h]);
        std::sort(root_class.begin(), root_class.end());
        root_class.erase(std::unique(root_class.begin(), root_class.end()), root_class.end());
        last_root.push_back(h);
        roots[0] = h;
    }

    Effect station_effect(int station, Color p, Color q, Color sx, Color sy) {
        std::uint32_t key = ((((station * 60 + p) * 60 + q) * 60 + sx) * 60 + sy);
        auto found = cache.find(key);
        if (found != cache.end()) return found->second;
        Effect effect = evaluate(circuits[station], h, p, q, sx, sy);
        cache.emplace(key, effect);
        return effect;
    }

    bool complete_leaf(const State &state, Color d1, Color d2) {
        ++leaves;
        std::array<Color, 4> totals{state.holes[0], state.holes[1],
                                    conjugate[state.earlier][state.donor_products[0]],
                                    conjugate[state.earlier][state.donor_products[1]]};
        std::array<Color, 4> factors{};
        for (auto event : late) {
            Color by = totals[event.low];
            if (event.power < 0) by = inverse[by];
            factors[event.high] = multiply[by][factors[event.high]];
            totals[event.high] = conjugate[by][totals[event.high]];
        }
        const Color actual_d1 = multiply[factors[2]][state.earlier];
        const Color actual_d2 = multiply[factors[3]][state.earlier];
        const bool first = actual_d1 == d1;
        const bool second = actual_d2 == d2;
        const bool closed_x = totals[0] == x;
        const bool closed_y = totals[1] == y;
        const Color slope_x = multiply[factors[0]][state.hole_factors[0]];
        const Color slope_y = multiply[factors[1]][state.hole_factors[1]];
        const bool fill_x = slope_x == identity;
        const bool fill_y = slope_y == identity;
        raw_holes_closed += closed_x && closed_y;
        raw_x_filled += fill_x;
        raw_y_filled += fill_y;
        raw_both_filled += fill_x && fill_y;
        if (leaves == 1 || (first && match_d1 == 0) || (second && match_d2 == 0)) {
            std::cout << "control " << int(actual_d1) << ' ' << int(actual_d2) << ' '
                      << closed_x << ' ' << closed_y << ' ' << int(slope_x) << ' ' << int(slope_y);
            print_colors();
        }
        match_d1 += first;
        match_d2 += second;
        if (!first || !second) return false;
        ++match_both;
        if (!closed_x || !closed_y) return false;
        ++holes_closed;
        x_filled += fill_x;
        y_filled += fill_y;
        both_filled += fill_x && fill_y;
        if (!fill_x || !fill_y) return false;
        std::cout << "witness";
        print_colors();
        witnessed = true;
        return true;
    }

    void print_colors() const {
        for (Color root : roots) std::cout << ' ' << int(root);
        std::cout << ' ' << int(x) << ' ' << int(y);
        for (Color label : initial_sections) std::cout << ' ' << int(label);
        std::cout << '\n';
    }

    void print_frontier(int station, const State &state, Color d1, Color d2, Color q) const {
        std::cout << "frontier_station " << station + 1 << " d1 " << int(d1)
                  << " d2 " << int(d2) << " next_q " << int(q) << '\n';
        std::cout << "frontier_root_prefix";
        for (int i = 0; i <= station; ++i) std::cout << ' ' << int(roots[i]);
        std::cout << '\n' << "frontier_state earlier later x y longitude_x longitude_y product_1 product_2";
        for (Color field : {state.earlier, state.later, state.holes[0], state.holes[1],
                           state.hole_factors[0], state.hole_factors[1],
                           state.donor_products[0], state.donor_products[1]})
            std::cout << ' ' << int(field);
        std::cout << '\n';
    }

    bool visit(int station, const State &state, Color d1, Color d2) {
        if (station == 29) return complete_leaf(state, d1, d2);
        if (station == 3 && d2 == unchosen) {
            for (Color choice = 0; choice < 60; ++choice) {
                ++guesses2;
                if (visit(station, state, d1, choice)) return true;
            }
            return false;
        }
        const int family = station < 3 ? 0 : 1;
        const Color guess = family == 0 ? d1 : d2;
        const auto &candidates = station == 28 ? last_root : root_class;
        for (Color q : candidates) {
            if (transitions == transition_limit) {
                exhausted_budget = true;
                print_frontier(station, state, d1, d2, q);
                return true;
            }
            ++transitions;
            ++tested[station];
            const auto effect = station_effect(station, state.root, q, state.holes[0], state.holes[1]);
            const Color earlier = multiply[effect.earlier][state.earlier];
            const Color left = conjugate[inverse[state.later]][effect.required];
            const Color right = conjugate[multiply[guess][inverse[earlier]]][effect.continuing];
            if (left != right) continue;
            ++extended[station];
            State next = state;
            next.root = roots[station + 1] = q;
            initial_sections[station] = left;
            next.earlier = earlier;
            next.later = multiply[effect.later][state.later];
            for (int hole = 0; hole < 2; ++hole) {
                const Color by = effect.hole_factors[hole];
                next.holes[hole] = conjugate[by][state.holes[hole]];
                next.hole_factors[hole] = multiply[by][state.hole_factors[hole]];
            }
            const Color normalized = conjugate[inverse[earlier]][effect.continuing];
            next.donor_products[family] = multiply[normalized][state.donor_products[family]];
            if (visit(station + 1, next, d1, d2)) return true;
        }
        return false;
    }

    bool run() {
        State initial{h, identity, identity, {x, y}, {}, {}};
        for (Color choice = 0; choice < 60; ++choice) {
            ++guesses1;
            if (visit(0, initial, choice, unchosen)) break;
        }
        bool complete = !exhausted_budget && !witnessed;
        std::cout << "summary h x y class complete budget witness transitions d1_entered d2_entered cache "
                  << int(h) << ' ' << int(x) << ' ' << int(y) << ' ' << root_class.size() << ' '
                  << complete << ' ' << exhausted_budget << ' ' << witnessed << ' ' << transitions << ' '
                  << guesses1 << ' ' << guesses2 << ' ' << cache.size() << '\n';
        std::cout << "leaf_counts all d1 d2 both holes x_filled y_filled both_filled "
                  << leaves << ' ' << match_d1 << ' ' << match_d2 << ' ' << match_both << ' '
                  << holes_closed << ' ' << x_filled << ' ' << y_filled << ' ' << both_filled << '\n';
        std::cout << "raw_hole_counts closed x_filled y_filled both_filled "
                  << raw_holes_closed << ' ' << raw_x_filled << ' ' << raw_y_filled << ' '
                  << raw_both_filled << '\n';
        for (std::size_t station = 0; station < tested.size(); ++station)
            std::cout << "depth " << station + 1 << ' ' << tested[station] << ' ' << extended[station] << '\n';
        return complete;
    }
};

int main() {
    for (auto &row : multiply)
        for (Color &entry : row) entry = read_color();
    for (int a = 0; a < 60; ++a)
        for (int b = 0; b < 60; ++b)
            if (multiply[a][b] == identity) inverse[a] = b;
    for (int a = 0; a < 60; ++a)
        for (int b = 0; b < 60; ++b)
            conjugate[a][b] = multiply[multiply[a][b]][inverse[a]];
    std::array<std::array<Color, 3>, 3> seeds;
    for (auto &seed : seeds)
        for (auto &entry : seed) entry = read_color();
    std::array<Circuit, 29> circuits;
    for (auto &circuit : circuits) {
        circuit.operations.resize(read_int());
        for (auto &pair : circuit.operations) pair = {read_int(), read_int()};
        for (int &output : circuit.outputs) output = read_int();
    }
    std::vector<Crossing> late(read_int());
    assert(late.size() == 34);
    for (auto &event : late) event = {read_int(), read_int(), read_int()};
    for (const auto &seed : seeds) {
        Search search(circuits, late, seed);
        if (!search.run()) break;
    }
}
