// SP4-CERT-E14. Build with c++ -std=c++17 -O3 e14_n2_search.cpp -o e14_n2_search.
#include <algorithm>
#include <array>
#include <cstddef>
#include <iostream>
#include <optional>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

using State = std::array<std::string, 2>;
using Index = std::size_t;

constexpr Index length_bound = 18;
constexpr Index expansion_cap = 150000;
constexpr State::size_type side_count = 2;
const State start_words = {"XyyxYYY", "YxxyXXX"};
const State target_words = {"xyxYXY", "xxxYYYY"};

char inverse(char letter) {
    return letter == 'x' || letter == 'y' ? letter - 'a' + 'A'
                                        : letter - 'A' + 'a';
}

std::string word_inverse(const std::string& word) {
    std::string result;
    for (auto it = word.rbegin(); it != word.rend(); ++it) {
        result.push_back(inverse(*it));
    }
    return result;
}

std::string rotation(const std::string& word, Index shift) {
    return word.substr(shift) + word.substr(0, shift);
}

std::string cyclic_product(const std::string& left, const std::string& right) {
    // Each factor is freely reduced. Cancel first across the concatenation seam.
    Index left_end = left.size();
    Index right_start = 0;
    while (left_end > 0 && right_start < right.size() &&
           left[left_end - 1] == inverse(right[right_start])) {
        --left_end;
        ++right_start;
    }
    const std::string reduced = left.substr(0, left_end) + right.substr(right_start);
    Index begin = 0;
    Index end = reduced.size();
    while (end - begin > 1 && reduced[begin] == inverse(reduced[end - 1])) {
        ++begin;
        --end;
    }
    return reduced.substr(begin, end - begin);
}

std::string canonical_word(const std::string& cyclically_reduced) {
    std::string minimum = cyclically_reduced;
    for (const std::string& sign : {cyclically_reduced, word_inverse(cyclically_reduced)}) {
        for (Index shift = 0; shift < sign.size(); ++shift) {
            minimum = std::min(minimum, rotation(sign, shift));
        }
    }
    return minimum;
}

std::vector<std::string> signed_rotations(const std::string& word) {
    if (word.empty()) {
        return {""};
    }
    std::vector<std::string> result;
    for (const std::string& sign : {word, word_inverse(word)}) {
        for (Index shift = 0; shift < word.size(); ++shift) {
            result.push_back(rotation(sign, shift));
        }
    }
    std::sort(result.begin(), result.end());
    result.erase(std::unique(result.begin(), result.end()), result.end());
    return result;
}

State ordered_pair(std::string first, std::string second) {
    if (second < first) {
        std::swap(first, second);
    }
    return {std::move(first), std::move(second)};
}

State canonical_state(const State& state) {
    return ordered_pair(canonical_word(cyclic_product(state[0], "")),
                        canonical_word(cyclic_product(state[1], "")));
}

struct StateHash {
    std::size_t operator()(const State& state) const {
        std::hash<std::string> hash;
        return 31 * hash(state[0]) + hash(state[1]);
    }
};

struct Product {
    Index changed;
    std::string left;
    std::string right;
};

template <class Visit>
void for_each_product(const State& state, Visit visit) {
    const std::array representatives = {signed_rotations(state[0]), signed_rotations(state[1])};
    for (Index changed = 0; changed < side_count; ++changed) {
        const Index kept = 1 - changed;
        const Index maximum = length_bound - state[kept].size();
        for (const auto& left : representatives[changed]) {
            for (const auto& right : representatives[kept]) {
                const std::string product = cyclic_product(left, right);
                if (product.size() <= maximum) {
                    const State next = ordered_pair(canonical_word(product), state[kept]);
                    visit(next, changed, left, right);
                }
            }
        }
    }
}

struct Node {
    State state;
    Index parent;
    Index depth;
    std::vector<Index> successors;
};

struct Edge {
    State from;
    State to;
    Product product;
};

struct Side {
    explicit Side(const State& root) : nodes{{root, 0, 0, {}}}, visited{{root, 0}} {}

    bool can_expand() const {
        return expanded < nodes.size() && expanded < expansion_cap;
    }

    std::vector<Node> nodes;
    std::unordered_map<State, Index, StateHash> visited;
    Index expanded = 0;
    Index emitted = 0;
};

void expand(Side& side, const Side& other, std::optional<State>& meeting) {
    const Index parent = side.expanded++;
    const State state = side.nodes[parent].state;
    const Index next_depth = side.nodes[parent].depth + 1;
    std::vector<Index> successors;
    for_each_product(state, [&](const State& next, Index,
                                const std::string&, const std::string&) {
        ++side.emitted;
        const auto [where, added] = side.visited.emplace(next, side.nodes.size());
        if (where->second != parent) {
            successors.push_back(where->second);
        }
        if (added) {
            side.nodes.push_back({next, parent, next_depth, {}});
            if (!meeting && other.visited.count(next)) {
                meeting = next;
            }
        }
    });
    std::sort(successors.begin(), successors.end());
    successors.erase(std::unique(successors.begin(), successors.end()), successors.end());
    side.nodes[parent].successors = std::move(successors);
}

void print_state(const State& state) {
    std::cout << "[\"" << state[0] << "\",\"" << state[1] << "\"]";
}

void print_edge(const Edge& edge) {
    std::cout << "{\"from\":";
    print_state(edge.from);
    std::cout << ",\"to\":";
    print_state(edge.to);
    std::cout << ",\"changed_index\":" << edge.product.changed
              << ",\"left\":\"" << edge.product.left
              << "\",\"right\":\"" << edge.product.right << "\"}";
}

void print_stats(const Side& side) {
    std::vector<Index> layer_counts(side.nodes.back().depth + 1);
    for (const Node& node : side.nodes) {
        ++layer_counts[node.depth];
    }
    Index distinct_arcs = 0;
    Index tested_reverses = 0;
    Index missing_reverses = 0;
    for (Index from = 0; from < side.expanded; ++from) {
        for (Index to : side.nodes[from].successors) {
            ++distinct_arcs;
            if (to < side.expanded) {
                ++tested_reverses;
                const auto& successors = side.nodes[to].successors;
                if (!std::binary_search(successors.begin(), successors.end(), from)) {
                    ++missing_reverses;
                }
            }
        }
    }
    std::cout << "{\"expanded\":" << side.expanded
              << ",\"discovered\":" << side.nodes.size()
              << ",\"pending\":" << side.nodes.size() - side.expanded
              << ",\"admissible_product_emissions\":" << side.emitted
              << ",\"distinct_nonloop_arcs\":" << distinct_arcs
              << ",\"reverse_arcs_tested\":" << tested_reverses
              << ",\"reverse_arcs_missing\":" << missing_reverses
              << ",\"outgoing_queue_exhausted\":" << (side.expanded == side.nodes.size() ? "true" : "false")
              << ",\"discovered_by_depth\":[";
    for (Index depth = 0; depth < layer_counts.size(); ++depth) {
        std::cout << (depth == 0 ? "" : ",") << layer_counts[depth];
    }
    std::cout << "]}";
}

void print_path(const Side& side, const State& meeting) {
    Index index = side.visited.at(meeting);
    std::vector<Index> path;
    while (index != 0) {
        path.push_back(index);
        index = side.nodes[index].parent;
    }
    std::reverse(path.begin(), path.end());

    std::cout << "[";
    for (Index step = 0; step < path.size(); ++step) {
        const auto& node = side.nodes[path[step]];
        const auto& from = side.nodes[node.parent].state;
        std::optional<Edge> edge;
        for_each_product(from, [&](const State& next, Index changed,
                                   const std::string& left, const std::string& right) {
            if (!edge && next == node.state) {
                edge = Edge{from, next, {changed, left, right}};
            }
        });
        std::cout << (step == 0 ? "" : ",");
        print_edge(edge.value());
    }
    std::cout << "]";
}

int main() {
    const State start = canonical_state(start_words);
    const State target = canonical_state(target_words);
    std::array<Side, side_count> sides{Side(start), Side(target)};
    std::optional<State> meeting;
    if (start == target) {
        meeting = start;
    }
    while (!meeting && (sides[0].can_expand() || sides[1].can_expand())) {
        for (Index index = 0; index < side_count && !meeting; ++index) {
            if (sides[index].can_expand()) {
                expand(sides[index], sides[1 - index], meeting);
            }
        }
    }

    std::cout << "{\n\"model\":\"outgoing signed cyclic representative products\",\n"
              << "\"total_cyclic_length_bound\":" << length_bound << ",\n"
              << "\"maximum_expanded_states_per_side\":" << expansion_cap << ",\n"
              << "\"start_words\":";
    print_state(start_words);
    std::cout << ",\n\"target_words\":";
    print_state(target_words);
    std::cout << ",\n\"start_canonical\":";
    print_state(start);
    std::cout << ",\n\"target_canonical\":";
    print_state(target);
    std::cout << ",\n\"start_search\":";
    print_stats(sides[0]);
    std::cout << ",\n\"target_search\":";
    print_stats(sides[1]);
    std::cout << ",\n\"meeting\":";
    if (meeting) {
        print_state(*meeting);
        std::cout << ",\n\"start_to_meeting\":";
        print_path(sides[0], *meeting);
        std::cout << ",\n\"target_to_meeting\":";
        print_path(sides[1], *meeting);
    } else {
        std::cout << "null";
    }
    std::cout << "\n}\n";
}
