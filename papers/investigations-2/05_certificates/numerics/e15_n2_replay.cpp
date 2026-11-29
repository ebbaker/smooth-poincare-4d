// Independent CERT-E15 replay. C++17, standard library only.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <set>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

using Word = std::string;
using Pair = std::array<Word, 2>;
using Clock = std::chrono::steady_clock;

constexpr char letters[] = {'X', 'Y', 'x', 'y'};
constexpr size_t full_limit = 100000;
constexpr size_t rotation_limit = 150000;

static char inverse(char c) { return c ^ 32; }

static Word inverse(const Word& word) {
    Word result(word.rbegin(), word.rend());
    for (char& c : result) c = inverse(c);
    return result;
}

static Word reduce(const Word& word, bool cyclic) {
    Word stack;
    for (char c : word) {
        if (!stack.empty() && stack.back() == inverse(c)) stack.pop_back();
        else stack.push_back(c);
    }
    size_t end = stack.size(), start = 0;
    if (cyclic) {
        while (start < end && stack[start] == inverse(stack[end - 1])) {
            ++start;
            --end;
        }
    }
    return stack.substr(start, end - start);
}

static std::set<Word> representatives(const Word& word) {
    std::set<Word> result;
    for (const Word& sign : {word, inverse(word)}) {
        Word doubled = sign + sign;
        for (size_t offset = 0; offset < std::max(sign.size(), size_t{1}); ++offset)
            result.insert(doubled.substr(offset, sign.size()));
    }
    return result;
}

static Word least(Word sign) {
    // Compare windows in doubled strings to avoid allocating all rotations.
    const Word other = inverse(sign);
    Word best = sign;
    for (const Word& w : {sign, other}) {
        const Word doubled = w + w;
        for (size_t i = 0; i < w.size(); ++i) {
            if (doubled.compare(i, w.size(), best) < 0)
                best.assign(doubled, i, w.size());
        }
    }
    return best;
}

static Pair ordered(Word a, Word b) {
    if (b < a) std::swap(a, b);
    return {a, b};
}

static Pair canonical(const Pair& pair) {
    return ordered(least(reduce(pair[0], true)), least(reduce(pair[1], true)));
}

static Word relation(const Word& left, const Word& right) {
    return reduce(left + inverse(right), false);
}

struct Hash {
    size_t operator()(const Pair& pair) const {
        auto a = std::hash<Word>{}(pair[0]);
        auto b = std::hash<Word>{}(pair[1]);
        return a ^ (b + (a << 6) + (a >> 2));
    }
};

static std::ostream& operator<<(std::ostream& out, const Pair& pair) {
    return out << '[' << pair[0] << ',' << pair[1] << ']';
}

static void require(bool condition, const char* message) {
    if (!condition) throw std::runtime_error(message);
}

static std::set<Pair> signed_orbit(const Pair& goal) {
    std::set<Pair> orbit;
    for (int swap : {0, 1}) {
        for (int negative_x : {0, 1}) {
            for (int negative_y : {0, 1}) {
                Pair image = goal;
                for (Word& word : image) {
                    for (char& c : word) {
                        const bool is_x = c == 'x' || c == 'X';
                        const bool negative = c == 'X' || c == 'Y';
                        const char generator = (is_x != swap) ? 'x' : 'y';
                        c = (negative != (is_x ? negative_x : negative_y))
                            ? inverse(generator) : generator;
                    }
                }
                orbit.insert(canonical(image));
            }
        }
    }
    return orbit;
}

static int determinant(const Pair& pair) {
    int e[2][2] = {};
    for (int i = 0; i < 2; ++i) {
        for (char c : pair[i]) {
            const bool x = c == 'x' || c == 'X';
            e[i][x ? 0 : 1] += c == 'X' || c == 'Y' ? -1 : 1;
        }
    }
    return e[0][0] * e[1][1] - e[0][1] * e[1][0];
}

static bool join_reduced(char a, char b) { return a != inverse(b); }

// Visit each nonempty reduced bridge whose end directions leave the axes.
// The first and last character tests also check the cyclic join of the product.
template<typename Visitor>
static bool bridges(const Word& a, const Word& b, int room, Word& g, Visitor& visit) {
    if (room == 0) return true;
    for (char c : letters) {
        if (g.empty()) {
            if (!join_reduced(a.back(), c) || c == a.front()) continue;
        } else if (!join_reduced(g.back(), c)) {
            continue;
        }
        g.push_back(c);
        if (join_reduced(c, b.front()) && b.back() != c && !visit(g)) return false;
        if (!bridges(a, b, room - 1, g, visit)) return false;
        g.pop_back();
    }
    return true;
}

template<typename Visitor>
static bool products(const Pair& node, int height, bool full, Visitor visit) {
    const std::array<std::set<Word>, 2> reps = {
        representatives(node[0]), representatives(node[1])
    };
    for (int changed = 0; changed < 2; ++changed) {
        const Word& unchanged = node[1 - changed];
        for (const Word& a : reps[changed]) {
            for (const Word& b : reps[1 - changed]) {
                Word overlap = reduce(a + b, true);
                if (overlap.size() + unchanged.size() <= static_cast<size_t>(height)
                    && !visit(ordered(least(overlap), unchanged), changed, a, b, Word{}))
                    return false;
                const int room = (height - static_cast<int>(
                    a.size() + b.size() + unchanged.size())) / 2;
                if (!full || room <= 0 || a.empty() || b.empty()) continue;
                Word g;
                auto emit = [&](const Word& bridge) {
                    return visit(ordered(least(a + bridge + b + inverse(bridge)), unchanged),
                                 changed, a, b, bridge);
                };
                if (!bridges(a, b, room, g, emit)) return false;
            }
        }
    }
    return true;
}

struct Vertex {
    const Pair* pair;
    size_t parent;
    unsigned depth;
    int changed;
    Word a, b, bridge;
};

struct Search {
    std::unordered_map<Pair, size_t, Hash> indices;
    std::vector<Vertex> queue;
    std::vector<std::set<size_t>> neighbors;
    std::vector<size_t> by_depth{1};
    size_t expanded = 0, overlaps = 0, separated = 0;
    size_t exact = 0, orbit = 0;
    std::string stop = "complete";
};

static void append(Search& result, const Pair* pair, size_t parent, int changed,
                   const Word& a, const Word& b, const Word& bridge) {
    const unsigned depth = result.queue[parent].depth + 1;
    result.queue.push_back({pair, parent, depth, changed, a, b, bridge});
    if (depth >= result.by_depth.size()) result.by_depth.resize(depth + 1);
    ++result.by_depth[depth];
}

static Search search(const Pair& start, const Pair& exact, const std::set<Pair>& orbit,
                     int height, bool full, Clock::time_point deadline) {
    Search result;
    auto root = result.indices.emplace(start, 0).first;
    result.queue.push_back({&root->first, 0, 0, -1, {}, {}, {}});
    while (result.expanded < result.queue.size()) {
        if (!full && result.expanded == rotation_limit) {
            result.stop = "expanded_limit";
            break;
        }
        if (full && Clock::now() >= deadline) {
            result.stop = "time_limit";
            break;
        }
        const size_t source = result.expanded;
        if (!full) result.neighbors.emplace_back();
        const Pair& pair = *result.queue[source].pair;
        const bool done = products(pair, height, full,
            [&](Pair next, int changed, const Word& a, const Word& b, const Word& bridge) {
                if (bridge.empty()) ++result.overlaps;
                else ++result.separated;
                auto [entry, inserted] = result.indices.emplace(std::move(next), result.queue.size());
                const size_t index = entry->second;
                if (!full && index != source) result.neighbors.back().insert(index);
                if (inserted) {
                    const int det = determinant(entry->first);
                    require(det == 1 || det == -1, "nonunimodular state");
                    append(result, &entry->first, source, changed, a, b, bridge);
                    if (entry->first == exact) result.exact = index;
                    if (orbit.count(entry->first)) result.orbit = index;
                    if (full && result.orbit) result.stop = "goal";
                    else if (full && result.queue.size() == full_limit)
                        result.stop = "discovered_limit";
                }
                if (full && (result.overlaps + result.separated) % 4096 == 0
                    && Clock::now() >= deadline && result.stop == "complete")
                    result.stop = "time_limit";
                return result.stop == "complete";
            });
        if (!done) break;
        ++result.expanded;
    }
    return result;
}

// The state-set serialization and FNV parameters match the receipt format.
static uint64_t state_digest(const Search& search) {
    std::vector<const Pair*> sorted;
    for (const Vertex& vertex : search.queue) sorted.push_back(vertex.pair);
    std::sort(sorted.begin(), sorted.end(), [](const Pair* a, const Pair* b) {
        return *a < *b;
    });
    uint64_t digest = UINT64_C(14695981039346656037);
    for (const Pair* pair : sorted) {
        for (unsigned char byte : (*pair)[0] + ',' + (*pair)[1] + '\n') {
            digest ^= byte;
            digest *= UINT64_C(1099511628211);
        }
    }
    return digest;
}

static void print_result(const Search& search, int height, const char* tag) {
    size_t arcs = 0, reverse_missing = 0;
    for (size_t i = 0; i < search.neighbors.size(); ++i) {
        arcs += search.neighbors[i].size();
        for (size_t j : search.neighbors[i])
            if (j >= search.neighbors.size() || !search.neighbors[j].count(i))
                ++reverse_missing;
    }
    std::cout << tag << " H=" << height << " status=" << search.stop
              << " expanded=" << search.expanded << " discovered=" << search.queue.size()
              << " pending=" << search.queue.size() - search.expanded
              << " overlap=" << search.overlaps << " separated=" << search.separated
              << " exact=" << (search.exact != 0) << " orbit=" << (search.orbit != 0);
    if (!search.neighbors.empty())
        std::cout << " distinct_nonloop_arcs=" << arcs << " reverse_missing=" << reverse_missing;
    std::cout << " digest=" << std::hex << std::setfill('0') << std::setw(16)
              << state_digest(search) << std::dec << std::setfill(' ');
    std::cout << " depth_counts";
    for (size_t n : search.by_depth) std::cout << ' ' << n;
    std::cout << std::endl;
}

static void print_path(const Search& search) {
    std::vector<size_t> path;
    for (size_t i = search.orbit; i != 0; i = search.queue[i].parent) path.push_back(i);
    for (auto i = path.rbegin(); i != path.rend(); ++i) {
        const auto& step = search.queue[*i];
        const Pair& before = *search.queue[step.parent].pair;
        std::cout << before << " changed=" << step.changed << " R=" << step.a
                  << " S=" << step.b << " g=" << step.bridge << " -> " << *step.pair << '\n';
    }
}

static bool edge(const Pair& a, const Pair& b, int height, bool full) {
    return !products(a, height, full, [&](const Pair& next, int, const Word&, const Word&,
                                    const Word&) { return next != b; });
}

int main() {
    const Pair start{relation("Xyyx", "yyy"), relation("Yxxy", "xxx")};
    const Pair target{relation("xyx", "yxy"), relation("xxx", "yyyy")};
    const Pair minus{relation("Xyyx", "yyy"), reduce(inverse(Word("x")) + "yxxYXX", false)};
    Pair inverted_y = minus;
    for (Word& word : inverted_y) {
        for (char& c : word)
            if (c == 'Y' || c == 'y') c = inverse(c);
    }
    const Pair a = canonical(start), b = canonical(target);
    require(canonical(inverted_y) == a, "minus-to-symmetric map");
    const Word shehper = reduce(inverse(Word("x")) + "XXYxxy", false);
    require(shehper == "XXXYxxy" && canonical({start[0], shehper}) == a,
            "Shehper symmetric word");
    require(a != b, "distinct native endpoints");
    const auto orbit = signed_orbit(b);
    require(orbit.count(b) && !orbit.count(a), "distinct signed orbit");
    std::cout << "P_minus " << minus << " invert_y " << inverted_y << "\nP1 "
              << start << " canonical " << a << "\nAK3 " << target << " canonical " << b
              << "\nAK3 signed orbit";
    for (const Pair& element : orbit) std::cout << ' ' << element;
    std::cout << '\n';

    const Pair long_pair = canonical({"xyxYXY", "y"}), short_pair = canonical({"x", "y"});
    require(edge(long_pair, short_pair, 7, false) && !edge(short_pair, long_pair, 7, false),
            "one-way rotation regression");
    require(edge(long_pair, short_pair, 7, true) && edge(short_pair, long_pair, 7, true)
            && !edge(short_pair, long_pair, 6, true),
            "full reverse regression");
    require(reduce("xyxYXYy", true) == "x", "regression forward product");
    require("x" + Word("yx") + "Y" + inverse(Word("yx")) == "xyxYXY",
            "regression inverse bridge");
    std::cout << "reverse regression checked\n";

    const auto a18 = search(a, b, orbit, 18, false, Clock::time_point::max());
    const auto b18 = search(b, a, {}, 18, false, Clock::time_point::max());
    size_t intersection = 0;
    for (const auto& [pair, index] : a18.indices)
        intersection += b18.indices.count(pair);
    print_result(a18, 18, "rotation P1");
    print_result(b18, 18, "rotation AK3");
    std::cout << "rotation intersection=" << intersection << std::endl;

    const auto begin = Clock::now();
    const auto deadline = begin + std::chrono::seconds(200);
    for (int height : {18, 20, 22, 24, 26, 28}) {
        const auto replay = search(a, b, orbit, height, true, deadline);
        print_result(replay, height, "full P1");
        if (replay.orbit) print_path(replay);
        if (replay.stop != "complete") break;
    }
    std::cout << "full elapsed_seconds="
              << std::chrono::duration<double>(Clock::now() - begin).count() << '\n';
}
