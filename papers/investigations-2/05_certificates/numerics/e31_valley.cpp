// CERT-E31 driver appended to the frozen E19 and E25 declarations.
#include <future>
#include <map>

namespace {
constexpr int low_height = 26;
constexpr int high_height = 36;
constexpr std::size_t discovery_cap = 150'000;
constexpr auto traversal_limit = std::chrono::seconds(180);
const State portal{"XYXYxyyXXY", "xxyXXXY"};

struct Edge {
    State from;
    State to;
    std::size_t fixed;
    Word r, s, bridge, product;
};

using EdgeMap = std::map<State, Edge>;

template <typename Emit>
bool products(const State& from, int height, SignedRotations& rotations, const Emit& emit) {
    return neighbors(from, height, true, rotations,
        [&](std::size_t fixed, const Word& r, const Word& s, const Word& bridge,
            const Word& product) {
            if (product.empty()) throw std::logic_error("empty cyclic product");
            return emit(ordered_pair(canonical_word(product), from[fixed]), fixed,
                        r, s, bridge, product);
        });
}

template <typename States>
std::uint64_t set_digest(const States& states) {
    std::vector<Vertex> vertices;
    vertices.reserve(states.size());
    for (const auto& words : states) {
        vertices.push_back({words, no_parent, 0, {}, {}, {}, {}});
    }
    return state_digest(vertices);
}

std::uint64_t map_digest(const EdgeMap& states) {
    std::vector<State> words;
    words.reserve(states.size());
    for (const auto& entry : states) words.push_back(entry.first);
    return set_digest(words);
}

Search rebuild(const State& root, int bound, std::size_t count,
               std::uint64_t representatives, std::uint64_t keys) {
    Search search(bound, 250'000);
    walk(search, root, {}, nullptr, Clock::now() + std::chrono::seconds(175), 15'000'000);
    if (search.status != "exhausted" || search.expanded != count ||
        search.keys.size() != count || digest(search.states, false) != representatives ||
        digest(search.states, true) != keys) {
        throw std::logic_error("E25 component failed its reconstruction checks");
    }
    return search;
}

struct PortalReturn {
    EdgeMap first, returned;
    std::vector<State> elevated;
    std::uint64_t first_emissions = 0;
    std::uint64_t second_emissions = 0;
};

PortalReturn rebuild_portal() {
    PortalReturn out;
    SignedRotations rotations;
    const State start = canonical_state(portal);
    products(start, high_height, rotations,
        [&](State to, std::size_t i, const Word& r, const Word& s, const Word& g, const Word& p) {
            ++out.first_emissions;
            out.first.try_emplace(to, Edge{start, to, i, r, s, g, p});
            return true;
        });
    for (const auto& entry : out.first) {
        const State& from = entry.first;
        if (length(from) <= low_height) continue;
        out.elevated.push_back(from);
        products(from, low_height, rotations,
            [&](State to, std::size_t i, const Word& r, const Word& s, const Word& g, const Word& p) {
                ++out.second_emissions;
                out.returned.try_emplace(to, Edge{from, to, i, r, s, g, p});
                return true;
            });
    }
    if (out.first.size() != 56'700 || out.elevated.size() != 56'466 ||
        out.returned.size() != 535 || out.first_emissions != 113'680 ||
        out.second_emissions != 949'866 || map_digest(out.first) != 0xd749c07cf7a94a5bULL ||
        set_digest(out.elevated) != 0xdd41925961d37a51ULL ||
        map_digest(out.returned) != 0xf7eb5dc0eb849cd6ULL) {
        throw std::logic_error("E30 excursion failed its reconstruction checks");
    }
    return out;
}

struct LevelResult {
    EdgeMap states;
    StateSet keys, outside_native_keys;
    std::size_t ak_hits = 0;
    std::size_t outside_native_states = 0;
    std::size_t new_outside_native_keys = 0;
    std::size_t expanded = 0;
    std::uint64_t emissions = 0;
};

struct Valley {
    std::array<LevelResult, 3> levels;
    StateSet seen, keys, outside_native_keys, ak_keys;
    std::string_view status = "exhausted_radius_2";
    int partial_depth = -1;
    State partial_from;
    std::uint64_t partial_emissions = 0;
    int match_depth = -1;
    State match_state;
    std::size_t match_ak_index = no_parent;
    double elapsed = 0;
};

Valley search_valley(const PortalReturn& paths, const Search& native, const Search& ak) {
    const auto start = Clock::now();
    const auto deadline = start + traversal_limit;
    Valley valley;
    valley.seen.reserve(discovery_cap);
    const auto compare = [&](int depth, const State& p, const State& key) {
        auto& level = valley.levels[depth];
        level.keys.insert(key);
        valley.keys.insert(key);
        if (native.keys.count(key) == 0) {
            ++level.outside_native_states;
            level.outside_native_keys.insert(key);
            level.new_outside_native_keys += valley.outside_native_keys.insert(key).second;
        }
        const auto match = ak.keys.find(key);
        if (match != ak.keys.end()) {
            ++level.ak_hits;
            valley.ak_keys.insert(key);
            if (valley.match_depth == -1) {
                valley.match_depth = depth;
                valley.match_state = p;
                valley.match_ak_index = match->second;
            }
        }
    };
    StateSet return_keys;
    for (const auto& [p, edge] : paths.returned) {
        const State key = orbit_key(p).words;
        return_keys.insert(key);
        if (native.keys.count(key)) continue;
        valley.levels[0].states.emplace(p, edge);
        valley.seen.insert(p);
        compare(0, p, key);
    }
    if (return_keys.size() != 535 || set_digest(return_keys) != 0xa9c782a6b7a0a652ULL ||
        valley.seen.size() != 56 || valley.keys.size() != 56) {
        throw std::logic_error("E30 return keys or E31 seed frontier mismatch");
    }
    SignedRotations rotations;
    for (int depth = 0; depth < 2; ++depth) {
        auto& level = valley.levels[depth];
        for (const auto& entry : level.states) {
            const State& from = entry.first;
            valley.partial_depth = depth;
            valley.partial_from = from;
            valley.partial_emissions = 0;
            if (Clock::now() >= deadline) {
                valley.status = "seconds_cap";
                break;
            }
            const bool complete = products(from, low_height, rotations,
                [&](State to, std::size_t i, const Word& r, const Word& s, const Word& g,
                    const Word& p) {
                    if (Clock::now() >= deadline) {
                        valley.status = "seconds_cap";
                        return false;
                    }
                    ++level.emissions;
                    ++valley.partial_emissions;
                    if (!valley.seen.insert(to).second) return true;
                    compare(depth + 1, to, orbit_key(to).words);
                    valley.levels[depth + 1].states.emplace(to, Edge{from, to, i, r, s, g, p});
                    if (valley.seen.size() < discovery_cap) return true;
                    valley.status = "discovery_cap";
                    return false;
                });
            if (!complete) break;
            ++level.expanded;
        }
        if (valley.status != "exhausted_radius_2") break;
        valley.partial_depth = -1;
    }
    valley.elapsed = std::chrono::duration<double>(Clock::now() - start).count();
    return valley;
}

void print_edge(const Edge& edge) {
    std::cout << "{\"from\": ";
    print_state(edge.from);
    std::cout << ", \"to\": ";
    print_state(edge.to);
    std::cout << ", \"unchanged_index\": " << edge.fixed << ", \"R\": \"" << edge.r
              << "\", \"S\": \"" << edge.s << "\", \"bridge\": \"" << edge.bridge
              << "\", \"cyclic_product\": \"" << edge.product << "\"}";
}

void print_path(const PortalReturn& paths, const Valley& valley, int depth, State state) {
    std::vector<const Edge*> route;
    for (; depth >= 0; --depth) {
        const auto& edge = valley.levels[depth].states.at(state);
        route.push_back(&edge);
        state = edge.from;
    }
    route.push_back(&paths.first.at(state));
    std::cout << '[';
    for (auto it = route.rbegin(); it != route.rend(); ++it) {
        if (it != route.rbegin()) std::cout << ", ";
        print_edge(**it);
    }
    std::cout << ']';
}

void print_component(const Search& search) {
    std::cout << "{\"height\": " << search.height << ", \"keys\": " << search.keys.size()
              << ", \"key_fnv1a64\": ";
    print_hex(digest(search.states, true));
    std::cout << '}';
}

void print_match(const PortalReturn& paths, const Valley& valley, const Search& ak) {
    if (valley.match_depth == -1) {
        std::cout << "null";
        return;
    }
    const State& a = valley.match_state;
    const State& b = ak.states.at(valley.match_ak_index).words;
    const Key key_a = orbit_key(a);
    const Key key_b = orbit_key(b);
    if (key_a.words != key_b.words) throw std::logic_error("wrong meeting");
    const State oriented_a = orient(a, key_a.orientation);
    const State oriented_b = orient(b, key_b.orientation);
    const State matrix_rows = substitute(lift(inverse_matrix(exponent_matrix(oriented_a))),
                                         oriented_b);
    State inverse_basis;
    const State basis = lift(exponent_matrix(matrix_rows), &inverse_basis);
    if (ordered_rotations(substitute(oriented_a, basis)) != ordered_rotations(oriented_b)) {
        throw std::logic_error("meeting basis mismatch");
    }
    std::cout << "{\"key\": ";
    print_state(key_a.words);
    std::cout << ", \"native_products\": ";
    print_path(paths, valley, valley.match_depth, a);
    std::cout << ", \"ak_route\": ";
    print_route(ak, native_target, valley.match_ak_index);
    std::cout << ", \"basis\": ";
    print_state(basis);
    std::cout << ", \"inverse_basis\": ";
    print_state(inverse_basis);
    std::cout << ", \"oriented_native\": ";
    print_state(oriented_a);
    std::cout << ", \"oriented_ak\": ";
    print_state(oriented_b);
    std::cout << '}';
}

void print_result(const PortalReturn& paths, const Valley& valley,
                  const Search& native, const Search& ak) {
    std::cout << "{\n\"task\": \"SP4-CERT-E31\",\n\"input_revision\": \"7088ed5d4a402e6cf0147008546d658dbb0c2367\","
              << "\n\"native_input\": ";
    print_state(source);
    std::cout << ",\n\"ak_input\": ";
    print_state(native_target);
    std::cout << ",\n\"portal_based\": ";
    print_state(portal);
    std::cout << ",\n\"portal_canonical\": ";
    print_state(canonical_state(portal));
    std::cout << ",\n\"bounds\": {\"portal_peak_min\": " << low_height + 1
              << ", \"portal_peak_max\": " << high_height << ", \"extension_height\": "
              << low_height << ", \"extension_radius\": 2, \"discovery_cap\": "
              << discovery_cap << ", \"seconds_cap\": " << traversal_limit.count() << "},"
              << "\n\"status\": \"" << valley.status << "\", \"elapsed_seconds\": " << valley.elapsed
              << ",\n\"e25_native\": ";
    print_component(native);
    std::cout << ", \"e25_ak\": ";
    print_component(ak);
    std::cout << ",\n\"root_representatives\": [";
    bool first = true;
    for (const auto& [p, edge] : valley.levels[0].states) {
        if (!first) std::cout << ", ";
        first = false;
        print_state(p);
    }
    std::cout << "],\n\"levels\": [";
    for (std::size_t depth = 0; depth < valley.levels.size(); ++depth) {
        const auto& level = valley.levels[depth];
        if (depth != 0) std::cout << ", ";
        std::cout << "{\"radius\": " << depth << ", \"states\": " << level.states.size()
                  << ", \"expanded\": " << level.expanded << ", \"emissions\": " << level.emissions
                  << ", \"state_fnv1a64\": ";
        print_hex(map_digest(level.states));
        std::cout << ", \"keys\": " << level.keys.size() << ", \"key_fnv1a64\": ";
        print_hex(set_digest(level.keys));
        std::cout << ", \"states_outside_native\": " << level.outside_native_states
                  << ", \"keys_outside_native\": " << level.outside_native_keys.size()
                  << ", \"new_keys_outside_native\": " << level.new_outside_native_keys
                  << ", \"ak_hit_states\": " << level.ak_hits << '}';
    }
    std::cout << "],\n\"total_states\": " << valley.seen.size() << ", \"total_distinct_keys\": "
              << valley.keys.size() << ", \"total_state_fnv1a64\": ";
    print_hex(set_digest(valley.seen));
    std::cout << ", \"total_key_fnv1a64\": ";
    print_hex(set_digest(valley.keys));
    std::cout << ", \"total_distinct_keys_outside_native\": " << valley.outside_native_keys.size()
              << ", \"outside_native_key_fnv1a64\": ";
    print_hex(set_digest(valley.outside_native_keys));
    std::cout << ", \"total_ak_hit_keys\": " << valley.ak_keys.size() << ",\n\"partial_expansion\": ";
    if (valley.partial_depth == -1) {
        std::cout << "null";
    } else {
        std::cout << "{\"radius\": " << valley.partial_depth << ", \"from\": ";
        print_state(valley.partial_from);
        std::cout << ", \"emissions_consumed\": " << valley.partial_emissions << '}';
    }
    std::cout << ",\n\"outside_native_witness\": ";
    bool witnessed = false;
    for (int radius = 2; radius >= 0 && !witnessed; --radius) {
        for (const auto& [p, unused] : valley.levels[radius].states) {
            const State key = orbit_key(p).words;
            if (native.keys.count(key) != 0) continue;
            bool earlier = false;
            for (int previous = 0; previous < radius; ++previous) {
                earlier |= valley.levels[previous].keys.count(key) != 0;
            }
            if (earlier) continue;
            std::cout << "{\"radius\": " << radius << ", \"key\": ";
            print_state(key);
            std::cout << ", \"products\": ";
            print_path(paths, valley, radius, p);
            std::cout << '}';
            witnessed = true;
            break;
        }
    }
    if (!witnessed) throw std::logic_error("no E31 witness despite 56 outside roots");
    std::cout << ",\n\"ak_meeting\": ";
    print_match(paths, valley, ak);
    std::cout << "\n}\n";
}
}  // namespace

int main() {
    check_regression();
    check_orbit_regression();
    auto right = std::async(std::launch::async, [] {
        return rebuild(native_target, 24, 157'146, 0xa09c4a8af4b799f9ULL, 0xaf5fb8d203f96ec9ULL);
    });
    auto left = std::async(std::launch::async, [] {
        return rebuild(source, 26, 226'549, 0x8141bd0318761c5dULL, 0x7b8c40304caabca6ULL);
    });
    const PortalReturn paths = rebuild_portal();
    std::cerr << "E30 portal excursion reconstructed\n";
    const Search ak = right.get();
    const Search native = left.get();
    std::cerr << "E25 AK and native components reconstructed\n";
    const Valley valley = search_valley(paths, native, ak);
    print_result(paths, valley, native, ak);
}
