// CERT-E16: bounded search in the rank-two conjugacy-class product graph.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iomanip>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <string_view>
#include <unordered_map>
#include <utility>
#include <vector>

namespace {
using Word = std::string;
using State = std::array<Word, 2>;
using Clock = std::chrono::steady_clock;
constexpr std::string_view letters = "xXyY";
constexpr std::size_t state_cap = 100'000;
constexpr int seconds_cap = 200;
constexpr std::array heights = {18, 20, 22, 24, 26, 28};
constexpr std::size_t no_parent = std::numeric_limits<std::size_t>::max();
const State source = {"XyyxYYY", "YxxyXXX"};
const State native_target = {"xyxYXY", "xxxYYYY"};

char inverse_letter(char letter) {
    return static_cast<char>(letter ^ 32);  // Toggle case in the ASCII alphabet above.
}

Word inverse(const Word& word) {
    Word result(word.rbegin(), word.rend());
    for (char& letter : result) letter = inverse_letter(letter);
    return result;
}

Word cyclic_reduce(const Word& word) {
    Word stack;
    stack.reserve(word.size());
    for (char letter : word) {
        if (!stack.empty() && stack.back() == inverse_letter(letter)) stack.pop_back();
        else stack.push_back(letter);
    }
    std::size_t first = 0;
    std::size_t last = stack.size();
    while (first < last && stack[first] == inverse_letter(stack[last - 1])) {
        ++first;
        --last;
    }
    return stack.substr(first, last - first);
}

// Booth's linear-time least rotation, with ASCII lexical order.
Word least_rotation(const Word& word) {
    if (word.empty()) return word;
    const std::size_t size = word.size();
    const Word doubled = word + word;
    std::size_t first = 0;
    std::size_t second = 1;
    std::size_t matched = 0;
    while (first < size && second < size && matched < size) {
        const char a = doubled[first + matched];
        const char b = doubled[second + matched];
        if (a == b) {
            ++matched;
            continue;
        }
        if (a > b) {
            first += matched + 1;
            if (first <= second) first = second + 1;
        } else {
            second += matched + 1;
            if (second <= first) second = first + 1;
        }
        matched = 0;
    }
    return doubled.substr(std::min(first, second), size);
}

Word canonical_word(const Word& cyclic_word) {
    return std::min(least_rotation(cyclic_word), least_rotation(inverse(cyclic_word)));
}

State ordered_pair(Word first, Word second) {
    if (second < first) std::swap(first, second);
    return {std::move(first), std::move(second)};
}

State canonical_state(const State& input) {
    return ordered_pair(
        canonical_word(cyclic_reduce(input[0])), canonical_word(cyclic_reduce(input[1])));
}

struct StateHash {
    std::size_t operator()(const State& state) const {
        const std::hash<Word> hash;
        return 31 * hash(state[0]) + hash(state[1]);
    }
};

class SignedRotations {
public:
    const std::vector<Word>& get(const Word& word) {
        auto [entry, inserted] = cache_.try_emplace(word);
        auto& rotations = entry->second;
        if (inserted) {
            for (const Word& signed_word : {word, inverse(word)}) {
                for (std::size_t i = 0; i < signed_word.size(); ++i) {
                    rotations.push_back(signed_word.substr(i) + signed_word.substr(0, i));
                }
            }
            std::sort(rotations.begin(), rotations.end());
            rotations.erase(std::unique(rotations.begin(), rotations.end()), rotations.end());
        }
        return rotations;
    }

private:
    std::unordered_map<Word, std::vector<Word>> cache_;
};

// Enumerate g in the disjoint-axis normal form R g S g^{-1}. The
// first and last junctions at each end exclude the axis directions.
template <typename Emit>
bool bridges(const Word& r, const Word& s, int limit, Word& g, const Emit& emit) {
    for (char letter : letters) {
        if (g.empty()) {
            if (letter == r.front() || letter == inverse_letter(r.back())) continue;
        } else if (letter == inverse_letter(g.back())) {
            continue;
        }
        g.push_back(letter);
        if (letter != inverse_letter(s.front()) && letter != s.back()) {
            if (!emit(g, r + g + s + inverse(g))) return false;
        }
        if (static_cast<int>(g.size()) < limit && !bridges(r, s, limit, g, emit)) return false;
        g.pop_back();
    }
    return true;
}

template <typename Emit>
bool neighbors(const State& from, int height, bool include_bridges, SignedRotations& rotations,
               const Emit& emit) {
    for (std::size_t unchanged = 0; unchanged < from.size(); ++unchanged) {
        const Word& fixed = from[unchanged];
        const Word& changed = from[1 - unchanged];
        const int bridge_limit = (height - static_cast<int>(changed.size() + 2 * fixed.size())) / 2;
        const auto& r_choices = rotations.get(changed);
        const auto& s_choices = rotations.get(fixed);
        for (const Word& r : r_choices) {
            for (const Word& s : s_choices) {
                const Word product = cyclic_reduce(r + s);
                if (static_cast<int>(product.size() + fixed.size()) <= height) {
                    if (!emit(unchanged, r, s, Word{}, product)) return false;
                }
                if (include_bridges && bridge_limit > 0) {
                    Word connector;
                    const auto emit_bridge = [&](const Word& g, const Word& bridge_product) {
                        return emit(unchanged, r, s, g, bridge_product);
                    };
                    if (!bridges(r, s, bridge_limit, connector, emit_bridge)) return false;
                }
            }
        }
    }
    return true;
}

struct Target {
    char x_image;
    char y_image;
    State words;
    State canonical;
};

std::vector<Target> target_orbit() {
    std::vector<Target> targets;
    for (char x_image : letters) {
        for (char y_image : letters) {
            if (y_image == x_image || y_image == inverse_letter(x_image)) continue;
            State words = native_target;
            for (Word& word : words) {
                for (char& letter : word) {
                    switch (letter) {
                        case 'x': letter = x_image; break;
                        case 'X': letter = inverse_letter(x_image); break;
                        case 'y': letter = y_image; break;
                        case 'Y': letter = inverse_letter(y_image); break;
                    }
                }
            }
            targets.push_back({x_image, y_image, words, canonical_state(words)});
        }
    }
    return targets;
}

struct Vertex {
    State state;
    std::size_t parent = no_parent;
    std::size_t unchanged = 0;
    Word r;
    Word s;
    Word connector;
    Word cyclic_product;
};

struct Level {
    int height;
    std::vector<Vertex> vertices;
    std::size_t expanded = 0;
    std::uint64_t emissions = 0;
    std::string_view status = "exhausted";
    double elapsed_seconds = 0.0;
};

bool target_hit(const State& state, const std::vector<Target>& targets) {
    return std::any_of(targets.begin(), targets.end(), [&](const Target& target) {
        return state == target.canonical;
    });
}

Level run_level(int height, const std::vector<Target>& targets, Clock::time_point deadline) {
    Level level{height, {}};
    level.vertices.reserve(state_cap);
    std::unordered_map<State, std::size_t, StateHash> visited;
    visited.reserve(state_cap);
    SignedRotations rotations;
    const State start = canonical_state(source);
    visited.emplace(start, 0);
    level.vertices.push_back({start, no_parent, 0, {}, {}, {}, {}});
    if (target_hit(start, targets)) {
        level.status = "target";
        return level;
    }
    for (std::size_t index = 0; index < level.vertices.size(); ++index) {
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
            ++level.emissions;
            if (product.empty()) throw std::logic_error("unimodular exponent matrix lost");
            const State next = ordered_pair(canonical_word(product), from[unchanged]);
            if (!visited.emplace(next, level.vertices.size()).second) return true;
            level.vertices.push_back({next, index, unchanged, r, s, connector, product});
            if (target_hit(next, targets)) {
                level.status = "target";
                return false;
            }
            if (level.vertices.size() == state_cap) {
                level.status = "state_cap";
                return false;
            }
            return true;
        };
        if (!neighbors(from, height, true, rotations, emit)) break;
        ++level.expanded;
    }
    return level;
}

bool emits(const State& from, const State& to, int height, bool include_bridges) {
    SignedRotations rotations;
    const auto emit = [&](std::size_t unchanged, const Word&, const Word&, const Word&,
                          const Word& product) {
        return ordered_pair(canonical_word(product), from[unchanged]) != to;
    };
    return !neighbors(from, height, include_bridges, rotations, emit);
}

void check_regression() {
    const State short_pair = canonical_state({"x", "y"});
    const State long_pair = canonical_state({"xyxYXY", "y"});
    if (cyclic_reduce("xyxYXYy") != "x" ||
        Word("x") + "yx" + "Y" + inverse("yx") != "xyxYXY" ||
        !emits(long_pair, short_pair, 7, false) ||
        emits(short_pair, long_pair, 7, false) ||
        emits(short_pair, long_pair, 6, true) ||
        !emits(short_pair, long_pair, 7, true)) {
        throw std::logic_error("reverse-edge regression failed");
    }
}

// Digest the ASCII-lex-sorted states, each as first,second followed by LF.
std::uint64_t state_digest(const std::vector<Vertex>& vertices) {
    std::vector<const State*> sorted;
    sorted.reserve(vertices.size());
    for (const auto& vertex : vertices) sorted.push_back(&vertex.state);
    std::sort(sorted.begin(), sorted.end(), [](const State* a, const State* b) { return *a < *b; });
    std::uint64_t digest = 14695981039346656037ULL;
    const auto mix = [&](char letter) {
        digest ^= static_cast<unsigned char>(letter);
        digest *= 1099511628211ULL;
    };
    for (const State* state : sorted) {
        for (char letter : (*state)[0]) mix(letter);
        mix(',');
        for (char letter : (*state)[1]) mix(letter);
        mix('\n');
    }
    return digest;
}

void print_state(const State& state) {
    std::cout << "[\"" << state[0] << "\", \"" << state[1] << "\"]";
}

void print_targets(const std::vector<Target>& targets) {
    std::cout << "  \"target_orbit\": [\n";
    for (std::size_t i = 0; i < targets.size(); ++i) {
        const Target& target = targets[i];
        std::cout << "    {\"x_image\": \"" << target.x_image
                  << "\", \"y_image\": \"" << target.y_image
                  << "\", \"native\": " << (target.x_image == 'x' && target.y_image == 'y' ? "true" : "false")
                  << ", \"words\": ";
        print_state(target.words);
        std::cout << ", \"canonical\": ";
        print_state(target.canonical);
        std::cout << "}" << (i + 1 == targets.size() ? "\n" : ",\n");
    }
    std::cout << "  ],\n";
}

void print_level(const Level& level) {
    std::cout << "    {\"height\": " << level.height << ", \"status\": \"" << level.status
              << "\", \"discovered\": " << level.vertices.size()
              << ", \"expanded\": " << level.expanded
              << ", \"frontier\": " << level.vertices.size() - level.expanded
              << ", \"emissions\": " << level.emissions
              << ", \"discovered_state_fnv1a64\": \""
              << std::hex << std::setw(16) << std::setfill('0') << state_digest(level.vertices)
              << std::dec << std::setfill(' ')
              << "\", \"elapsed_seconds_from_sweep_start\": " << level.elapsed_seconds << "}";
}

void print_witness(const Level& level, const std::vector<Target>& targets) {
    std::cout << "  \"witness\": ";
    if (level.status != "target") {
        std::cout << "null\n";
        return;
    }
    const auto& vertices = level.vertices;
    const State& endpoint = vertices.back().state;
    std::cout << "{\n    \"native_target\": "
              << (endpoint == canonical_state(native_target) ? "true" : "false")
              << ",\n    \"matching_signed_images\": [";
    bool first = true;
    for (const Target& target : targets) {
        if (endpoint == target.canonical) {
            if (!first) std::cout << ", ";
            std::cout << "[\"" << target.x_image << "\", \"" << target.y_image << "\"]";
            first = false;
        }
    }
    std::cout << "],\n    \"steps\": [\n";
    std::vector<std::size_t> path;
    for (std::size_t id = vertices.size() - 1; vertices[id].parent != no_parent;
         id = vertices[id].parent) {
        path.push_back(id);
    }
    std::reverse(path.begin(), path.end());
    for (std::size_t i = 0; i < path.size(); ++i) {
        const Vertex& vertex = vertices[path[i]];
        std::cout << "      {\"from\": ";
        print_state(vertices[vertex.parent].state);
        std::cout << ", \"unchanged_index\": " << vertex.unchanged
                  << ", \"R\": \"" << vertex.r
                  << "\", \"S\": \"" << vertex.s
                  << "\", \"g\": \"" << vertex.connector
                  << "\", \"cyclic_product\": \"" << vertex.cyclic_product
                  << "\", \"to\": ";
        print_state(vertex.state);
        std::cout << "}" << (i + 1 == path.size() ? "\n" : ",\n");
    }
    std::cout << "    ]\n  }\n";
}
}  // namespace

int main(int argc, char** argv) {
    check_regression();
    if (argc == 2 && std::string_view(argv[1]) == "--self-test") {
        std::cout << "reverse-edge regression passed\n";
        return 0;
    }
    if (argc != 1) {
        std::cerr << "usage: e16_n2_height [--self-test]\n";
        return 2;
    }

    const std::vector<Target> targets = target_orbit();
    std::vector<Level> levels;
    const auto start = Clock::now();
    const auto deadline = start + std::chrono::seconds(seconds_cap);
    for (int height : heights) {
        Level level = run_level(height, targets, deadline);
        level.elapsed_seconds = std::chrono::duration<double>(Clock::now() - start).count();
        const bool exhausted = level.status == "exhausted";
        levels.push_back(std::move(level));
        if (!exhausted) break;
    }

    std::cout << "{\n  \"task\": \"SP4-CERT-E16\",\n  \"input_revision\": \"7088ed5\",\n"
              << "  \"source\": ";
    print_state(source);
    std::cout << ",\n  \"canonical_source\": ";
    print_state(canonical_state(source));
    std::cout << ",\n  \"native_target\": ";
    print_state(native_target);
    std::cout << ",\n  \"state_cap_per_level\": " << state_cap
              << ",\n  \"seconds_cap_for_full_sweep\": " << seconds_cap
              << ",\n  \"reverse_edge_regression\": \"passed\",\n";
    print_targets(targets);
    std::cout << "  \"levels\": [\n";
    for (std::size_t i = 0; i < levels.size(); ++i) {
        print_level(levels[i]);
        std::cout << (i + 1 == levels.size() ? "\n" : ",\n");
    }
    std::cout << "  ],\n";
    print_witness(levels.back(), targets);
    std::cout << "}\n";
}
