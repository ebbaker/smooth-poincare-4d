// CERT-E08: exact connected oriented surface search in the two-petal rose.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <memory>
#include <sstream>
#include <stdexcept>
#include <string>
#include <string_view>
#include <sys/resource.h>
#include <vector>

namespace {
constexpr uint64_t MiB = 1024 * 1024;
constexpr uint64_t StateLimit = 12'000'000;
constexpr uint64_t VisitLimit = 180'000'000;
constexpr uint64_t DataLimit = 512 * MiB;
using Clock = std::chrono::steady_clock;

struct Limit : std::runtime_error {
    using std::runtime_error::runtime_error;
};

uint64_t peak_rss() {
    struct rusage usage {};
    if (getrusage(RUSAGE_SELF, &usage) != 0) {
        throw std::runtime_error("getrusage failed");
    }
#ifdef __APPLE__
    return usage.ru_maxrss;
#else
    return static_cast<uint64_t>(usage.ru_maxrss) * 1024;
#endif
}

int index(char c) {
    switch (c) {
        case 'x': return 0;
        case 'X': return 1;
        case 'y': return 2;
        case 'Y': return 3;
        default: throw std::invalid_argument("not a rose edge letter");
    }
}

char inverse(char c) {
    return "XxYy"[index(c)];
}

struct Row {
    int x = 0;
    int y = 0;
    bool zero() const { return x == 0 && y == 0; }
    Row& operator+=(Row rhs) {
        x += rhs.x;
        y += rhs.y;
        return *this;
    }
};

struct Boundary {
    std::string word;
    Row row;
};
using State = std::vector<Boundary>;

size_t least_rotation(std::string_view word) {
    // Booth's elimination of losing rotations, with no identification by inversion.
    const size_t n = word.size();
    size_t i = 0, j = 1, k = 0;
    while (i < n && j < n && k < n) {
        const char a = word[(i + k) % n], b = word[(j + k) % n];
        if (a == b) {
            ++k;
            continue;
        }
        if (a > b) {
            i += k + 1;
            if (i <= j) i = j + 1;
        } else {
            j += k + 1;
            if (j <= i) j = i + 1;
        }
        k = 0;
    }
    return std::min(i, j);
}

Boundary necklace(std::string_view word) {
    std::string reduced;
    reduced.reserve(word.size());
    for (char c : word) {
        if (!reduced.empty() && reduced.back() == inverse(c)) {
            reduced.pop_back();
        } else {
            reduced.push_back(c);
        }
    }
    size_t lo = 0, hi = reduced.size();
    while (lo + 1 < hi && reduced[lo] == inverse(reduced[hi - 1])) {
        ++lo;
        --hi;
    }
    reduced = reduced.substr(lo, hi - lo);
    if (reduced.empty()) return {};
    const size_t start = least_rotation(reduced);
    std::rotate(reduced.begin(), reduced.begin() + start, reduced.end());
    Row row;
    for (char c : reduced) {
        row.x += (c == 'x') - (c == 'X');
        row.y += (c == 'y') - (c == 'Y');
    }
    return {std::move(reduced), row};
}

void append(State& state, const Boundary& boundary) {
    if (!boundary.word.empty()) state.push_back(boundary);
}

void sort_state(State& state) {
    std::sort(state.begin(), state.end(), [](const Boundary& a, const Boundary& b) {
        if (a.word.size() != b.word.size()) return a.word.size() < b.word.size();
        return a.word < b.word;
    });
}

bool inverse_pair(const State& state) {
    if (state.size() != 2 || state[0].word.size() != state[1].word.size()) return false;
    std::string inv;
    for (auto it = state[0].word.rbegin(); it != state[0].word.rend(); ++it) {
        inv.push_back(inverse(*it));
    }
    return necklace(inv).word == state[1].word;
}

std::string key_for(const State& state, int genus) {
    // One genus byte, then three bits per letter or circle separator.
    std::string key(1, static_cast<char>(genus));
    unsigned bits = 0, used = 0;
    const auto put = [&](unsigned value) {
        bits |= value << used;
        used += 3;
        if (used >= 8) {
            key.push_back(static_cast<char>(bits & 255));
            bits >>= 8;
            used -= 8;
        }
    };
    for (const auto& boundary : state) {
        for (char c : boundary.word) put(index(c) + 1);
        put(5);
    }
    if (used) key.push_back(static_cast<char>(bits));
    return key;
}

uint64_t hash_key(const std::string& key) {
    uint64_t value = 14695981039346656037ULL;
    for (unsigned char byte : key) {
        value ^= byte;
        value *= 1099511628211ULL;
    }
    value ^= value >> 33;
    value *= 0xff51afd7ed558ccdULL;
    return value ^ (value >> 33);
}

class FailureMemo {
    // Full keys in a bounded arena. The hash only locates a candidate key.
    static constexpr size_t Slots = 1U << 24;
    static constexpr size_t Bytes = 296 * MiB;
    std::unique_ptr<uint64_t[]> hashes{new uint64_t[Slots]};
    std::unique_ptr<uint32_t[]> offsets{new uint32_t[Slots]()};
    std::unique_ptr<char[]> storage{new char[Bytes]};
    uint32_t next = 1;

    size_t locate(const std::string& key, uint64_t hash) const {
        size_t slot = hash & (Slots - 1);
        while (offsets[slot] != 0) {
            const char* record = storage.get() + offsets[slot];
            if (hashes[slot] == hash && static_cast<unsigned char>(*record) == key.size()
                    && std::memcmp(record + 1, key.data(), key.size()) == 0) {
                return slot;
            }
            slot = (slot + 1) & (Slots - 1);
        }
        return slot;
    }

public:
    size_t count = 0;

    bool contains(const std::string& key, uint64_t hash) const {
        return offsets[locate(key, hash)] != 0;
    }

    void insert(const std::string& key, uint64_t hash) {
        if (key.size() > 255) throw std::logic_error("unexpected key length on frozen inputs");
        if (next + 1 + key.size() > Bytes) throw Limit("memo storage");
        const size_t slot = locate(key, hash);
        if (offsets[slot] != 0) return;
        offsets[slot] = next;
        hashes[slot] = hash;
        storage[next++] = static_cast<char>(key.size());
        std::memcpy(storage.get() + next, key.data(), key.size());
        next += key.size();
        ++count;
    }

    uint32_t bytes() const { return next - 1; }
};

std::string describe(const State& state, int genus) {
    std::string result = "g=" + std::to_string(genus) + " [";
    for (size_t i = 0; i < state.size(); ++i) {
        if (i) result += ' ';
        result += state[i].word;
    }
    result += ']';
    return result;
}

struct Position {
    size_t circle = 0;
    size_t letter = 0;
};

struct Choice {
    Position first;
    std::vector<Position> mates;
};

Choice choose_letter(const State& state) {
    std::array<size_t, 4> counts{};
    for (const auto& boundary : state) {
        for (char c : boundary.word) ++counts[index(c)];
    }
    Position first;
    size_t smallest = SIZE_MAX;
    for (size_t i = 0; i < state.size(); ++i) {
        for (size_t j = 0; j < state[i].word.size(); ++j) {
            const size_t count = counts[index(inverse(state[i].word[j]))];
            if (count < smallest) {
                smallest = count;
                first = {i, j};
            }
        }
    }
    const char mate = inverse(state[first.circle].word[first.letter]);
    Choice choice{first, {}};
    choice.mates.reserve(smallest);
    // Test all distinct-circle matches first, then all same-circle matches.
    for (size_t i = 0; i < state.size(); ++i) {
        if (i == first.circle) continue;
        for (size_t j = 0; j < state[i].word.size(); ++j) {
            if (state[i].word[j] == mate) choice.mates.push_back({i, j});
        }
    }
    for (size_t j = 0; j < state[first.circle].word.size(); ++j) {
        if (state[first.circle].word[j] == mate) choice.mates.push_back({first.circle, j});
    }
    return choice;
}

std::string remainder(const std::string& word, size_t position) {
    return word.substr(position + 1) + word.substr(0, position);
}

std::string coordinates(Position first, Position mate) {
    return "(" + std::to_string(first.circle) + "," + std::to_string(first.letter)
         + ")-(" + std::to_string(mate.circle) + "," + std::to_string(mate.letter) + ")";
}

class Search {
    const Clock::time_point started = Clock::now();
    FailureMemo memo;
    std::vector<std::string> proof;
    uint64_t states = 0;
    uint64_t visits = 0;
    uint64_t hits = 0;
    size_t root_mates = 0;
    size_t completed_root_mates = 0;

    void check_limits() const {
        if (Clock::now() - started >= std::chrono::seconds(120)) throw Limit("wall time");
        if (peak_rss() > DataLimit) throw Limit("peak RSS");
    }

    void visit() {
        if (visits == VisitLimit) throw Limit("transition/partition visits");
        ++visits;
        if ((visits & 4095) == 0) check_limits();
    }

    bool joined(const State& state, int genus, Position first, Position mate) {
        State child;
        for (size_t i = 0; i < state.size(); ++i) {
            if (i != first.circle && i != mate.circle) child.push_back(state[i]);
        }
        append(child, necklace(remainder(state[first.circle].word, first.letter)
                             + remainder(state[mate.circle].word, mate.letter)));
        sort_state(child);
        if (!solve(child, genus)) return false;
        proof.push_back(describe(state, genus) + " join " + coordinates(first, mate));
        return true;
    }

    bool split(const State& state, int genus, Position first, Position mate) {
        const auto& word = state[first.circle].word;
        const std::string tail = remainder(word, first.letter);
        const size_t where = (mate.letter + word.size() - first.letter - 1) % word.size();
        const auto arc1 = necklace(tail.substr(0, where));
        const auto arc2 = necklace(tail.substr(where + 1));
        State rest;
        for (size_t i = 0; i < state.size(); ++i) {
            if (i != first.circle) rest.push_back(state[i]);
        }
        if (genus > 0) {
            visit();
            State child = rest;
            append(child, arc1);
            append(child, arc2);
            sort_state(child);
            if (solve(child, genus - 1)) {
                proof.push_back(describe(state, genus) + " nonseparating " + coordinates(first, mate));
                return true;
            }
        }
        // Bit i assigns rest[i] to the first component. The two arcs fix its identity.
        for (size_t part = 0; part < (size_t{1} << rest.size()); ++part) {
            visit();
            Row sum = arc1.row;
            for (size_t i = 0; i < rest.size(); ++i) {
                if (part & (size_t{1} << i)) sum += rest[i].row;
            }
            // The parent exponent row is zero, so the other piece has row -sum.
            if (!sum.zero()) continue;
            State left, right;
            append(left, arc1);
            append(right, arc2);
            for (size_t i = 0; i < rest.size(); ++i) {
                (part & (size_t{1} << i) ? left : right).push_back(rest[i]);
            }
            sort_state(left);
            sort_state(right);
            for (int left_genus = 0; left_genus <= genus; ++left_genus) {
                visit();
                const size_t checkpoint = proof.size();
                if (solve(left, left_genus) && solve(right, genus - left_genus)) {
                    proof.push_back(describe(state, genus) + " separating " + coordinates(first, mate)
                                  + " partition=" + std::to_string(part)
                                  + " left_g=" + std::to_string(left_genus));
                    return true;
                }
                proof.resize(checkpoint);
            }
        }
        return false;
    }

    bool solve(const State& state, int genus, bool root = false) {
        const std::string key = key_for(state, genus);
        const uint64_t hash = hash_key(key);
        if (memo.contains(key, hash)) {
            ++hits;
            return false;
        }
        if (states == StateLimit) throw Limit("memo-miss states");
        ++states;
        if ((states & 1023) == 1) check_limits();
        if (state.empty() || inverse_pair(state)) {
            proof.push_back(describe(state, genus) + (state.empty() ? " constant" : " annulus"));
            return true;
        }
        Row sum;
        for (const auto& boundary : state) sum += boundary.row;
        if (sum.zero() && (genus > 0 || state.size() > 2)) {
            const Choice choice = choose_letter(state);
            if (root) root_mates = choice.mates.size();
            for (Position mate : choice.mates) {
                visit();
                const bool accepted = choice.first.circle == mate.circle
                                      ? split(state, genus, choice.first, mate)
                                      : joined(state, genus, choice.first, mate);
                if (root) ++completed_root_mates;
                if (accepted) return true;
            }
        }
        memo.insert(key, hash);
        return false;
    }

public:
    int run(const State& state, int genus) {
        std::ostringstream report;
        std::string outcome;
        try {
            outcome = solve(state, genus, true) ? "YES" : "NO";
            check_limits();
        } catch (const Limit& limit) {
            outcome = "CAP " + std::string(limit.what());
        }
        report << outcome << '\n' << describe(state, genus) << '\n';
        report << "memo_misses=" << states << " visits=" << visits << " memo_hits=" << hits
               << " memo_failures=" << memo.count << " key_bytes=" << memo.bytes()
               << " root_mates_completed=" << completed_root_mates << '/' << root_mates
               << " elapsed_s=" << std::chrono::duration<double>(Clock::now() - started).count()
               << " peak_rss_bytes=" << peak_rss() << '\n';
        if (outcome == "YES") {
            report << "Witness (children precede their parent)\n";
            for (const auto& line : proof) report << line << '\n';
        }
        const std::string text = report.str();
        if (text.size() > MiB) {
            std::cout << "CAP output bytes\n";
            return 2;
        }
        std::cout << text;
        return outcome.starts_with("CAP") ? 2 : 0;
    }
};
}

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    const int genus = std::stoi(argv[1]);
    if (genus < 0 || genus > 2) return 1;
    State state;
    for (int i = 2; i < argc; ++i) append(state, necklace(argv[i]));
    sort_state(state);
    return Search().run(state, genus);
}
