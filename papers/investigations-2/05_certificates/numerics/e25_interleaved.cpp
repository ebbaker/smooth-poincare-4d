// CERT-E25 driver, appended to the frozen E19 declarations.
#include <charconv>
#include <unordered_set>

namespace {
const std::array<State, 4> twists{State{"xy", "y"}, State{"xY", "y"},
                                  State{"x", "yx"}, State{"x", "yX"}};
const State k3_seed{"XyyyxYYYY", "XYxxY"};
using StateSet = std::unordered_set<State, StateHash>;
constexpr std::size_t cache_cap = 300'000;

std::size_t length(const State& pair) {
    return pair[0].size() + pair[1].size();
}

const std::array<State, 8>& signed_bases() {
    static const auto bases = [] {
        std::array<State, 8> result;
        for (std::size_t first = 0; first < 2; ++first) {
            for (unsigned signs = 0; signs < 4; ++signs) {
                result[first * 4 + signs] = orient(identity_basis, {first, signs});
            }
        }
        return result;
    }();
    return bases;
}

struct Representative {
    State words;
    std::size_t signed_basis = 0;
};

Representative signed_reduce(const State& canonical) {
    Representative best{canonical, 0};
    const auto& bases = signed_bases();
    for (std::size_t id = 1; id < bases.size(); ++id) {
        const State image = substitute(canonical, bases[id]);
        State candidate = ordered_pair(canonical_word(image[0]), canonical_word(image[1]));
        if (candidate < best.words) best = {std::move(candidate), id};
    }
    return best;
}

struct NielsenStep {
    std::size_t twist;
    std::size_t signed_basis;
    State words;
};

struct PlateauNode {
    State words;
    std::size_t parent;
    std::size_t twist;
    std::size_t signed_basis;
};

struct Plateau {
    std::vector<PlateauNode> nodes;
    std::size_t exit = no_parent;
    std::size_t least = 0;
};

// Equal-height twists are reversible on the signed quotient.  With
// allow_descent, the first strictly shorter candidate ends this plateau BFS.
Plateau plateau(const State& start, bool allow_descent) {
    Plateau result;
    result.nodes.push_back({start, no_parent, 0, 0});
    const std::size_t height = length(start);
    StateSet seen{start};
    for (std::size_t index = 0; index < result.nodes.size(); ++index) {
        const State current = result.nodes[index].words;
        for (std::size_t move = 0; move < twists.size(); ++move) {
            const State raw = canonical_state(substitute(current, twists[move]));
            const std::size_t next_height = length(raw);
            if (next_height > height) continue;
            if (next_height < height && !allow_descent) {
                throw std::logic_error("expansion reached a reducing twist at a retained minimum");
            }
            Representative next = signed_reduce(raw);
            if (next_height < height) {
                result.exit = result.nodes.size();
                result.nodes.push_back({std::move(next.words), index, move, next.signed_basis});
                return result;
            }
            if (!seen.insert(next.words).second) continue;
            if (next.words < result.nodes[result.least].words) result.least = result.nodes.size();
            result.nodes.push_back({std::move(next.words), index, move, next.signed_basis});
        }
    }
    return result;
}

void trace_plateau(const Plateau& level, std::size_t id, std::vector<NielsenStep>& path) {
    std::vector<NielsenStep> reversed;
    while (level.nodes[id].parent != no_parent) {
        const auto& node = level.nodes[id];
        reversed.push_back({node.twist, node.signed_basis, node.words});
        id = node.parent;
    }
    path.insert(path.end(), reversed.rbegin(), reversed.rend());
}

struct Reduction {
    State words;
    std::size_t first_signed_basis;
    std::vector<NielsenStep> path;
};

Reduction reduce(const State& raw, bool trace = false) {
    Representative start = signed_reduce(raw);
    Reduction result{std::move(start.words), start.signed_basis, {}};
    for (;;) {
        const Plateau level = plateau(result.words, true);
        const bool finished = level.exit == no_parent;
        const std::size_t id = finished ? level.least : level.exit;
        if (trace) trace_plateau(level, id, result.path);
        result.words = level.nodes[id].words;
        if (finished) return result;
    }
}

struct Discovery {
    State words;
    State key;
    std::size_t parent;
    std::size_t depth;
    State exit;
    std::size_t unchanged;
    Word r;
    Word s;
    Word bridge;
    Word product;
};

struct Search {
    Search(int peak, std::size_t state_limit) : height(peak), cap(state_limit) {}
    int height;
    std::size_t cap;
    std::vector<Discovery> states;
    std::unordered_map<State, std::size_t, StateHash> keys;
    std::size_t expanded = 0;
    std::size_t exits = 0;
    std::uint64_t emissions = 0;
    std::uint64_t within_exit_raw = 0;
    std::uint64_t uncached_reductions = 0;
    std::size_t shared_keys = 0;
    std::size_t first_outside_baseline = no_parent;
    std::size_t first_interleaved = no_parent;
    std::size_t first_plateau_exit = no_parent;
    std::size_t deepest = 0;
    std::size_t max_exit_plateau = 0;
    std::size_t max_raw_height = 0;
    std::size_t max_reached_height = 0;
    std::array<std::size_t, 2> meeting{no_parent, no_parent};
    std::string_view status = "exhausted";
    double elapsed = 0;
};

StateSet prior_target_keys(Clock::time_point deadline) {
    StateSet keys;
    const auto visit = [&](const State& pair, std::size_t) {
        keys.insert(orbit_key(pair).words);
        return false;
    };
    const Level a = explore(native_target, 18, 10'000, deadline, visit);
    const std::size_t ak_key_count = keys.size();
    const Level b = explore(k3_seed, 18, 15'000, deadline, visit);
    if (a.status != "exhausted" || b.status != "exhausted" || a.vertices.size() != 2128 ||
        b.vertices.size() != 292 || ak_key_count != 299 || keys.size() != 407 ||
        state_digest(a.vertices) != 0xd4bd4ad5b270117cULL ||
        state_digest(b.vertices) != 0x7f0d09dc526fbd77ULL) {
        throw std::logic_error("E19/E23 benchmark union did not reproduce");
    }
    return keys;
}

void walk(Search& search, const State& input, const StateSet& baseline,
          const Search* other, Clock::time_point deadline, std::uint64_t emission_cap) {
    const auto started = Clock::now();
    search.states.reserve(search.cap);
    search.keys.reserve(search.cap);
    std::unordered_map<State, std::size_t, StateHash> seen;
    seen.reserve(search.cap);
    SignedRotations rotations;
    std::unordered_map<State, State, StateHash> reductions;
    reductions.reserve(cache_cap);
    const auto add = [&](Discovery discovery) {
        const std::size_t id = search.states.size();
        discovery.key = orbit_key(discovery.words).words;
        const auto& key = discovery.key;
        const bool new_key = search.keys.emplace(key, id).second;
        if (new_key && baseline.find(key) != baseline.end()) {
            ++search.shared_keys;
        } else if (baseline.find(key) == baseline.end() && search.first_outside_baseline == no_parent) {
            search.first_outside_baseline = id;
        }
        if (id == 0 || discovery.depth > search.states[search.deepest].depth) search.deepest = id;
        search.max_reached_height = std::max(search.max_reached_height, length(discovery.words));
        if (other) {
            const auto match = other->keys.find(key);
            if (match != other->keys.end()) {
                search.meeting = {id, match->second};
                search.status = "orbit_hit";
            }
        }
        search.states.push_back(std::move(discovery));
        if (search.status == "orbit_hit") return false;
        if (search.states.size() == search.cap) {
            search.status = "state_cap";
            return false;
        }
        return true;
    };
    const State start = reduce(canonical_state(input)).words;
    if (length(start) > static_cast<std::size_t>(search.height)) {
        throw std::logic_error("height cap excludes the root");
    }
    seen.emplace(start, 0);
    bool proceed = add({start, {}, no_parent, 0, {}, 0, {}, {}, {}, {}});
    for (std::size_t index = 0; proceed && index < search.states.size(); ++index) {
        if (Clock::now() >= deadline) {
            search.status = "seconds_cap";
            break;
        }
        const Discovery& current = search.states[index];
        const State from = current.words;
        const Plateau equal = plateau(from, false);
        search.max_exit_plateau = std::max(search.max_exit_plateau, equal.nodes.size());
        for (const PlateauNode& node : equal.nodes) {
            ++search.exits;
            StateSet local;
            const auto emit = [&](std::size_t unchanged, const Word& r, const Word& s,
                                  const Word& bridge, const Word& product) {
                if (search.emissions == emission_cap) {
                    search.status = "emission_cap";
                    return false;
                }
                if (Clock::now() >= deadline) {
                    search.status = "seconds_cap";
                    return false;
                }
                ++search.emissions;
                if (product.empty()) throw std::logic_error("unimodular exponent matrix lost");
                State raw = ordered_pair(canonical_word(product), node.words[unchanged]);
                search.max_raw_height = std::max(search.max_raw_height, length(raw));
                if (!local.insert(raw).second) return true;
                ++search.within_exit_raw;
                if (reductions.size() == cache_cap) reductions.clear();
                auto [reduced, need_reduce] = reductions.try_emplace(raw);
                if (need_reduce) {
                    ++search.uncached_reductions;
                    reduced->second = reduce(raw).words;
                }
                const State& next = reduced->second;
                if (!seen.emplace(next, search.states.size()).second) return true;
                if (search.first_interleaved == no_parent && current.depth > 0 &&
                    current.exit[current.unchanged].size() + current.product.size() >
                        length(current.words)) {
                    search.first_interleaved = search.states.size();
                }
                if (search.first_plateau_exit == no_parent && node.words != current.words) {
                    search.first_plateau_exit = search.states.size();
                }
                return add({next, {}, index, current.depth + 1, node.words, unchanged,
                            r, s, bridge, product});
            };
            if (!neighbors(node.words, search.height, true, rotations, emit)) {
                proceed = false;
                break;
            }
        }
        if (proceed) ++search.expanded;
    }
    search.elapsed = std::chrono::duration<double>(Clock::now() - started).count();
}

void print_nielsen(const std::vector<NielsenStep>& path) {
    std::cout << '[';
    bool first = true;
    for (const auto& step : path) {
        if (!first) std::cout << ", ";
        first = false;
        std::cout << "{\"twist\": " << step.twist << ", \"signed_basis\": " << step.signed_basis
                  << ", \"to\": ";
        print_state(step.words);
        std::cout << '}';
    }
    std::cout << ']';
}

void print_reduction(const Reduction& reduction) {
    std::cout << "{\"initial_signed_basis\": " << reduction.first_signed_basis << ", \"steps\": ";
    print_nielsen(reduction.path);
    std::cout << ", \"to\": ";
    print_state(reduction.words);
    std::cout << '}';
}

void print_route(const Search& search, const State& input, std::size_t index) {
    if (index == no_parent) {
        std::cout << "null";
        return;
    }
    const auto& endpoint = search.states.at(index);
    std::cout << "{\"index\": " << index << ", \"key\": ";
    print_state(endpoint.key);
    std::cout << ", \"root_reduction\": ";
    print_reduction(reduce(canonical_state(input), true));
    std::vector<std::size_t> path;
    for (std::size_t id = index; search.states[id].parent != no_parent; id = search.states[id].parent) {
        path.push_back(id);
    }
    std::reverse(path.begin(), path.end());
    std::cout << ", \"products\": [";
    bool first = true;
    for (const auto id : path) {
        if (!first) std::cout << ", ";
        first = false;
        const auto& step = search.states[id];
        const auto& parent = search.states[step.parent];
        const Plateau equal = plateau(parent.words, false);
        const auto found = std::find_if(equal.nodes.begin(), equal.nodes.end(),
            [&](const PlateauNode& node) { return node.words == step.exit; });
        if (found == equal.nodes.end()) throw std::logic_error("parent exit missing");
        std::vector<NielsenStep> nielsen;
        trace_plateau(equal, static_cast<std::size_t>(found - equal.nodes.begin()), nielsen);
        std::cout << "{\"exit_steps\": ";
        print_nielsen(nielsen);
        std::cout << ", \"exit\": ";
        print_state(step.exit);
        std::cout << ", \"unchanged_index\": " << step.unchanged << ", \"R\": \"" << step.r
                  << "\", \"S\": \"" << step.s << "\", \"bridge\": \"" << step.bridge
                  << "\", \"cyclic_product\": \"" << step.product << "\", \"reduction\": ";
        const State raw = ordered_pair(canonical_word(step.product), step.exit[step.unchanged]);
        const Reduction reduction = reduce(raw, true);
        if (reduction.words != step.words) throw std::logic_error("unstable reduction");
        print_reduction(reduction);
        std::cout << '}';
    }
    std::cout << "]}";
}

using Labels = std::array<unsigned, 2>;

void transport(Labels& labels, State& current, const State& basis) {
    const State image = substitute(current, basis);
    const Word left = canonical_word(cyclic_reduce(image[0]));
    const Word right = canonical_word(cyclic_reduce(image[1]));
    if (right < left) std::swap(labels[0], labels[1]);
    current = ordered_pair(left, right);
}

void transport_steps(Labels& labels, State& current, const std::vector<NielsenStep>& steps) {
    for (const auto& step : steps) {
        transport(labels, current, twists[step.twist]);
        transport(labels, current, signed_bases()[step.signed_basis]);
        if (current != step.words) throw std::logic_error("label transport failed");
    }
}

std::size_t first_interleaved_both(const Search& search, const State& input) {
    State root = canonical_state(input);
    const Reduction root_reduction = reduce(root, true);
    Labels root_labels{0, 1};
    transport(root_labels, root, signed_bases()[root_reduction.first_signed_basis]);
    transport_steps(root_labels, root, root_reduction.path);
    struct Ancestors {
        Labels labels;
        unsigned changed = 0;
        bool strict_between_products = false;
        bool descent_after_product = false;
    };
    std::vector<Ancestors> ancestry{{root_labels}};
    for (std::size_t i = 1; i < search.states.size(); ++i) {
        const auto& step = search.states[i];
        Ancestors labels = ancestry.at(step.parent);
        labels.strict_between_products |= labels.descent_after_product;
        State current = search.states[step.parent].words;
        if (current != step.exit) {
            const Plateau equal = plateau(current, false);
            const auto found = std::find_if(equal.nodes.begin(), equal.nodes.end(),
                [&](const PlateauNode& node) { return node.words == step.exit; });
            if (found == equal.nodes.end()) throw std::logic_error("label exit missing");
            std::vector<NielsenStep> moves;
            trace_plateau(equal, static_cast<std::size_t>(found - equal.nodes.begin()), moves);
            transport_steps(labels.labels, current, moves);
        }
        const std::size_t changed = 1 - step.unchanged;
        labels.changed |= 1u << labels.labels[changed];
        if (labels.changed == 3 && labels.strict_between_products) return i;
        current[changed] = canonical_word(step.product);
        if (current[1] < current[0]) {
            std::swap(labels.labels[0], labels.labels[1]);
            std::swap(current[0], current[1]);
        }
        labels.descent_after_product = length(current) > length(step.words);
        const Reduction reduction = reduce(current, true);
        transport(labels.labels, current, signed_bases()[reduction.first_signed_basis]);
        transport_steps(labels.labels, current, reduction.path);
        ancestry.push_back(labels);
    }
    return no_parent;
}

std::uint64_t digest(const std::vector<Discovery>& states, bool keys) {
    std::vector<Vertex> rows;
    rows.reserve(states.size());
    StateSet seen;
    for (const auto& state : states) {
        if (keys && !seen.insert(state.key).second) continue;
        rows.push_back({keys ? state.key : state.words, no_parent, 0, {}, {}, {}, {}});
    }
    return state_digest(rows);
}

void print_hex(std::uint64_t value) {
    std::cout << '"' << std::hex << std::setw(16) << std::setfill('0') << value
              << std::dec << std::setfill(' ') << '"';
}

void print_search(const Search& search, const State& input) {
    std::cout << "{\"height\": " << search.height << ", \"status\": \"" << search.status
              << "\", \"cap\": " << search.cap << ", \"discovered\": " << search.states.size()
              << ", \"expanded\": " << search.expanded
              << ", \"frontier\": " << search.states.size() - search.expanded
              << ", \"exit_attempts\": " << search.exits << ", \"emissions\": " << search.emissions
              << ", \"unique_raw_per_exit_summed\": " << search.within_exit_raw
              << ", \"uncached_reductions\": " << search.uncached_reductions
              << ", \"distinct_exact_keys\": " << search.keys.size()
              << ", \"keys_in_baseline\": " << search.shared_keys
              << ", \"keys_outside_baseline\": " << search.keys.size() - search.shared_keys
              << ", \"max_exit_plateau\": " << search.max_exit_plateau
              << ", \"max_emitted_raw_height\": " << search.max_raw_height
              << ", \"max_discovered_height\": " << search.max_reached_height
              << ", \"max_product_depth\": " << search.states[search.deepest].depth
              << ", \"representative_fnv1a64\": ";
    print_hex(digest(search.states, false));
    std::cout << ", \"key_fnv1a64\": ";
    print_hex(digest(search.states, true));
    std::cout << ", \"elapsed_seconds\": " << search.elapsed
              << ",\n    \"first_outside_baseline\": ";
    print_route(search, input, search.first_outside_baseline);
    std::cout << ",\n    \"first_interleaved\": ";
    print_route(search, input, search.first_interleaved);
    std::cout << ",\n    \"first_interleaved_both\": ";
    print_route(search, input, first_interleaved_both(search, input));
    std::cout << ",\n    \"first_plateau_exit\": ";
    print_route(search, input, search.first_plateau_exit);
    std::cout << ",\n    \"first_at_max_depth\": ";
    print_route(search, input, search.deepest);
    std::cout << '}';
}

void print_meeting(const Search& native, const Search& target) {
    std::cout << "  \"meeting\": ";
    if (native.meeting[0] == no_parent) {
        std::cout << "null\n";
        return;
    }
    const State& a = native.states[native.meeting[0]].words;
    const State& b = target.states[native.meeting[1]].words;
    const Key key_a = orbit_key(a);
    const Key key_b = orbit_key(b);
    if (key_a.words != key_b.words) throw std::logic_error("wrong meeting");
    const State oriented_a = orient(a, key_a.orientation);
    const State oriented_b = orient(b, key_b.orientation);
    State inverse_basis;
    const State basis = lift(exponent_matrix(substitute(lift(inverse_matrix(exponent_matrix(oriented_a))),
                                                        oriented_b)), &inverse_basis);
    if (ordered_rotations(substitute(oriented_a, basis)) != ordered_rotations(oriented_b)) {
        throw std::logic_error("meeting basis mismatch");
    }
    std::cout << "{\"native_route\": ";
    print_route(native, source, native.meeting[0]);
    std::cout << ", \"ak_route\": ";
    print_route(target, native_target, native.meeting[1]);
    std::cout << ", \"basis\": ";
    print_state(basis);
    std::cout << ", \"inverse_basis\": ";
    print_state(inverse_basis);
    std::cout << ", \"oriented_native\": ";
    print_state(oriented_a);
    std::cout << ", \"oriented_ak\": ";
    print_state(oriented_b);
    std::cout << "}\n";
}

template <class Integer>
Integer number(const char* arg, Integer min_value, Integer max_value) {
    const std::string_view view(arg);
    Integer value = 0;
    const auto [ptr, error] = std::from_chars(view.data(), view.data() + view.size(), value);
    if (error != std::errc{} || ptr != view.data() + view.size() ||
        value < min_value || value > max_value) {
        throw std::invalid_argument("parameter outside declared bound");
    }
    return value;
}
}  // namespace

int main(int argc, char** argv) {
    check_regression();
    check_orbit_regression();
    if (argc != 7) {
        std::cerr << "usage: e25_interleaved NATIVE_HEIGHT AK_HEIGHT NATIVE_STATES AK_STATES "
                     "EMISSIONS_PER_SIDE SECONDS_PER_SIDE\n";
        return 2;
    }
    Search native(number(argv[1], 14, 30), number<std::size_t>(argv[3], 1, 250'000));
    Search target(number(argv[2], 13, 30), number<std::size_t>(argv[4], 1, 250'000));
    const auto emission_cap = number<std::uint64_t>(argv[5], 1, 50'000'000);
    const auto seconds_side = std::chrono::seconds(number(argv[6], 1, 175));
    const auto absolute_deadline = Clock::now() + std::chrono::seconds(355);
    const auto deadline = [&] { return std::min(absolute_deadline, Clock::now() + seconds_side); };
    const StateSet baseline = prior_target_keys(deadline());
    std::cerr << "baseline reproduced\n";
    walk(target, native_target, baseline, nullptr, deadline(), emission_cap);
    std::cerr << "AK " << target.status << " discoveries " << target.states.size()
              << " emissions " << target.emissions << '\n';
    walk(native, source, baseline, &target, deadline(), emission_cap);
    std::cerr << "native " << native.status << " discoveries " << native.states.size()
              << " emissions " << native.emissions << '\n';
    std::cout << "{\n  \"task\": \"SP4-CERT-E25\",\n  \"input_revision\": \"7088ed5\",\n  \"native_input\": ";
    print_state(source);
    std::cout << ",\n  \"ak_input\": ";
    print_state(native_target);
    std::cout << ",\n  \"baseline_keys\": " << baseline.size()
              << ",\n  \"emission_cap_per_side\": " << emission_cap
              << ",\n  \"seconds_cap_per_side\": " << seconds_side.count()
              << ",\n  \"seconds_cap_traversal\": 355"
              << ",\n  \"native\": ";
    print_search(native, source);
    std::cout << ",\n  \"ak\": ";
    print_search(target, native_target);
    std::cout << ",\n";
    print_meeting(native, target);
    std::cout << "}\n";
}
