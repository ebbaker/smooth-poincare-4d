// CERT-E19: two-ended E16 search with a common change of free basis.
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main frozen_e16_main
#include "e16_n2_height.cpp"
#undef main
#pragma GCC diagnostic pop

#include <optional>

namespace {
constexpr std::size_t p1_cap = 300'000;
constexpr std::size_t ak_cap = 10'000;
constexpr int seconds = 360;
using Row = std::array<int, 2>;
using Matrix = std::array<Row, 2>;
const State identity_basis{"x", "y"};
constexpr Matrix identity_matrix{Row{1, 0}, Row{0, 1}};

Matrix exponent_matrix(const State& pair) {
    Matrix rows{};
    for (std::size_t i = 0; i < pair.size(); ++i) {
        for (char c : pair[i]) {
            rows[i][c == 'x' || c == 'X' ? 0 : 1] += c == 'x' || c == 'y' ? 1 : -1;
        }
    }
    return rows;
}

Matrix inverse_matrix(const Matrix& matrix) {
    const auto [a, b] = matrix[0];
    const auto [c, d] = matrix[1];
    const int det = a * d - b * c;
    if (det != 1 && det != -1) throw std::logic_error("nonunimodular exponent matrix");
    return {Row{det * d, -det * b}, Row{-det * c, det * a}};
}

void append_reduced(Word& stack, const Word& word) {
    for (char c : word) {
        if (!stack.empty() && stack.back() == inverse_letter(c)) stack.pop_back();
        else stack.push_back(c);
    }
}

State substitute(const State& pair, const State& basis) {
    const std::array images{basis[0], inverse(basis[0]), basis[1], inverse(basis[1])};
    State result;
    for (std::size_t i = 0; i < pair.size(); ++i) {
        for (char c : pair[i]) append_reduced(result[i], images.at(letters.find(c)));
    }
    return result;
}

enum class Kind { swap, negate, add };
struct Move { Kind kind; std::size_t row = 0; int multiple = 0; };

void apply_move(State& basis, const Move& move, bool undo) {
    switch (move.kind) {
        case Kind::swap:
            std::swap(basis[0], basis[1]);
            break;
        case Kind::negate:
            basis[move.row] = inverse(basis[move.row]);
            break;
        case Kind::add: {
            const int k = undo ? -move.multiple : move.multiple;
            const Word& other = basis[1 - move.row];
            const Word factor = k < 0 ? inverse(other) : other;
            for (int i = 0; i < std::abs(k); ++i) append_reduced(basis[move.row], factor);
            break;
        }
    }
}

State lift(Matrix matrix, State* inverse_basis = nullptr) {
    const Matrix wanted = matrix;
    std::vector<Move> moves;
    const auto add = [&](int k) {
        if (k == 0) return;
        for (std::size_t j = 0; j < 2; ++j) matrix[0][j] += k * matrix[1][j];
        moves.push_back({Kind::add, 0, k});
    };
    while (matrix[1][0] != 0) {
        add(-matrix[0][0] / matrix[1][0]);
        std::swap(matrix[0], matrix[1]);
        moves.push_back({Kind::swap});
    }
    for (std::size_t i = 0; i < 2; ++i) {
        if (matrix[i][i] >= 0) continue;
        for (int& n : matrix[i]) n = -n;
        moves.push_back({Kind::negate, i});
    }
    add(-matrix[0][1]);
    if (matrix != identity_matrix) throw std::logic_error("matrix reduction failed");

    State basis = identity_basis;
    for (auto move = moves.rbegin(); move != moves.rend(); ++move) apply_move(basis, *move, true);
    if (exponent_matrix(basis) != wanted) throw std::logic_error("incorrect basis lift");
    if (inverse_basis) {
        *inverse_basis = identity_basis;
        for (const auto& move : moves) apply_move(*inverse_basis, move, false);
        if (substitute(basis, *inverse_basis) != identity_basis ||
            substitute(*inverse_basis, basis) != identity_basis) {
            throw std::logic_error("basis words are not exact inverses");
        }
    }
    return basis;
}

struct Orientation { std::size_t first; unsigned inversions; };

State orient(const State& pair, Orientation orientation) {
    State result{pair[orientation.first], pair[1 - orientation.first]};
    for (std::size_t i = 0; i < 2; ++i) {
        if (orientation.inversions & (1u << i)) result[i] = inverse(result[i]);
    }
    return result;
}

State ordered_rotations(const State& pair) {
    return {least_rotation(cyclic_reduce(pair[0])), least_rotation(cyclic_reduce(pair[1]))};
}

struct Key { State words; Orientation orientation; };

Key orbit_key(const State& pair) {
    const State normalized = substitute(pair, lift(inverse_matrix(exponent_matrix(pair))));
    if (exponent_matrix(normalized) != identity_matrix) {
        throw std::logic_error("normalization did not yield the identity matrix");
    }
    Key best{ordered_rotations(normalized), {0, 0}};
    // For the signed relator permutation P, lift (PA)^-1 by the
    // normalization for A followed by the literal generator permutation P^-1.
    for (std::size_t first = 0; first < 2; ++first) {
        for (unsigned signs = 0; signs < 4; ++signs) {
            if (first == 0 && signs == 0) continue;
            const unsigned inverse_signs = first == 0 ? signs : (signs >> 1) | ((signs & 1u) << 1);
            const State inverse_permutation = orient(identity_basis, {first, inverse_signs});
            State candidate = ordered_rotations(substitute(orient(normalized, {first, signs}),
                                                           inverse_permutation));
            if (candidate < best.words) best = {std::move(candidate), {first, signs}};
        }
    }
    return best;
}

void check_orbit_regression() {
    for (const State& pair : {source, native_target}) {
        const State expected = orbit_key(pair).words;
        for (const State& basis : std::array<State, 4>{
                 State{"xy", "y"}, State{"x", "YX"}, State{"Y", "x"}, State{"xYY", "y"}}) {
            if (orbit_key(canonical_state(substitute(pair, basis))).words != expected) {
                throw std::logic_error("orbit key changed under a test automorphism");
            }
        }
        State smallest;
        for (std::size_t first = 0; first < 2; ++first) {
            for (unsigned signs = 0; signs < 4; ++signs) {
                const State oriented = orient(pair, {first, signs});
                State inverse_basis;
                const State basis = lift(inverse_matrix(exponent_matrix(oriented)), &inverse_basis);
                const State candidate = ordered_rotations(substitute(oriented, basis));
                if ((first == 0 && signs == 0) || candidate < smallest) smallest = candidate;
            }
        }
        if (smallest != expected) throw std::logic_error("signed permutations disagree with fresh lifts");
    }
    if (orbit_key(source).words == orbit_key(native_target).words) {
        throw std::logic_error("unexpected input orbit equivalence");
    }
}

template <typename Visit>
Level explore(const State& input, int height, std::size_t cap, Clock::time_point deadline,
              const Visit& visit) {
    Level level{height, {}};
    level.vertices.reserve(cap);
    std::unordered_map<State, std::size_t, StateHash> visited;
    visited.reserve(cap);
    SignedRotations rotations;
    const State start = canonical_state(input);
    if (Clock::now() >= deadline) {
        level.status = "seconds_cap";
        return level;
    }
    visited.emplace(start, 0);
    level.vertices.push_back({start, no_parent, 0, {}, {}, {}, {}});
    if (visit(start, 0)) {
        level.status = "orbit_hit";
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
            if (product.empty()) throw std::logic_error("empty product at unimodular state");
            const State next = ordered_pair(canonical_word(product), from[unchanged]);
            const std::size_t id = level.vertices.size();
            if (!visited.emplace(next, id).second) return true;
            level.vertices.push_back({next, index, unchanged, r, s, connector, product});
            if (visit(next, id)) {
                level.status = "orbit_hit";
                return false;
            }
            if (level.vertices.size() == cap) {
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

Matrix multiply(const Matrix& a, const Matrix& b) {
    Matrix result{};
    for (std::size_t i = 0; i < 2; ++i) {
        for (std::size_t j = 0; j < 2; ++j) {
            result[i][j] = a[i][0] * b[0][j] + a[i][1] * b[1][j];
        }
    }
    return result;
}

struct Match { std::size_t p1_id; std::size_t ak_id; State key; };

void verify_and_print_match(const Level& p1, const Level& ak, const Match& match) {
    const State& left = p1.vertices.at(match.p1_id).state;
    const State& right = ak.vertices.at(match.ak_id).state;
    const State left_oriented = orient(left, orbit_key(left).orientation);
    const State right_oriented = orient(right, orbit_key(right).orientation);
    const Matrix matrix = multiply(inverse_matrix(exponent_matrix(left_oriented)),
                                   exponent_matrix(right_oriented));
    State inverse_basis;
    const State basis = lift(matrix, &inverse_basis);
    const State left_image = substitute(left_oriented, basis);
    const State right_image = substitute(right_oriented, inverse_basis);
    if (ordered_rotations(left_image) != ordered_rotations(right_oriented) ||
        ordered_rotations(right_image) != ordered_rotations(left_oriented)) {
        throw std::logic_error("orbit match failed direct substitution");
    }
    std::cout << "{\"p1_discovery_index\": " << match.p1_id
              << ", \"ak_discovery_index\": " << match.ak_id << ", \"orbit_key\": ";
    print_state(match.key);
    std::cout << ", \"p1_path\": ";
    print_path(p1, match.p1_id);
    std::cout << ", \"ak_path_from_native\": ";
    print_path(ak, match.ak_id);
    std::cout << ", \"p1_oriented_endpoint\": ";
    print_state(left_oriented);
    std::cout << ", \"ak_oriented_endpoint\": ";
    print_state(right_oriented);
    std::cout << ", \"middle_basis_p1_to_ak\": ";
    print_state(basis);
    std::cout << ", \"middle_inverse_basis\": ";
    print_state(inverse_basis);
    std::cout << ", \"p1_endpoint_image\": ";
    print_state(left_image);
    std::cout << ", \"ak_endpoint_inverse_image\": ";
    print_state(right_image);
    std::cout << "}";
}
}  // namespace

int main(int argc, char** argv) {
    check_regression();
    check_orbit_regression();
    if (argc == 2 && std::string_view(argv[1]) == "--self-test") {
        std::cout << "reverse-edge and orbit regressions passed\n";
        return 0;
    }
    if (argc != 1) {
        std::cerr << "usage: e19_two_ended_basis [--self-test]\n";
        return 2;
    }
    const auto start = Clock::now();
    const auto deadline = start + std::chrono::seconds(seconds);
    const auto elapsed = [&]() {
        return std::chrono::duration<double>(Clock::now() - start).count();
    };

    std::unordered_map<State, std::size_t, StateHash> ak_keys;
    ak_keys.reserve(ak_cap);
    Level ak = explore(native_target, 18, ak_cap, deadline,
                       [&](const State& state, std::size_t id) {
                           ak_keys.try_emplace(orbit_key(state).words, id);
                           return false;
                       });
    ak.elapsed_seconds = elapsed();

    std::optional<Match> match;
    std::size_t p1_keys_compared = 0;
    Level p1 = explore(source, 24, p1_cap, deadline,
                       [&](const State& state, std::size_t id) {
                           const State key = orbit_key(state).words;
                           ++p1_keys_compared;
                           const auto found = ak_keys.find(key);
                           if (found == ak_keys.end()) return false;
                           match = Match{id, found->second, key};
                           return true;
                       });
    p1.elapsed_seconds = elapsed();

    std::cout << "{\n  \"task\": \"SP4-CERT-E19\",\n  \"input_revision\": \"7088ed5\",\n"
              << "  \"seconds_cap_enumeration_and_testing\": " << seconds
              << ",\n  \"regressions\": \"passed\",\n  \"p1_input\": ";
    print_state(source);
    std::cout << ",\n  \"ak_input\": ";
    print_state(native_target);
    std::cout << ",\n  \"ak_state_cap\": " << ak_cap
              << ",\n  \"p1_state_cap\": " << p1_cap
              << ",\n  \"ak_search\":\n";
    print_level(ak);
    std::cout << ",\n  \"p1_search\":\n";
    print_level(p1);
    std::cout << ",\n  \"distinct_ak_orbit_keys\": " << ak_keys.size()
              << ",\n  \"p1_state_keys_compared\": " << p1_keys_compared
              << ",\n  \"witness\": ";
    if (match) verify_and_print_match(p1, ak, *match);
    else std::cout << "null";
    std::cout << "\n}\n";
}
