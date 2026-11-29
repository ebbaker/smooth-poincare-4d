// SP4-CERT-E26: two-product P1 ball, two target prefixes, held-word joins.
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main frozen_e16_main
#include "e16_n2_height.cpp"
#undef main
#pragma GCC diagnostic pop

#include <map>
#include <optional>

namespace {
constexpr int native_height = 26;
constexpr int native_radius = 2;
constexpr std::size_t state_limit = 100'000;
constexpr int seconds_limit = 360;
const State k3 = {"XyyyxYYYY", "XYxxY"};

struct Search {
    Level level;
    std::vector<int> depths;
};

Search explore(const State& root, int height, std::optional<int> radius = {},
               const Word& held = {}, const State& goal = {}) {
    Search search{Level{height, {}}, {0}};
    auto& level = search.level;
    level.vertices.reserve(state_limit);
    search.depths.reserve(state_limit);
    std::unordered_map<State, std::size_t, StateHash> visited;
    visited.reserve(state_limit);
    SignedRotations rotations;
    const auto begin = Clock::now();
    const auto deadline = begin + std::chrono::seconds(seconds_limit);
    const State start = canonical_state(root);
    level.vertices.push_back({start, no_parent, 0, {}, {}, {}, {}});
    visited.emplace(start, 0);
    if (start == goal) level.status = "goal";
    for (std::size_t index = 0; index < level.vertices.size() && level.status != "goal";
         ++index) {
        if (radius && search.depths[index] == *radius) {
            level.status = "radius_exhausted";
            break;
        }
        if (Clock::now() >= deadline) {
            level.status = "seconds_cap";
            break;
        }
        const State& from = level.vertices[index].state;
        const auto emit = [&](std::size_t unchanged, const Word& r, const Word& s,
                              const Word& connector, const Word& product) {
            if (Clock::now() >= deadline) {
                level.status = "seconds_cap";
                return false;
            }
            if (!held.empty() && from[unchanged] != held) return true;
            ++level.emissions;
            if (product.empty()) throw std::logic_error("empty product at unimodular state");
            const State next = ordered_pair(canonical_word(product), from[unchanged]);
            const std::size_t id = level.vertices.size();
            if (!visited.emplace(next, id).second) return true;
            level.vertices.push_back({next, index, unchanged, r, s, connector, product});
            search.depths.push_back(search.depths[index] + 1);
            if (next == goal) {
                level.status = "goal";
                return false;
            }
            if (level.vertices.size() == state_limit) {
                level.status = "state_cap";
                return false;
            }
            return true;
        };
        if (!neighbors(from, height, true, rotations, emit)) break;
        ++level.expanded;
    }
    level.elapsed_seconds = std::chrono::duration<double>(Clock::now() - begin).count();
    return search;
}

void print_path(const Search& search, std::size_t endpoint) {
    const auto& vertices = search.level.vertices;
    std::vector<std::size_t> path;
    for (std::size_t i = endpoint; vertices[i].parent != no_parent; i = vertices[i].parent) {
        path.push_back(i);
    }
    std::reverse(path.begin(), path.end());
    std::cout << '[';
    for (std::size_t i = 0; i < path.size(); ++i) {
        const Vertex& v = vertices[path[i]];
        if (i > 0) std::cout << ',';
        std::cout << "{\"from\":";
        print_state(vertices[v.parent].state);
        std::cout << ",\"unchanged_index\":" << v.unchanged << ",\"R\":\"" << v.r
                  << "\",\"S\":\"" << v.s << "\",\"g\":\"" << v.connector
                  << "\",\"cyclic_product\":\"" << v.cyclic_product << "\",\"to\":";
        print_state(v.state);
        std::cout << '}';
    }
    std::cout << ']';
}

void print_vertex(const Search& search, std::size_t i) {
    std::cout << "{\"index\":" << i << ",\"state\":";
    print_state(search.level.vertices[i].state);
    std::cout << ",\"path\":";
    print_path(search, i);
    std::cout << '}';
}

void compare(const State& target_root, int height) {
    const Search native = explore(source, native_height, native_radius);
    std::map<Word, std::vector<std::size_t>> held_index;
    std::array<std::size_t, native_radius + 1> native_depths{};
    for (std::size_t i = 0; i < native.level.vertices.size(); ++i) {
        const State& state = native.level.vertices[i].state;
        for (const Word& held : state) held_index[held].push_back(i);
        ++native_depths.at(native.depths[i]);
    }
    const Search target = explore(target_root, height);
    std::cout << "{\"native_root\":";
    print_state(source);
    std::cout << ",\"target_root\":";
    print_state(target_root);
    std::cout << ",\"state_limit\":" << state_limit << ",\"seconds_limit_each\":"
              << seconds_limit << ",\"native_radius\":" << native_radius << ",\"native_search\":";
    print_level(native.level);
    std::cout << ",\"native_depth_counts\":[" << native_depths[0] << ',' << native_depths[1]
              << ',' << native_depths[2] << "],\"native_held_count\":" << held_index.size()
              << ",\"target_search\":";
    print_level(target.level);
    std::cout << ",\"matches\":[\n";
    bool first = true;
    for (std::size_t i = 0; i < target.level.vertices.size(); ++i) {
        for (const Word& held : target.level.vertices[i].state) {
            const auto found = held_index.find(held);
            if (found == held_index.end()) continue;
            for (const auto j : found->second) {
                if (!first) std::cout << ",\n";
                first = false;
                std::cout << "{\"held\":\"" << held << "\",\"native\":";
                print_vertex(native, j);
                std::cout << ",\"target\":";
                print_vertex(target, i);
                std::cout << '}';
            }
        }
    }
    std::cout << "\n]}\n";
}
}  // namespace

int main(int argc, char** argv) {
    check_regression();
    if (argc == 3 && (std::string_view(argv[1]) == "ak" || std::string_view(argv[1]) == "k3")) {
        compare(std::string_view(argv[1]) == "ak" ? native_target : k3, std::stoi(argv[2]));
        return 0;
    }
    if (argc == 6 && std::string_view(argv[1]) == "held") {
        const Word held = argv[3];
        const State goal = canonical_state({held, argv[5]});
        const Search result = explore({held, argv[4]}, std::stoi(argv[2]), {}, held, goal);
        std::cout << "{\"search\":";
        print_level(result.level);
        std::cout << ",\"path\":";
        if (result.level.status == "goal") print_path(result, result.level.vertices.size() - 1);
        else std::cout << "null";
        std::cout << "}\n";
        return 0;
    }
    std::cerr << "usage: e26_held_join (ak|k3) HEIGHT | held HEIGHT HELD NATIVE_PARTNER TARGET_PARTNER\n";
    return 2;
}
