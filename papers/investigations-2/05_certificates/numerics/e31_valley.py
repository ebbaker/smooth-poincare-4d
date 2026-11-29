"""Reproduce CERT-E31 and check the complete ordered based witness."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import subprocess
import tempfile

from e18_ak_orbit_replay import canonical_word, free_reduce, inverse
from e25_interleaved import ExactLedger, canonical_pair, result, route
from e27_ledger_replay import cyclic, key as exact_key, replay


HERE = Path(__file__).resolve().parent
E30 = HERE / "e27_replay_receipt.json"
E19 = HERE / "e19_two_ended_basis.cpp"
E25 = HERE / "e25_interleaved.cpp"
DRIVER = HERE / "e31_valley.cpp"


def fixed_products(ledger, products):
    sections = []
    for edge in products:
        start = len(ledger.steps)
        assert ledger.pair == edge["from"]
        fixed = edge["unchanged_index"]
        changed = 1 - fixed
        r, s, g = (edge[name] for name in ("R", "S", "bridge"))
        fixed_factor = free_reduce(g + s + inverse(g))
        assert canonical_word(r) == canonical_word(ledger.pair[changed])
        assert canonical_word(fixed_factor) == canonical_word(ledger.pair[fixed])
        ledger.normalize(changed, r)
        ledger.normalize(fixed, fixed_factor)
        multiply_index = len(ledger.steps)
        ledger.record("right_multiply", changed, fixed)
        assert ledger.pair[changed] == free_reduce(r + fixed_factor)
        assert cyclic(ledger.pair[changed]) == edge["cyclic_product"]
        ledger.normalize_pair(edge["to"])
        sections.append({"preparation_step_range": [start, multiply_index],
                         "multiply_step_index": multiply_index,
                         "canonicalization_step_range": [multiply_index + 1, len(ledger.steps)]})
    return sections


def native_route(data, products):
    source = data["native_input"]
    portal = json.loads(E30.read_text())["e30_addendum"]["exact_portal"]
    assert source == portal["start"]
    ledger = ExactLedger(source)
    for entry in portal["based_history"]:
        move = entry["move"]
        i = int(move[1]) - 1
        if move[0] == "C":
            ledger.record("conjugate", i, move[2])
        else:
            assert move[0] == "P"
            ledger.record("right_multiply", i, 1 - i)
        assert ledger.pair == entry["after"]
    assert ledger.pair == portal["raw_end"] == data["portal_based"]
    assert list(canonical_pair(ledger.pair)) == portal["canonical_end"] == data["portal_canonical"]
    ledger.normalize_pair(data["portal_canonical"])
    return ledger, fixed_products(ledger, products)


def witness_ledger(data):
    witness = data["outside_native_witness"]
    products = witness["products"]
    ledger, sections = native_route(data, products)
    heights = [sum(map(len, edge["to"])) for edge in products]
    bounds = data["bounds"]
    assert bounds["portal_peak_min"] <= heights[0] <= bounds["portal_peak_max"]
    assert all(height <= bounds["extension_height"] for height in heights[1:])
    assert len(heights) - 2 == witness["radius"]
    assert products[1]["to"] in data["root_representatives"]
    assert exact_key(ledger.pair) == tuple(witness["key"])
    checked = result(data["native_input"], ledger)
    replay(tuple(data["native_input"]), checked)
    return dict(checked, portal_move_count=12, canonical_product_heights=heights,
                product_sections_zero_based_half_open=sections)


def ak_ledger(data):
    meeting = data["ak_meeting"]
    if meeting is None:
        return None
    native, sections = native_route(data, meeting["native_products"])
    ak, profile = route(data["ak_input"], meeting["ak_route"], data["e25_ak"]["height"])
    assert exact_key(native.pair) == exact_key(ak.pair) == tuple(meeting["key"])
    native_result = result(data["native_input"], native)
    ak_result = result(data["ak_input"], ak)
    replay(tuple(data["native_input"]), native_result)
    replay(tuple(data["ak_input"]), ak_result)
    native.normalize_pair(meeting["oriented_native"])
    native.basis(meeting["basis"], meeting["inverse_basis"])
    native.normalize_pair(meeting["oriented_ak"])
    native.normalize_pair(ak.pair)
    native.reverse_moves(ak)
    assert native.pair == data["ak_input"]
    joined_result = result(data["native_input"], native)
    replay(tuple(data["native_input"]), joined_result)
    return {"native": native_result, "ak": ak_result, "ak_canonical_heights": profile,
            "native_product_sections": sections, "full_chain": joined_result}


def without_main(path):
    declarations, marker, _ = path.read_text().partition("\nint main(")
    if not marker:
        raise ValueError(f"Main delimiter missing in {path.name}")
    return declarations


def execute():
    compiler = os.environ.get("CXX", "c++")
    with tempfile.TemporaryDirectory(prefix="cert-e31-") as scratch:
        unit = Path(scratch) / "valley.cpp"
        binary = Path(scratch) / "valley"
        unit.write_text("\n".join([without_main(E19), without_main(E25), DRIVER.read_text()]))
        subprocess.run([compiler, "-std=c++17", "-O3", "-Wall", "-Wextra", "-Wpedantic",
                        "-Wno-unused-const-variable", "-Wno-unused-function", "-I", str(HERE),
                        str(unit), "-o", str(binary)], check=True)
        data = json.loads(subprocess.check_output([str(binary)], text=True, timeout=560))
    paths = [E30, E19, E25, DRIVER, Path(__file__), *(HERE / name for name in (
        "e16_n2_height.cpp", "e18_ak_orbit_replay.py", "e23_k3_control.py",
        "e25_interleaved.py", "e27_ledger_replay.py"))]
    data["execution"] = {
        "system": platform.platform(),
        "machine": platform.machine(),
        "compiler": subprocess.check_output([compiler, "--version"], text=True).splitlines()[0],
        "python": platform.python_version(),
        "sha256": {path.name: hashlib.sha256(path.read_bytes()).hexdigest() for path in paths},
    }
    return data


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--replay", type=Path)
    args = parser.parse_args()
    if args.replay:
        data = json.loads(args.replay.read_text())
        assert data["based_outside_native_witness"] == witness_ledger(data)
        assert data["based_ak_meeting"] == ak_ledger(data)
        print("Exact based replay passed.")
        return
    data = execute()
    data["based_outside_native_witness"] = witness_ledger(data)
    data["based_ak_meeting"] = ak_ledger(data)
    output = json.dumps(data, indent=2) + "\n"
    if len(output.encode()) >= 1024**2:
        raise ValueError("Receipt reaches the repository size limit")
    if args.output:
        args.output.write_text(output)
    else:
        print(output, end="")


if __name__ == "__main__":
    main()
