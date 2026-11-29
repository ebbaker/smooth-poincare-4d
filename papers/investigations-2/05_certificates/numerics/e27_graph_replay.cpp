// Independent E27 finite traversal, using E21's E15 free-word primitives and column lift.
#define SP4_CERT_E21_EMBEDDED
#include "e21_join_replay.cpp"

namespace {
using PairSet = std::unordered_set<Pair, Hash>;
const Pair seed{"XyyyxYYYY", "XYxxY"};
const std::array<Pair, 4> twists{Pair{"xy", "y"}, Pair{"xY", "y"},
                                 Pair{"x", "yx"}, Pair{"x", "yX"}};

size_t height(const Pair& pair) {
    return pair[0].size() + pair[1].size();
}

Pair canonical_image(const Pair& pair, const Pair& basis) {
    return ordered(least(substitute(pair[0], basis, true)),
                   least(substitute(pair[1], basis, true)));
}

Pair signed_minimum(const Pair& pair) {
    const auto orbit = signed_orbit(pair);
    return *orbit.begin();
}

struct Plateau {
    std::vector<Pair> equal;
    Pair departure;
};

Plateau scan_level(const Pair& root) {
    Plateau result{{root}, {}};
    PairSet seen{root};
    for (size_t i = 0; i < result.equal.size(); ++i) {
        const Pair current = result.equal[i];
        for (const auto& twist : twists) {
            const Pair twisted = canonical_image(current, twist);
            if (height(twisted) > height(root)) continue;
            Pair next = signed_minimum(twisted);
            if (height(next) < height(root)) {
                result.departure = std::move(next);
                return result;
            }
            if (seen.insert(next).second) result.equal.push_back(std::move(next));
        }
    }
    return result;
}

Pair minimize(Pair pair) {
    pair = signed_minimum(canonical(pair));
    while (true) {
        auto level = scan_level(pair);
        if (level.departure[0].empty()) {
            return *std::min_element(level.equal.begin(), level.equal.end());
        }
        pair = std::move(level.departure);
    }
}

class ProductEdges {
public:
    explicit ProductEdges(std::string_view order) : order_(order) {}

    template<typename Emit>
    bool visit(const Pair& state, int bound, const Emit& emit, const Word& held = "") {
        for (int fixed : {0, 1}) {
            const Word& u = state[1 - fixed];
            const Word& v = state[fixed];
            if (!held.empty() && v != held) continue;
            const auto& representatives_u = rotations(u);
            const auto& representatives_v = rotations(v);
            const int room = (bound - static_cast<int>(u.size() + 2 * v.size())) / 2;
            for (const auto& r : representatives_u) {
                for (const auto& s : representatives_v) {
                    const Word overlap = reduce(r + s, true);
                    if (overlap.size() + v.size() <= static_cast<size_t>(bound)) {
                        if (!emit(ordered(least(overlap), v), v)) return false;
                    }
                    if (room <= 0) continue;
                    Word bridge;
                    const auto extend = [&](const auto& self, int left) -> bool {
                        if (left == 0) return true;
                        for (char c : order_) {
                            if (bridge.empty()) {
                                if (c == r.front() || c == inverse(r.back())) continue;
                            } else if (c == inverse(bridge.back())) {
                                continue;
                            }
                            bridge.push_back(c);
                            if (c != s.back() && c != inverse(s.front())) {
                                const Word product = r + bridge + s + inverse(bridge);
                                if (!emit(ordered(least(product), v), v)) return false;
                            }
                            if (!self(self, left - 1)) return false;
                            bridge.pop_back();
                        }
                        return true;
                    };
                    if (!extend(extend, room)) return false;
                }
            }
        }
        return true;
    }

private:
    const std::set<Word>& rotations(const Word& word) {
        auto [entry, fresh] = rotations_.try_emplace(word);
        if (fresh) entry->second = representatives(word);
        return entry->second;
    }

    std::string_view order_;
    std::unordered_map<Word, std::set<Word>> rotations_;
};

struct ReducedGraph {
    Component graph;
    PairSet keys;
    size_t baseline_members = 0;
    size_t exit_count = 0;
    size_t local_raw_count = 0;
    size_t max_plateau = 0;
};

ReducedGraph interleaved(const Pair& start, int bound, const PairSet& baseline,
                         std::map<Matrix, Pair>& bases) {
    constexpr size_t limit = 250000;
    constexpr size_t emission_limit = 15000000;
    ReducedGraph out;
    ProductEdges edges("XYxy");  // Complete reachability does not depend on emission order.
    std::unordered_map<Pair, Pair, Hash> reductions;
    PairSet seen;
    auto& graph = out.graph;
    graph.queue.push_back(minimize(start));
    seen.insert(graph.queue.front());
    const auto deadline = Clock::now() + std::chrono::seconds(175);
    for (; graph.expanded < graph.queue.size(); ++graph.expanded) {
        require(Clock::now() < deadline, "E25 independent traversal deadline");
        const Pair current = graph.queue[graph.expanded];
        const auto level = scan_level(current);
        require(level.departure[0].empty(), "reduction retained a nonminimal plateau");
        out.max_plateau = std::max(out.max_plateau, level.equal.size());
        for (const Pair& exit : level.equal) {
            ++out.exit_count;
            PairSet local;
            edges.visit(exit, bound, [&](Pair next, const Word&) {
                require(++graph.emissions <= emission_limit, "E25 independent emission cap");
                if (!local.insert(next).second) return true;
                ++out.local_raw_count;
                next = signed_minimum(next);
                if (reductions.size() == 300000) reductions.clear();
                auto [entry, fresh] = reductions.try_emplace(next);
                if (fresh) entry->second = minimize(next);
                const Pair& reduced = entry->second;
                if (!seen.insert(reduced).second) return true;
                require(std::abs(determinant(reduced)) == 1, "nonunimodular state");
                require(graph.queue.size() < limit, "E25 independent state cap");
                graph.queue.push_back(reduced);
                return true;
            });
        }
    }
    for (const Pair& p : graph.queue) {
        const Pair key = orbit_key(p, bases);
        if (out.keys.insert(key).second) out.baseline_members += baseline.count(key);
    }
    return out;
}

void print_interleaved(const char* label, const ReducedGraph& graph) {
    print_graph(label, graph.graph);
    Component keys;
    keys.queue.assign(graph.keys.begin(), graph.keys.end());
    print_graph("exact_keys", keys);
    std::cout << "exit_statistics " << graph.exit_count << ' ' << graph.local_raw_count << ' '
              << graph.max_plateau << ' ' << graph.baseline_members << '\n';
}

PairSet baseline_keys(std::map<Matrix, Pair>& bases) {
    PairSet baseline;
    const auto ak_baseline = full_component(ak, 18, 10000);
    const auto seed_baseline = full_component(seed, 18, 15000);
    for (const auto* graph : {&ak_baseline, &seed_baseline}) {
        require(graph->expanded == graph->queue.size(), "baseline incomplete");
        for (const Pair& p : graph->queue) baseline.insert(orbit_key(p, bases));
    }
    return baseline;
}

void run_interleaved() {
    std::map<Matrix, Pair> bases;
    const PairSet baseline = baseline_keys(bases);
    Component keys;
    keys.queue.assign(baseline.begin(), baseline.end());
    print_graph("baseline", keys);
    const auto right = interleaved(ak, 24, baseline, bases);
    print_interleaved("AK", right);
    const auto left = interleaved(p1, 26, baseline, bases);
    print_interleaved("P1", left);
    size_t shared = 0;
    for (const Pair& k : left.keys) shared += right.keys.count(k);
    std::cout << "intersection " << shared << '\n';
}

struct Prefix {
    Component graph;
    std::vector<int> depths;
};

Prefix prefix(const Pair& start, int bound, int radius = -1, const Word& held = "") {
    constexpr size_t limit = 100000;
    Prefix result;
    ProductEdges edges("xXyY");  // Preserve the frozen discovery order at the prefix cut.
    PairSet seen;
    auto& graph = result.graph;
    graph.queue.push_back(canonical(start));
    result.depths.push_back(0);
    seen.insert(graph.queue.front());
    const auto deadline = Clock::now() + std::chrono::seconds(360);
    for (; graph.expanded < graph.queue.size(); ++graph.expanded) {
        if (result.depths[graph.expanded] == radius) break;
        require(Clock::now() < deadline, "E26 independent traversal deadline");
        const Pair current = graph.queue[graph.expanded];
        const bool complete = edges.visit(current, bound, [&](Pair candidate, const Word&) {
            ++graph.emissions;
            if (!seen.insert(candidate).second) return true;
            require(std::abs(determinant(candidate)) == 1, "nonunimodular state");
            graph.queue.push_back(std::move(candidate));
            result.depths.push_back(result.depths[graph.expanded] + 1);
            return graph.queue.size() < limit;
        }, held);
        if (!complete) break;
    }
    return result;
}

void print_matches(const std::string& tag, const Prefix& target,
                   const std::map<Word, std::vector<std::pair<size_t, Word>>>& index) {
    print_graph(tag.c_str(), target.graph);
    for (size_t j = 0; j < target.graph.queue.size(); ++j) {
        const auto& pair = target.graph.queue[j];
        for (int i : {0, 1}) {
            const auto entry = index.find(pair[i]);
            if (entry == index.end()) continue;
            for (const auto& [id, partner] : entry->second) {
                std::cout << tag << ' ' << id << ' ' << j << ' ' << pair[i] << ' '
                          << partner << ' ' << pair[1 - i] << '\n';
            }
        }
    }
}

void run_held() {
    const auto native = prefix(p1, 26, 2);
    print_graph("P1", native.graph);
    std::map<Word, std::vector<std::pair<size_t, Word>>> index;
    std::array<size_t, 3> counts{};
    for (size_t id = 0; id < native.graph.queue.size(); ++id) {
        const auto& pair = native.graph.queue[id];
        for (int i : {0, 1}) index[pair[i]].emplace_back(id, pair[1 - i]);
        ++counts.at(native.depths[id]);
    }
    std::cout << "native_depths " << counts[0] << ' ' << counts[1] << ' ' << counts[2]
              << ' ' << index.size() << '\n';
    for (const auto& [name, input] : {std::pair{"ak", ak}, std::pair{"k3", seed}}) {
        for (int bound : {24, 26, 28}) {
            print_matches(name + std::to_string(bound), prefix(input, bound), index);
        }
    }
}

struct PortalNeighborhood {
    PairSet first_keys;
    PairSet returned_keys;
    std::vector<Pair> returned_states;
};

PortalNeighborhood portal_neighborhood(std::map<Matrix, Pair>& bases) {
    const auto deadline = Clock::now() + std::chrono::seconds(180);
    const Pair start = canonical({"XYXYxyyXXY", "xxyXXXY"});
    ProductEdges edges("XYxy");
    Component first, elevated, returned;
    PairSet first_set, second_set, first_keys, second_keys;
    edges.visit(start, 36, [&](Pair successor, const Word&) {
        ++first.emissions;
        first_set.insert(std::move(successor));
        return true;
    });
    first.queue.assign(first_set.begin(), first_set.end());
    std::sort(first.queue.begin(), first.queue.end());
    first.expanded = 1;
    for (const Pair& p : first.queue) {
        require(Clock::now() < deadline, "E30 first-set comparison deadline");
        if (height(p) >= 27) elevated.queue.push_back(p);
        first_keys.insert(orbit_key(p, bases));
    }
    print_graph("first", first);
    for (const Pair& p : elevated.queue) {
        require(Clock::now() < deadline, "E30 second-set traversal deadline");
        edges.visit(p, 26, [&](Pair successor, const Word&) {
            ++returned.emissions;
            second_set.insert(std::move(successor));
            return true;
        });
        ++elevated.expanded;
    }
    print_graph("elevated", elevated);
    returned.queue.assign(second_set.begin(), second_set.end());
    for (const Pair& p : returned.queue) {
        require(Clock::now() < deadline, "E30 second-set comparison deadline");
        second_keys.insert(orbit_key(p, bases));
    }
    print_graph("returned", returned);
    return {std::move(first_keys), std::move(second_keys), std::move(returned.queue)};
}

void run_portal(const Pair& comparison_root, int bound, const char* label) {
    std::map<Matrix, Pair> bases;
    const auto target = interleaved(comparison_root, bound, {}, bases);
    print_interleaved(label, target);
    const auto portal = portal_neighborhood(bases);
    const auto compare = [&](const char* label, const PairSet& keys) {
        Component component;
        component.queue.assign(keys.begin(), keys.end());
        print_graph(label, component);
        size_t hits = 0;
        for (const Pair& k : keys) hits += target.keys.count(k);
        std::cout << "intersection " << hits << '\n';
    };
    compare("first_keys", portal.first_keys);
    compare("returned_keys", portal.returned_keys);
}

void run_return_ball() {
    constexpr size_t limit = 150000;
    std::map<Matrix, Pair> bases;
    const auto target = interleaved(ak, 24, {}, bases);
    print_interleaved("AK", target);
    const auto native = interleaved(p1, 26, {}, bases);
    print_interleaved("P1", native);
    const auto portal = portal_neighborhood(bases);
    Component graph;
    for (const Pair& p : portal.returned_states) {
        if (!native.keys.count(orbit_key(p, bases))) graph.queue.push_back(p);
    }
    print_graph("seeds", graph);
    print_members("seed", graph);
    const size_t nseeds = graph.queue.size();
    require(nseeds == 56, "incorrect E31 seed count");
    PairSet seen(graph.queue.begin(), graph.queue.end());
    PairSet keys;
    const auto deadline = Clock::now() + std::chrono::seconds(180);
    std::array<size_t, 3> by_depth{nseeds, 0, 0};
    std::array<size_t, 2> emissions{};
    std::string_view stop = "radius_exhausted";
    ProductEdges edges("xXyY");
    for (int layer = 0; layer < 2 && stop == "radius_exhausted"; ++layer) {
        const size_t end = graph.queue.size();
        std::sort(graph.queue.begin() + graph.expanded, graph.queue.end());
        for (; graph.expanded < end; ++graph.expanded) {
            const Pair current = graph.queue[graph.expanded];
            const bool complete = edges.visit(current, 26, [&](Pair candidate, const Word&) {
                if (Clock::now() >= deadline) {
                    stop = "seconds_cap";
                    return false;
                }
                ++graph.emissions;
                ++emissions[layer];
                if (!seen.insert(candidate).second) return true;
                require(std::abs(determinant(candidate)) == 1, "nonunimodular state");
                graph.queue.push_back(std::move(candidate));
                ++by_depth[layer + 1];
                if (graph.queue.size() == limit) {
                    stop = "state_cap";
                    return false;
                }
                return true;
            });
            if (!complete) break;
        }
    }
    std::array<size_t, 3> matching_states{}, outside_native{};
    size_t i = 0;
    for (size_t layer = 0; layer < by_depth.size(); ++layer) {
        const size_t end = i + by_depth[layer];
        for (; i < end; ++i) {
            const Pair key = orbit_key(graph.queue[i], bases);
            keys.insert(key);
            if (target.keys.count(key)) ++matching_states[layer];
            if (!native.keys.count(key)) ++outside_native[layer];
        }
    }
    print_graph("return_ball", graph);
    std::cout << "status " << stop << '\n';
    std::cout << "discoveries_by_depth " << by_depth[0] << ' ' << by_depth[1] << ' '
              << by_depth[2] << '\n';
    std::cout << "emissions_by_source_depth " << emissions[0] << ' ' << emissions[1] << '\n';
    std::cout << "target_matching_states " << matching_states[0] << ' ' << matching_states[1]
              << ' ' << matching_states[2] << '\n';
    std::cout << "native_miss_states " << outside_native[0] << ' ' << outside_native[1]
              << ' ' << outside_native[2] << '\n';
    Component distinct;
    distinct.queue.assign(keys.begin(), keys.end());
    print_graph("return_ball_keys", distinct);
    size_t matches = 0, misses = 0;
    for (const Pair& key : keys) {
        matches += target.keys.count(key);
        misses += !native.keys.count(key);
    }
    std::cout << "target_matching_keys " << matches << '\n';
    std::cout << "native_miss_keys " << misses << '\n';
}
}  // namespace

int main(int argc, char** argv) {
    if (argc == 2 && std::string_view(argv[1]) == "--reduced") {
        run_interleaved();
    } else if (argc == 2 && std::string_view(argv[1]) == "--held") {
        run_held();
    } else if (argc == 2 && std::string_view(argv[1]) == "--portal") {
        run_portal(ak, 24, "AK");
    } else if (argc == 2 && std::string_view(argv[1]) == "--portal-native") {
        run_portal(p1, 26, "P1");
    } else if (argc == 2 && std::string_view(argv[1]) == "--return-ball") {
        run_return_ball();
    } else if (argc == 2 && std::string_view(argv[1]) == "--baseline") {
        std::map<Matrix, Pair> bases;
        const PairSet baseline = baseline_keys(bases);
        Component members;
        members.queue.assign(baseline.begin(), baseline.end());
        print_members("key", members);
    } else if (argc == 6 && std::string_view(argv[1]) == "--fixed") {
        const Word held = argv[3];
        const int bound = std::stoi(argv[2]);
        const auto result = prefix({held, argv[4]}, bound, -1, held);
        print_graph("fixed", result.graph);
        const Pair goal = canonical({held, argv[5]});
        const bool present = std::find(result.graph.queue.begin(), result.graph.queue.end(), goal)
            != result.graph.queue.end();
        std::cout << "goal_present " << present << '\n';
    } else {
        throw std::invalid_argument(
            "expected --reduced, --held, --baseline, --portal, --portal-native, --return-ball, "
            "or --fixed height held source target");
    }
}
