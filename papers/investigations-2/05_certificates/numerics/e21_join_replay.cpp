// CERT-E21. E15 supplies the independent word operations and E19 edge generator.
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main e15_demo_main
#include "e15_n2_replay.cpp"
#undef main
#pragma GCC diagnostic pop

#include <cstdlib>
#include <map>
#include <numeric>
#include <string_view>
#include <unordered_set>

namespace {
using Matrix = std::array<std::array<int, 2>, 2>;
const Pair identity_basis{"x", "y"};
constexpr Matrix identity_matrix{{{1, 0}, {0, 1}}};
const Pair p1{"XyyxYYY", "YxxyXXX"};
const Pair ak{"xyxYXY", "xxxYYYY"};

Matrix matrix(const Pair& pair) {
    Matrix result{};
    for (int i = 0; i < 2; ++i) {
        for (char letter : pair[i]) {
            const char lower = letter | 32;
            result[i][lower == 'x' ? 0 : 1] += letter == lower ? 1 : -1;
        }
    }
    return result;
}

Matrix matrix_inverse(const Matrix& input) {
    const auto& [a, b] = input[0];
    const auto& [c, d] = input[1];
    const int det = a*d - b*c;
    require(std::abs(det) == 1, "basis matrix is not unimodular");
    return {{{det*d, -det*b}, {-det*c, det*a}}};
}

Word substitute(const Word& word, const Pair& basis, bool cyclic) {
    const std::array<Word, 4> images{basis[0], inverse(basis[0]), basis[1], inverse(basis[1])};
    Word output;
    for (char letter : word) output += images[std::string_view("xXyY").find(letter)];
    return reduce(output, cyclic);
}

Pair lift_by_columns(const Matrix& wanted) {
    Matrix m = matrix_inverse(wanted);
    Pair basis = identity_basis;
    const auto apply = [&](const Pair& step) {
        for (Word& word : basis) word = substitute(word, step, false);
    };
    const auto add = [&](int multiple) {
        // Add a multiple of column x to column y by substituting x -> x*y^multiple.
        m[0][1] += multiple*m[0][0];
        m[1][1] += multiple*m[1][0];
        Word x_image = "x";
        x_image.append(std::abs(multiple), multiple < 0 ? 'Y' : 'y');
        apply({x_image, "y"});
    };
    while (m[1][0] != 0) {
        add(-m[1][1] / m[1][0]);
        for (auto& row : m) std::swap(row[0], row[1]);
        apply({"y", "x"});
    }
    for (int i = 0; i < 2; ++i) {
        if (m[i][i] > 0) continue;
        for (auto& row : m) row[i] = -row[i];
        Pair step = identity_basis;
        step[i] = inverse(step[i]);
        apply(step);
    }
    add(-m[0][1]);
    require(m == identity_matrix && matrix(basis) == wanted, "wrong column lift");
    return basis;
}

Word least_oriented(const Word& word) {
    Word best = word;
    const Word twice = word + word;
    for (size_t i = 1; i < word.size(); ++i) {
        if (twice.compare(i, word.size(), best) < 0) best = twice.substr(i, word.size());
    }
    return best;
}

Pair orbit_key(const Pair& pair, std::map<Matrix, Pair>& bases) {
    Pair best;
    for (int order : {0, 1}) {
        for (unsigned signs = 0; signs < 4; ++signs) {
            Pair oriented{pair[order], pair[1 - order]};
            for (unsigned i = 0; i < 2; ++i) {
                if (signs & (1u << i)) oriented[i] = inverse(oriented[i]);
            }
            const Matrix goal = matrix_inverse(matrix(oriented));
            auto [entry, inserted] = bases.try_emplace(goal);
            if (inserted) entry->second = lift_by_columns(goal);
            Pair result{least_oriented(substitute(oriented[0], entry->second, true)),
                        least_oriented(substitute(oriented[1], entry->second, true))};
            require(matrix(result) == identity_matrix, "wrong normalized pair");
            if (best[0].empty() || result < best) best = std::move(result);
        }
    }
    return best;
}

struct Component {
    std::vector<Pair> queue;
    size_t expanded = 0;
    size_t emissions = 0;
};

uint64_t digest(const Component& graph) {
    auto sorted = graph.queue;
    std::sort(sorted.begin(), sorted.end());
    uint64_t hash = UINT64_C(14695981039346656037);
    for (const Pair& pair : sorted) {
        for (unsigned char c : pair[0] + ',' + pair[1] + '\n') {
            hash ^= c;
            hash *= UINT64_C(1099511628211);
        }
    }
    return hash;
}

void print_graph(const char* tag, const Component& graph) {
    std::cout << tag << ' ' << graph.queue.size() << ' ' << graph.expanded << ' '
              << graph.emissions << ' ' << std::hex << digest(graph) << std::dec << '\n';
}

void print_members(const char* tag, const Component& graph) {
    auto sorted = graph.queue;
    std::sort(sorted.begin(), sorted.end());
    for (const Pair& pair : sorted) std::cout << tag << ',' << pair[0] << ',' << pair[1] << '\n';
}

template<typename Neighbors>
Component explore(const Pair& root, size_t limit, Neighbors neighbors) {
    Component graph;
    graph.queue.reserve(limit);
    graph.queue.push_back(canonical(root));
    std::unordered_set<Pair, Hash> discovered{graph.queue[0]};
    discovered.reserve(limit);
    const auto deadline = Clock::now() + std::chrono::seconds(180);
    while (graph.expanded < graph.queue.size()) {
        require(Clock::now() < deadline, "branch replay deadline");
        const bool complete = neighbors(graph.queue[graph.expanded], [&](Pair next) {
            ++graph.emissions;
            if (discovered.insert(next).second) {
                require(std::abs(determinant(next)) == 1, "nonunimodular relator pair");
                graph.queue.push_back(std::move(next));
            }
            return graph.queue.size() < limit;
        });
        if (!complete) break;
        ++graph.expanded;
    }
    return graph;
}

Component full_component(const Pair& root, int height, size_t limit) {
    return explore(root, limit, [height](const Pair& pair, const auto& emit) {
        return products(pair, height, true,
            [&](Pair next, int, const Word&, const Word&, const Word&) {
                return emit(std::move(next));
            });
    });
}

Component frozen_prefix() {
    constexpr int height = 22;
    constexpr int max_connector = (height - 3) / 2;
    std::array<std::vector<Word>, max_connector + 1> connector_lists;
    // Store the independent reduced-word list in the recorded x,X,y,Y
    // preorder. Junction tests below decide if a word is a disjoint-axis bridge.
    const auto list = [&](const auto& recurse, const Word& prefix) -> void {
        if (!prefix.empty()) {
            for (int d = static_cast<int>(prefix.size()); d <= max_connector; ++d) {
                connector_lists[d].push_back(prefix);
            }
        }
        if (prefix.size() == max_connector) return;
        for (char c : std::string_view("xXyY")) {
            if (prefix.empty() || c != inverse(prefix.back())) recurse(recurse, prefix + c);
        }
    };
    list(list, "");
    std::unordered_map<Word, std::set<Word>> lifts;
    const auto rotations = [&](const Word& word) -> const std::set<Word>& {
        auto [entry, added] = lifts.try_emplace(word);
        if (added) entry->second = representatives(word);
        return entry->second;
    };
    return explore(ak, 80'000, [&](const Pair& pair, const auto& emit) {
        for (int fixed : {0, 1}) {
            const Word& same = pair[fixed];
            const Word& changed = pair[1 - fixed];
            const int room = (height - static_cast<int>(changed.size() + 2*same.size())) / 2;
            for (const Word& r : rotations(changed)) {
                for (const Word& s : rotations(same)) {
                    const Word product = reduce(r + s, true);
                    if (product.size() + same.size() <= height && !emit(ordered(least(product), same))) {
                        return false;
                    }
                    if (room <= 0) continue;
                    for (const Word& g : connector_lists.at(room)) {
                        // These four tests are equivalent to cyclic reduction
                        // preserving the length of r*g*s*g^-1.
                        if (g.front() == r.front() || g.front() == inverse(r.back()) ||
                            g.back() == s.back() || g.back() == inverse(s.front())) continue;
                        const Word joined = r + g + s + inverse(g);
                        if (!emit(ordered(least(joined), same))) return false;
                    }
                }
            }
        }
        return true;
    });
}

void print_held_orbit() {
    int tested = 0;
    std::set<Word> orbit;
    for (int u = -21; u <= 21; ++u) {
        for (int v = -21; v <= 21; ++v) {
            if (std::abs(u) + std::abs(v) > 21 || std::gcd(u, v) != 1) continue;
            ++tested;
            int best_cost = 43;
            Matrix complement{};
            for (int a = -21; a <= 21; ++a) {
                for (int b = -21; b <= 21; ++b) {
                    const int cost = std::abs(a) + std::abs(b);
                    if (a*v - b*u == 1 && cost < best_cost) {
                        best_cost = cost;
                        complement = {{{a, b}, {u, v}}};
                    }
                }
            }
            require(best_cost < 43, "primitive row has no checked complement");
            for (int sign : {1, -1}) {
                Matrix m = complement;
                for (int& e : m[0]) e *= sign;
                Word held = substitute(p1[0], lift_by_columns(m), true);
                const std::array<int, 2> wanted{-u, -v};
                require(matrix({held, ""})[0] == wanted, "held word exponent");
                if (held.size() <= 21) orbit.insert(least(held));
            }
        }
    }
    std::cout << "held " << tested << ' ' << orbit.size() << '\n';
    for (const Word& word : orbit) std::cout << word << '\n';
}
}  // namespace

#ifndef SP4_CERT_E21_EMBEDDED
int main(int argc, char** argv) {
    if (argc == 2 && std::string(argv[1]) == "--held-prefix") {
        const auto graph = frozen_prefix();
        print_graph("prefix", graph);
        for (const auto& pair : graph.queue) std::cout << pair[0] << ',' << pair[1] << '\n';
    } else if (argc == 2 && std::string(argv[1]) == "--held-orbit") {
        print_held_orbit();
    } else {
        const auto b = full_component(ak, 18, 10'000);
        const auto a = full_component(p1, 24, 300'000);
        print_graph("AK", b);
        print_graph("P1", a);
        require(b.expanded == b.queue.size() && a.expanded == a.queue.size(), "E19 bounded graph did not exhaust");
        std::map<Matrix, Pair> bases;
        std::set<Pair> bkeys;
        std::set<Pair> akeys;
        for (const Pair& pair : b.queue) bkeys.insert(orbit_key(pair, bases));
        size_t join = 0;
        for (const Pair& pair : a.queue) {
            Pair key = orbit_key(pair, bases);
            join += bkeys.count(key);
            akeys.insert(std::move(key));
        }
        std::cout << "keys " << bkeys.size() << ' ' << akeys.size() << ' '
                  << a.queue.size() << ' ' << join << '\n';
        if (argc == 2 && std::string(argv[1]) == "--two-ended-members") {
            print_members("AK", b);
            print_members("P1", a);
        }
    }
    return 0;
}
#endif
