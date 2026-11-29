// Appended to the frozen E19 declarations by e23_k3_control.py.
int main() {
    check_regression();
    check_orbit_regression();
    const State seed = {"XyyyxYYYY", "XYxxY"};
    const State canonical_seed = canonical_state(seed);
    const auto begin = Clock::now();
    const auto deadline = begin + std::chrono::seconds(180);
    const auto elapsed = [&]() {
        return std::chrono::duration<double>(Clock::now() - begin).count();
    };

    // E20's AK prefix already hit the exact other endpoint. Reproduce that
    // hit directly before running the separate component comparison.
    Level control = explore(native_target, 22, 80'000, deadline,
                            [&](const State& state, std::size_t) {
                                return state == canonical_seed;
                            });
    control.elapsed_seconds = elapsed();
    if (control.status != "orbit_hit" || control.vertices.back().state != canonical_seed) {
        throw std::logic_error("expected exact control endpoint not reproduced");
    }
    control.status = "exact_seed_hit";

    std::unordered_map<State, std::size_t, StateHash> seed_keys;
    seed_keys.reserve(15'000);
    Level seed_component = explore(seed, 18, 15'000, deadline,
                                   [&](const State& state, std::size_t id) {
                                       seed_keys.try_emplace(orbit_key(state).words, id);
                                       return false;
                                   });
    seed_component.elapsed_seconds = elapsed();

    std::optional<Match> first_match;
    std::size_t state_keys_compared = 0;
    std::size_t matching_p1_states = 0;
    std::unordered_map<State, std::size_t, StateHash> shared_keys;
    Level p1 = explore(source, 24, p1_cap, deadline,
                       [&](const State& state, std::size_t id) {
                           const State key = orbit_key(state).words;
                           ++state_keys_compared;
                           const auto found = seed_keys.find(key);
                           if (found == seed_keys.end()) return false;
                           ++matching_p1_states;
                           shared_keys.try_emplace(key, id);
                           if (!first_match) first_match = Match{id, found->second, key};
                           return false;
                       });
    p1.elapsed_seconds = elapsed();

    std::cout << "{\n  \"task\": \"SP4-CERT-E23\",\n  \"input_revision\": \"7088ed5 + CERT-E16–E20\",\n"
              << "  \"seed_input\": ";
    print_state(seed);
    std::cout << ",\n  \"ak_input\": ";
    print_state(native_target);
    std::cout << ",\n  \"p1_input\": ";
    print_state(source);
    std::cout << ",\n  \"control_search\":\n";
    print_level(control);
    std::cout << ",\n  \"ak_to_seed_canonical_path\": ";
    print_path(control, control.vertices.size() - 1);
    std::cout << ",\n  \"seed_component\":\n";
    print_level(seed_component);
    std::cout << ",\n  \"p1_component\":\n";
    print_level(p1);
    std::cout << ",\n  \"distinct_seed_keys\": " << seed_keys.size()
              << ",\n  \"p1_state_keys_compared\": " << state_keys_compared
              << ",\n  \"matching_p1_states\": " << matching_p1_states
              << ",\n  \"shared_keys\": " << shared_keys.size()
              << ",\n  \"first_witness\": ";
    if (first_match) verify_and_print_match(p1, seed_component, *first_match);
    else std::cout << "null";
    std::cout << "\n}\n";
}
