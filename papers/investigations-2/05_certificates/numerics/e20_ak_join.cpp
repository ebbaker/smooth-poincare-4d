// CERT-E20 target-side traversal using the frozen E16 neighbor generator.
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main frozen_e16_main
#include "e16_n2_height.cpp"
#undef main
#pragma GCC diagnostic pop

namespace {
constexpr int height_limit = 22;
constexpr std::size_t join_state_cap = 80'000;
constexpr int traversal_seconds_cap = 240;

Level run_target_component() {
    Level level{height_limit, {}};
    level.vertices.reserve(join_state_cap);
    std::unordered_map<State, std::size_t, StateHash> visited;
    visited.reserve(join_state_cap);
    SignedRotations rotations;
    const State start = canonical_state(native_target);
    visited.emplace(start, 0);
    level.vertices.push_back({start, no_parent, 0, {}, {}, {}, {}});
    const auto deadline = Clock::now() + std::chrono::seconds(traversal_seconds_cap);
    for (std::size_t index = 0; index < level.vertices.size(); ++index) {
        const State& from = level.vertices[index].state;
        const auto emit = [&](std::size_t unchanged, const Word& r, const Word& s,
                              const Word& connector, const Word& product) {
            if (Clock::now() >= deadline) {
                level.status = "seconds_cap";
                return false;
            }
            ++level.emissions;
            if (product.empty()) throw std::logic_error("unimodular exponent matrix lost");
            State next = ordered_pair(canonical_word(product), from[unchanged]);
            if (!visited.emplace(next, level.vertices.size()).second) return true;
            level.vertices.push_back({std::move(next), index, unchanged, r, s, connector, product});
            if (level.vertices.size() == join_state_cap) {
                level.status = "state_cap";
                return false;
            }
            return true;
        };
        if (!neighbors(from, height_limit, true, rotations, emit)) break;
        ++level.expanded;
    }
    return level;
}
}  // namespace

int main() {
    check_regression();
    const Level component = run_target_component();
    std::cout << component.status << ',' << component.vertices.size() << ','
              << component.expanded << ',' << component.emissions << ',' << std::hex
              << state_digest(component.vertices) << std::dec << '\n';
    for (const auto& vertex : component.vertices) {
        const auto& pair = vertex.state;
        if (vertex.parent == no_parent) {
            std::cout << pair[0] << ',' << pair[1] << '\n';
            continue;
        }
        std::cout << pair[0] << ',' << pair[1] << ',' << vertex.parent << ',' << vertex.unchanged
                  << ',' << vertex.r << ',' << vertex.s << ',' << vertex.connector << ','
                  << vertex.cyclic_product << '\n';
    }
    return 0;
}
