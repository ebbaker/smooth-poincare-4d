// Compare the frozen CERT-E23 seed using the independent CERT-E21 engine.
#define SP4_CERT_E21_EMBEDDED
#include "e21_join_replay.cpp"

int main(int argc, char** argv) {
    const Pair seed{"XyyyxYYYY", "XYxxY"};
    if (argc == 2 && std::string_view(argv[1]) == "--discovery") {
        const auto prefix = frozen_prefix();
        const auto found = std::find(prefix.queue.begin(), prefix.queue.end(), canonical(seed));
        require(found != prefix.queue.end(), "missing K3 in the frozen E20 prefix");
        const auto index = found - prefix.queue.begin();
        print_graph("E20 prefix", prefix);
        std::cout << "K3 index " << index << ' ' << (*found)[0] << ',' << (*found)[1] << '\n';
        require(index == 2978, "K3 discovery index differs");
        Component initial_discoveries;
        initial_discoveries.queue.assign(prefix.queue.begin(), found + 1);
        const auto initial_digest = digest(initial_discoveries);
        std::cout << "through K3 " << std::hex << initial_digest << std::dec << '\n';
        require(initial_digest == UINT64_C(0x377105c52befcbe0), "prefix through K3 differs");
        return 0;
    }
    const bool ak_only = argc == 2 && std::string_view(argv[1]) == "--ak-overlap";
    require(argc == 1 || ak_only, "expected no arguments, --discovery or --ak-overlap");
    const auto seed_graph = full_component(seed, 18, 15'000);
    print_graph("K3", seed_graph);
    require(seed_graph.expanded == seed_graph.queue.size(), "seed component reached its cap");

    std::map<Matrix, Pair> bases;
    std::set<Pair> seed_keys;
    for (const Pair& pair : seed_graph.queue) seed_keys.insert(orbit_key(pair, bases));
    const auto ak_graph = full_component(ak, 18, 10'000);
    print_graph("AK", ak_graph);
    require(ak_graph.expanded == ak_graph.queue.size(), "AK component reached its cap");
    std::set<Pair> ak_keys;
    for (const Pair& pair : ak_graph.queue) ak_keys.insert(orbit_key(pair, bases));
    size_t shared_ak_keys = 0;
    for (const Pair& key : seed_keys) shared_ak_keys += ak_keys.count(key);
    std::cout << "AK keys " << ak_keys.size() << " shared_seed_keys " << shared_ak_keys
              << " additional_seed_keys " << seed_keys.size() - shared_ak_keys << '\n';
    if (ak_only) return 0;

    const auto native_graph = full_component(p1, 24, 300'000);
    print_graph("P1", native_graph);
    require(native_graph.expanded == native_graph.queue.size(), "native component reached its cap");
    std::set<Pair> native_keys;
    size_t matching_vertices = 0;
    for (const Pair& pair : native_graph.queue) {
        auto key = orbit_key(pair, bases);
        matching_vertices += seed_keys.count(key);
        native_keys.insert(std::move(key));
    }
    size_t matching_keys = 0;
    for (const Pair& key : native_keys) matching_keys += seed_keys.count(key);
    std::cout << "keys " << seed_keys.size() << ' ' << native_keys.size() << ' '
              << "matching_keys " << matching_keys << " matching_P1_vertices "
              << matching_vertices << '\n';
    return 0;
}
