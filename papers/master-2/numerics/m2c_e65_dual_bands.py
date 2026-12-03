"""Check the E65 saddle specialization of the frozen B44 marked export.

From papers/master-2/numerics, pipe `python3 m2c_b44_exterior.py --export`
to this script. This algebraic replay takes the dual paths from the written E65
argument and does not import the producer or evaluate any representations.
"""

import hashlib
import json
from pathlib import Path
import sys


def inverse(word):
    return tuple(-letter for letter in reversed(word))


def multiply(*words):
    result = []
    for word in words:
        for letter in word:
            if result and result[-1] == -letter:
                result.pop()
            else:
                result.append(letter)
    return tuple(result)


def check_station(row, events, generators, root):
    track = row["station"] + 1
    sign = row["sign"]
    incoming, outgoing = ("B", "A") if sign == 1 else ("A", "B")
    current = dict(generators, L=inverse(root), R=root, A=root, B=inverse(root))
    station_longitudes = {0: (), 1: ()}
    for upper, lower, power in events:
        factor = current[lower] if power == 1 else inverse(current[lower])
        current[upper] = multiply(factor, current[upper], inverse(factor))
        if upper in station_longitudes:
            station_longitudes[upper] = multiply(factor, station_longitudes[upper])

    letter_names = {"x": 1, "X": -1, "y": 2, "Y": -2}
    basing = tuple(letter_names[letter] for letter in row["basing"])
    root_at_donor = multiply(inverse(basing), root, basing)
    oriented_donor = root_at_donor if sign == 1 else inverse(root_at_donor)
    assert all(not word for word in station_longitudes.values())
    assert current[incoming] == inverse(oriented_donor)
    assert current[outgoing] == oriented_donor
    assert current[track] == multiply(root_at_donor, generators[track], inverse(root_at_donor))
    assert all(current[key] == value for key, value in generators.items() if key != track)
    assert current["L"] == inverse(root) and current["R"] == root
    # Conjugation takes the new cap relator to the E61 relator.
    assert multiply(inverse(root_at_donor), current[track], current[incoming], root_at_donor) == (
        multiply(generators[track], inverse(oriented_donor))
    )


def check_indexed_stations(rows, runs, root_labels, relators):
    """Check the signed cup assignments and the literal exported cap relations."""
    relations = iter(relators)
    current = {track: track + 1 for track in range(31)}
    current["L"], current["R"] = -root_labels[0], root_labels[0]
    for row, (_, _, events), root in zip(rows, runs, root_labels[1:], strict=True):
        current["A"] = current["R"]
        current["R"], current["B"] = root, -root
        new = abs(root)
        for upper, lower, power in events:
            new += 1
            factor = power * current[lower]
            assert next(relations) == [-new, factor, current[upper], -factor]
            current[upper] = new
        track = row["station"] + 1
        incoming, outgoing = ("B", "A") if row["sign"] == 1 else ("A", "B")
        assert next(relations) == [current[track], current.pop(incoming)]
        current[track] = current.pop(outgoing)
    assert next(relations) == [-root_labels[0], root_labels[-1]]


def main():
    export = json.load(sys.stdin)
    marked = export["marked"]
    packed = json.dumps(marked, sort_keys=True, separators=(",", ":")).encode()
    assert hashlib.sha256(packed).hexdigest() == (
        "dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82"
    )
    material = Path(__file__).with_name("m2c_b43_material.json").read_bytes()
    assert hashlib.sha256(material).hexdigest() == (
        "124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1"
    )
    rows = json.loads(material)["bands"]
    root = marked["root_meridian"]
    cups = [index for index, name in enumerate(marked["generator_names"], 1)
            if name.startswith("cup ")]
    assert len(cups) == 30 and cups[0] == root == 32
    assert marked["generator_names"][root - 1] == "cup L/R"
    assert all(marked["generator_names"][number - 1] == "cup R/B" for number in cups[1:])
    positive_root_labels = [root, *(-number for number in cups[1:])]
    assert marked["initial_holes"] == [1, 2]

    page_labels = {track: (track + 1,) for track in range(31)}
    runs = [event for event in marked["movie"] if event[0] == "crossings"]
    for row, (_, label, events) in zip(rows, runs[:29], strict=True):
        assert label == f"station {row['station']}"
        check_station(row, events, page_labels, (root,))

    check_indexed_stations(rows, runs[:29], positive_root_labels, marked["movie_relators"])
    count = sum(len(events) for _, _, events in runs[:29])
    assert [len(events) for _, _, events in runs[29:]] == [58, 58, 214, 58, 58, 214, 214]
    print(json.dumps({"positive_root_labels": positive_root_labels, "stations_checked": len(rows),
                      "station_crossings_checked": count,
                      "station_hole_longitude_increments": "both identities at all stations"}))


if __name__ == "__main__":
    main()
