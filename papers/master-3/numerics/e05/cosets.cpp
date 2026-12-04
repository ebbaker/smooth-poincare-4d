// Bounded two-ended coset enumeration of the trivial subgroup.
// clang++ -std=c++17 -O2 cosets.cpp -o /tmp/sp4-e05-cosets
// python3 -B diagram.py --cosets | /tmp/sp4-e05-cosets 5000
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

using Word = std::vector<int>;

class Enumeration {
    int columns;
    int limit;
    std::vector<int> parent;
    std::vector<std::vector<int>> table;

    int root(int x) {
        if (parent[x] != x) parent[x] = root(parent[x]);
        return parent[x];
    }

    int add() {
        if (static_cast<int>(parent.size()) == limit) throw std::length_error("cap");
        int x = static_cast<int>(parent.size());
        parent.push_back(x);
        table.emplace_back(columns, -1);
        return x;
    }

    int step(int x, int g) {
        int y = table[root(x)][g];
        return y == -1 ? -1 : root(y);
    }

    void merge(int a, int b) {
        std::vector<std::pair<int, int>> conflicts{{a, b}};
        while (!conflicts.empty()) {
            auto [first, second] = conflicts.back();
            conflicts.pop_back();
            first = root(first);
            second = root(second);
            if (first == second) continue;
            if (first > second) std::swap(first, second);
            parent[second] = first;
            for (int g = 0; g < columns; ++g) {
                int old = table[second][g];
                int &edge = table[first][g];
                if (old == -1) continue;
                if (edge == -1) edge = old;
                else conflicts.emplace_back(edge, old);
            }
        }
    }

    void impose(int a, int g, int b) {
        int old = step(a, g);
        if (old != -1) merge(old, b);
        int inverse = step(b, g ^ 1);
        if (inverse != -1) merge(inverse, a);
        a = root(a);
        b = root(b);
        table[a][g] = b;
        table[b][g ^ 1] = a;
    }

    void scan(int x, const Word &word) {
        int a = root(x);
        int b = a;
        size_t left = 0;
        size_t right = word.size();
        while (left < right) {
            int c = step(a, word[left]);
            if (c == -1) break;
            a = c;
            ++left;
        }
        while (left < right) {
            int c = step(b, word[right - 1] ^ 1);
            if (c == -1) break;
            b = c;
            --right;
        }
        if (left == right) {
            merge(a, b);
            return;
        }
        while (right - left > 1) {
            int c = add();
            impose(a, word[left], c);
            a = c;
            ++left;
        }
        impose(a, word[left], b);
    }

public:
    Enumeration(int generators, int cap) : columns(2 * generators), limit(cap) {
        add();
    }

    // On completion, every relation is checked on the entire permutation action.
    void run(const std::vector<Word> &relators) {
        for (int x = 0; x < static_cast<int>(table.size()); ++x) {
            if (root(x) != x) continue;
            for (const Word &word : relators) scan(x, word);
            for (int g = 0; g < columns; ++g) {
                if (step(x, g) == -1) impose(x, g, add());
            }
        }
        for (int x = 0; x < static_cast<int>(table.size()); ++x) {
            if (root(x) != x) continue;
            for (int g = 0; g < columns; ++g) {
                int y = step(x, g);
                if (y == -1 || step(y, g ^ 1) != x)
                    throw std::logic_error("incomplete permutation");
            }
            for (const Word &word : relators) {
                int y = x;
                for (int g : word) y = step(y, g);
                if (y != x) throw std::logic_error("nontrivial relator");
            }
        }
    }

    int size() {
        int count = 0;
        for (int x = 0; x < static_cast<int>(parent.size()); ++x)
            count += root(x) == x;
        return count;
    }

    int allocated() const { return static_cast<int>(table.size()); }

    // Search for an involution and a cyclic subgroup of index two on which it
    // acts by inversion. Record the words whenever that exact test succeeds.
    std::pair<Word, Word> dihedral() {
        int n = size();
        if (n <= 2 || n % 4 != 2) return {};
        std::vector<int> previous(parent.size(), -1), via(parent.size(), -1);
        std::vector<int> queue{0};
        previous[0] = 0;
        for (size_t k = 0; k < queue.size(); ++k) {
            int x = queue[k];
            for (int g = 0; g < columns; ++g) {
                int y = step(x, g);
                if (previous[y] == -1) {
                    previous[y] = x;
                    via[y] = g;
                    queue.push_back(y);
                }
            }
        }
        auto get_word = [&](int x) {
            Word word;
            while (x != 0) {
                word.push_back(via[x]);
                x = previous[x];
            }
            std::reverse(word.begin(), word.end());
            return word;
        };
        auto apply = [&](int x, const Word &word) {
            for (int g : word) x = step(x, g);
            return x;
        };
        for (size_t k = 1; k < queue.size(); ++k) {
            Word rotation = get_word(queue[k]);
            int order = 1;
            int x = queue[k];
            while (x != 0 && order < n/2) {
                ++order;
                x = apply(x, rotation);
            }
            if (x != 0 || order != n/2) continue;
            for (int y : queue) {
                if (y == 0) continue;
                Word reflection = get_word(y);
                if (apply(y, reflection) != 0) continue;
                int z = apply(apply(y, rotation), reflection);
                if (apply(z, rotation) == 0) return {rotation, reflection};
            }
        }
        return {};
    }
};

int main(int argc, char **argv) {
    int cap = argc > 1 ? std::stoi(argv[1]) : 5000;
    std::string name;
    int p, q, generators, count;
    while (std::cin >> name >> p >> q >> generators >> count) {
        std::vector<Word> relators(count);
        for (Word &word : relators) {
            int length;
            if (!(std::cin >> length) || length < 0) return 1;
            while (length-- > 0) {
                int letter;
                if (!(std::cin >> letter) || letter == 0 || std::abs(letter) > generators)
                    return 1;
                word.push_back(2 * (std::abs(letter) - 1) + (letter < 0));
            }
        }
        Enumeration enumeration(generators, cap);
        try {
            enumeration.run(relators);
            std::cout << name << ' ' << p << ' ' << q << ' '
                      << enumeration.size() << ' ' << enumeration.allocated();
            if (std::abs(q) == 1) {
                auto [rotation, reflection] = enumeration.dihedral();
                for (const Word &word : {rotation, reflection}) {
                    std::cout << ' ';
                    for (int g : word) std::cout << (g/2+1) * ((g & 1) ? -1 : 1) << ',';
                }
            }
            std::cout << '\n';
        } catch (const std::length_error &) {
            std::cout << name << ' ' << p << ' ' << q << " cap " << cap << '\n';
        }
    }
}
