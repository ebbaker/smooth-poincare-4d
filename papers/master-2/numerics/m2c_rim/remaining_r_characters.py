"""E41 archived scalar stencil on the eight frozen remaining R projections."""

from hashlib import sha256
import json

from drilled_ranks import compare
from projected_lift_freeze import HERE, PARENT_HASH, changed_chart, pin


FAMILY_HASH = "4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18"
JOINT_HASH = "d0930b1804dbd48b6541d6b17e7f2d405a2cd2bd627adb8bdf1e18bfe40b1378"
STENCIL_HASH = "0f540e26a2c688455ff71fd9e2879476e8a942be8d4addfe76e08b3ddabfb88f"
PORTALS = (1522, 1534, 1614, 1650, 1734, 1742, 1786, 1794)
SLOTS = (1, 2, 3)
PRIMES = (3, 5, 7)
FULL_TRIALS = sum((prime - 1) ** len(SLOTS) for prime in PRIMES)


def survey(outgoing, frozen, joint):
    assert frozen["E31_file_sha256"] == joint["inputs_sha256"]["outgoing_chart.json"] == PARENT_HASH
    assert joint["inputs_sha256"]["projected_lift_freeze.json"] == FAMILY_HASH
    assert tuple(outgoing["ordered_components"]) == ("U0", "U1", "U2", "slide", "gamma_u", "gamma_l")
    overlays = {item["R_portal"]: item for item in joint["measurements"]}
    rim = {row["labels"][0]: row["labels"] for row in frozen["R"]}
    old_dot = {row["labels"][0]: row["labels"] for row in frozen["U0"]}
    for key in PORTALS:
        source = overlays[key]
        assert source["U0_portals"] == [154, 358]
        switches = rim[key] + old_dot[154] + old_dot[358]
        assert switches == source["switches"]
        chart = changed_chart(outgoing["full_chart"], switches)
        digest = sha256(json.dumps(chart, separators=(",", ":")).encode()).hexdigest()
        assert digest == source["full_chart_sha256"]
        result = compare(chart, SLOTS)
        if result["separator"] is None:
            assert result["trials"] == FULL_TRIALS
        yield dict(R_portal=key, switches=switches, full_chart_sha256=digest, **result)


def main():
    assert sha256((HERE / "drilled_ranks.py").read_bytes()).hexdigest() == STENCIL_HASH
    inputs = {"outgoing_chart.json": PARENT_HASH, "projected_lift_freeze.json": FAMILY_HASH,
              "joint_survivors.json": JOINT_HASH}
    outgoing, frozen, joint = (pin(HERE / name, digest) for name, digest in inputs.items())
    rows = list(survey(outgoing, frozen, joint))
    unseparated = [row["R_portal"] for row in rows if row["separator"] is None]
    receipt = dict(task="SP4-M2C E41", inputs_sha256={**inputs, "drilled_ranks.py": STENCIL_HASH},
                   fields=PRIMES, expected_trials_per_exhausted_chart=FULL_TRIALS,
                   tests=rows, unseparated_R_portals=unseparated)
    print(json.dumps(receipt, separators=(",", ":")))


if __name__ == "__main__":
    main()
