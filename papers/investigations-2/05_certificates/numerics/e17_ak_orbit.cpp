// CERT-E17: terminal AK(3) free-basis orbit through cyclic height 22.
// Import the frozen traversal; its command-line entry point is unused here.
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main frozen_e16_main
#include "e16_n2_height.cpp"
#undef main
#pragma GCC diagnostic pop

#include <cstdlib>
#include <map>
#include <numeric>

namespace {
constexpr int height_limit = 22;
using Row = std::array<int, 2>;
using Matrix = std::array<Row, 2>;

int norm(const Row& row) {
    return std::abs(row[0]) + std::abs(row[1]);
}

Row exponent_row(const Word& word) {
    Row row{};
    for (char letter : word) {
        row[letter == 'x' || letter == 'X' ? 0 : 1] += letter == 'x' || letter == 'y' ? 1 : -1;
    }
    return row;
}

Matrix exponent_matrix(const State& words) {
    return {exponent_row(words[0]), exponent_row(words[1])};
}

void append_reduced(Word& stack, const Word& word) {
    for (char letter : word) {
        if (!stack.empty() && stack.back() == inverse_letter(letter)) stack.pop_back();
        else stack.push_back(letter);
    }
}

enum class RowMove { swap, negate, add };
struct Move {
    RowMove kind;
    std::size_t row;
    int multiplier = 0;
};

State lift(const Matrix& matrix) {
    Matrix reduced = matrix;
    std::vector<Move> reduction;
    const auto add = [&](std::size_t row, int multiplier) {
        if (multiplier == 0) return;
        for (std::size_t column = 0; column < 2; ++column) {
            reduced[row][column] += multiplier * reduced[1 - row][column];
        }
        reduction.push_back({RowMove::add, row, multiplier});
    };
    while (reduced[1][0] != 0) {
        add(0, -reduced[0][0] / reduced[1][0]);
        std::swap(reduced[0], reduced[1]);
        reduction.push_back({RowMove::swap, 0});
    }
    for (std::size_t row = 0; row < 2; ++row) {
        if (reduced[row][row] < 0) {
            for (int& entry : reduced[row]) entry = -entry;
            reduction.push_back({RowMove::negate, row});
        }
    }
    add(0, -reduced[0][1]);
    if (reduced != Matrix{Row{1, 0}, Row{0, 1}}) throw std::logic_error("row reduction failed");

    State basis = {"x", "y"};
    // Undo each elementary row operation as a Nielsen move.
    for (auto move = reduction.rbegin(); move != reduction.rend(); ++move) {
        switch (move->kind) {
            case RowMove::swap:
                std::swap(basis[0], basis[1]);
                break;
            case RowMove::negate:
                basis[move->row] = inverse(basis[move->row]);
                break;
            case RowMove::add:
                const Word& other = basis[1 - move->row];
                const Word factor = move->multiplier > 0 ? inverse(other) : other;
                for (int i = 0; i < std::abs(move->multiplier); ++i) {
                    append_reduced(basis[move->row], factor);
                }
                break;
        }
    }
    if (exponent_matrix(basis) != matrix) throw std::logic_error("basis has wrong exponent matrix");
    return basis;
}

State substitute(const State& pair, const State& basis) {
    const std::array images = {basis[0], inverse(basis[0]), basis[1], inverse(basis[1])};
    State result;
    for (std::size_t row = 0; row < pair.size(); ++row) {
        for (char letter : pair[row]) append_reduced(result[row], images.at(letters.find(letter)));
    }
    return result;
}

struct TargetBasis {
    Matrix exponent_rows;
    State basis;
    State substituted;
};

struct Orbit {
    std::size_t matrices_tested = 0;
    std::size_t matrices_retained = 0;
    std::map<State, TargetBasis> targets;
};

Orbit compute_orbit() {
    if (exponent_matrix(native_target) != Matrix{Row{1, -1}, Row{3, -4}}) {
        throw std::logic_error("native AK exponent convention changed");
    }
    std::vector<Row> rows;
    for (int a = 1 - height_limit; a < height_limit; ++a) {
        for (int b = 1 - height_limit; b < height_limit; ++b) {
            if (std::abs(a) + std::abs(b) < height_limit && std::gcd(a, b) == 1) {
                rows.push_back({a, b});
            }
        }
    }

    Orbit orbit;
    for (const Row& r : rows) {
        for (const Row& s : rows) {
            if (norm(r) + norm(s) > height_limit || std::abs(r[0] * s[1] - r[1] * s[0]) != 1) {
                continue;
            }
            ++orbit.matrices_tested;
            // If A is the native AK exponent matrix, these are the rows of A^{-1}[r;s].
            const Matrix exponent_rows = {Row{4 * r[0] - s[0], 4 * r[1] - s[1]},
                                          Row{3 * r[0] - s[0], 3 * r[1] - s[1]}};
            const State basis = lift(exponent_rows);
            const State substituted = substitute(native_target, basis);
            if (exponent_matrix(substituted) != Matrix{r, s}) {
                throw std::logic_error("AK substitution has wrong exponent rows");
            }
            const State target = canonical_state(substituted);
            if (target[0].size() + target[1].size() <= height_limit) {
                ++orbit.matrices_retained;
                orbit.targets.try_emplace(target, TargetBasis{exponent_rows, basis, substituted});
            }
        }
    }
    return orbit;
}

void print_path(const Level& level, std::size_t endpoint) {
    std::vector<std::size_t> path;
    for (std::size_t i = endpoint; level.vertices[i].parent != no_parent; i = level.vertices[i].parent) {
        path.push_back(i);
    }
    std::reverse(path.begin(), path.end());
    std::cout << "[";
    for (std::size_t i = 0; i < path.size(); ++i) {
        const auto& v = level.vertices[path[i]];
        if (i > 0) std::cout << ", ";
        std::cout << "{\"from\": ";
        print_state(level.vertices[v.parent].state);
        std::cout << ", \"unchanged_index\": " << v.unchanged << ", \"R\": \"" << v.r
                  << "\", \"S\": \"" << v.s << "\", \"g\": \"" << v.connector
                  << "\", \"cyclic_product\": \"" << v.cyclic_product << "\", \"to\": ";
        print_state(v.state);
        std::cout << "}";
    }
    std::cout << "]";
}

void print_targets(const Orbit& orbit) {
    std::map<std::size_t, std::size_t> histogram;
    for (const auto& [target, basis] : orbit.targets) ++histogram[target[0].size() + target[1].size()];
    std::cout << "  \"distinct_targets_by_height\": {";
    bool first = true;
    for (const auto& [height, count] : histogram) {
        if (!first) std::cout << ", ";
        std::cout << "\"" << height << "\": " << count;
        first = false;
    }
    std::cout << "},\n  \"targets\": [\n";
    first = true;
    for (const auto& [target, basis] : orbit.targets) {
        if (!first) std::cout << ",\n";
        const auto& matrix = basis.exponent_rows;
        std::cout << "    {\"canonical\": ";
        print_state(target);
        std::cout << ", \"basis_exponent_rows\": [[" << matrix[0][0] << ", " << matrix[0][1]
                  << "], [" << matrix[1][0] << ", " << matrix[1][1] << "]], \"basis\": ";
        print_state(basis.basis);
        std::cout << ", \"substituted\": ";
        print_state(basis.substituted);
        std::cout << "}";
        first = false;
    }
    std::cout << "\n  ],\n";
}

void print_matches(const Level& level, const Orbit& orbit) {
    std::cout << "  \"intersections\": [";
    bool first = true;
    for (std::size_t id = 0; id < level.vertices.size(); ++id) {
        const State& state = level.vertices[id].state;
        if (orbit.targets.count(state) == 0) continue;
        if (!first) std::cout << ",";
        std::cout << "\n    {\"target\": ";
        print_state(state);
        std::cout << ", \"path\": ";
        print_path(level, id);
        std::cout << "}";
        first = false;
    }
    std::cout << (first ? "]\n" : "\n  ]\n");
}
}  // namespace

int main() {
    check_regression();
    const Orbit orbit = compute_orbit();
    const auto deadline = Clock::now() + std::chrono::seconds(seconds_cap);
    const Level component = run_level(height_limit, {}, deadline);
    const std::uint64_t digest = state_digest(component.vertices);
    if (component.status != "exhausted" || component.vertices.size() != 21900 ||
        component.expanded != 21900 || component.emissions != 717792 || digest != 0x22434a51deeccec9ULL) {
        throw std::logic_error("height-22 component differs from frozen E16 receipt");
    }

    std::cout << "{\n  \"task\": \"SP4-CERT-E17\",\n  \"input_revision\": \"7088ed5\",\n"
              << "  \"cyclic_height_limit\": " << height_limit << ",\n"
              << "  \"matrices_tested\": " << orbit.matrices_tested << ",\n"
              << "  \"matrices_retained\": " << orbit.matrices_retained << ",\n"
              << "  \"distinct_targets\": " << orbit.targets.size() << ",\n"
              << "  \"e16_component_size\": " << component.vertices.size() << ",\n"
              << "  \"e16_component_emissions\": " << component.emissions << ",\n"
              << "  \"e16_component_digest\": \"" << std::hex << digest << std::dec << "\",\n";
    print_targets(orbit);
    print_matches(component, orbit);
    std::cout << "}\n";
}
