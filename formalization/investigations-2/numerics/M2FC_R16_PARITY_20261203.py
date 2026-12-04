"""Read the later B50 even and odd pairs on physical signed movies.

3 December 2026 for Edward B. Baker III with OpenAI Codex assistance.
Source B50/E96/E97/E99, E93 and 19 R09 earlier fibers. Independent
serving variant and realized effort unavailable.
"""
import json

from M2FC_R16_ALL_INDICES_20261203 import HERE, SCIENCE, marked_presentation, read_index
from M2FC_R16_PAIRED_PERIPHERAL_20261203 import closure_size
from m2c_e80_replay import PALETTE, digest


def main():
    old = marked_presentation(0)
    formal = json.loads((HERE / "M2FC_R16_EARLIER_FIBER_20261203.json").read_text())
    master = json.loads((SCIENCE / "m2c_e93_replay.json").read_text())
    seven = json.loads((SCIENCE / "m2c_e96_candidates.json").read_text())
    even = [formal["B43_restoration"]["witness"]["assignment"], master["restoration"]["witness"]["assignment"]]
    odd = [seven["E97"], seven["E99"]]
    results = []
    for n in [-7, -2, -1, 0, 1, 2, 7, 8]:
        vectors, base, longitudes = (odd, 7, [1, 2]) if n % 2 else (even, 0, [0, 2])
        reads = [read_index(old, n, v, base, 2) for v in vectors]
        assert [row["native_longitude"] for row in reads] == longitudes
        meridians = tuple(PALETTE[row["native_meridian"]] for row in reads)
        pair_l = tuple(PALETTE[j] for j in longitudes)
        assert closure_size([meridians, pair_l]) == 9
        # The positive root and the 31 initial page tracks miss every insertion box.
        generators = [tuple(PALETTE[v[i]] for v in vectors) for i in [0, *range(30, 61)]]
        assert closure_size(generators) == 3600
        results.append(dict(index=n, source=base, compact_hashes=[digest(v) for v in vectors],
                            readbacks=reads, paired_image_size=3600, torus_image_size=9))
    print(json.dumps(results, indent=2))


if __name__ == "__main__":
    main()
