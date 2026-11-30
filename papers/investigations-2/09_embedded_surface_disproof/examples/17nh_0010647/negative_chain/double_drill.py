"""Check the direct #12-to-b transfer by simultaneous drilling on K(0)."""
import argparse
import json
from pathlib import Path
import sys

import snappy

PARENT = Path(__file__).resolve().parents[3]
MARKINGS = PARENT / "numerics/codex/friend_markings"
sys.path.insert(0, str(MARKINGS))
from replay import fill, peripheral_maps


def positive_meridian(pd_exterior, geometric_exterior):
    maps = peripheral_maps(pd_exterior, geometric_exterior)
    slopes = set()
    for iso in maps:
        ((a, b), (c, d)), = iso["matrices"]
        if a * d - b * c == 1 and (b, d) in [(1, 0), (-1, 0)] and abs(c) == 1:
            slopes.add((a*c, 1))
    assert len(slopes) == 1, maps
    return slopes.pop(), maps


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=int, default=3711)
    args = parser.parse_args()
    sys.setrecursionlimit(max(20000, sys.getrecursionlimit()))
    snappy.set_rand_seed(args.seed)
    data = PARENT / "numerics/claude/esd_friends/out"
    rows = {r["index"]: r for r in json.loads((data / "friends_17nh10647_L5.0.json").read_text())}
    pds = json.loads((data / "pipeline_17nh10647.json").read_text())
    # Start at the signed blue knot, independently of either green PD's triangulation.
    seed = snappy.Link(json.loads((MARKINGS / "hexagon/K_17nh_0010647_PD.txt").read_text())).exterior()
    endpoints = [snappy.Link(pds["12"]["pd"]).exterior(),
                 snappy.Link(json.loads((MARKINGS / "hexagon/friend_K1_PD.txt").read_text())).exterior()]
    errors = []
    for attempt in range(20):
        zero = seed.copy()
        zero.randomize()
        zero.dehn_fill((0, 1))
        try:
            spectrum = zero.length_spectrum(2.92, grouped=False, include_words=True)
            words = []
            for index in (12, 48):
                length = complex(*rows[index]["length"])
                hits = [g["word"] for g in spectrum if abs(complex(g["length"]) - length) < 1e-7]
                word, = hits
                words.append(word)
            drilled = zero.drill_words(words, bits_prec=120)
            assert drilled.num_cusps() == 3
            assert list(drilled.cusp_info("filling")) == [(0, 1), (0, 0), (0, 0)]
            link = snappy.Manifold(drilled.filled_triangulation())
            a_exterior = fill(link, (1, 0), 1)
            b_exterior = fill(link, (1, 0), 0)
            a_meridian, a_maps = positive_meridian(endpoints[0], a_exterior)
            b_meridian, b_maps = positive_meridian(endpoints[1], b_exterior)
            lift = fill(link, a_meridian, 0)
            group = lift.fundamental_group()
            generator, = group.generators()
            assert group.relators() == []
            words_on_lift = list(group.peripheral_curves()[0])
            mu, parallel = [w.count(generator) - w.count(generator.upper()) for w in words_on_lift]
            assert abs(mu) == 1
            longitude = (-parallel // mu, 1)
            k = b_meridian[0] - longitude[0]
            a_filled = a_exterior.copy()
            a_filled.dehn_fill(a_meridian)
            assert a_filled.fundamental_group().num_generators() == 0
            print(json.dumps(dict(snappy=snappy.__version__, seed=args.seed, attempt=attempt,
                  input_indices=[12, 48], two_core_words=words, precision_bits=120,
                  seed_zero=zero.triangulation_isosig(), drilled_link=link.triangulation_isosig(),
                  marked_pd_to_refill_maps=[a_maps, b_maps], meridians=[a_meridian, b_meridian],
                  source_s3_group_generators=[], lift_presentation=[list(group.generators()), []],
                  lift_peripheral_words=words_on_lift, exponents=[mu, parallel],
                  lift_null_longitude=longitude, framing=k), indent=2))
            return
        except (ValueError, RuntimeError, ArithmeticError) as err:
            errors.append(str(err))
    raise RuntimeError(errors)


if __name__ == "__main__":
    main()
