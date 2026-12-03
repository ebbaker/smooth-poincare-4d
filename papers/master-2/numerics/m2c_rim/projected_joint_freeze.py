"""Choose and freeze the two compatible signed portal replacements before joint tests."""

from hashlib import sha256
import json
from projected_lift_freeze import HERE, PARENT_HASH, changed_chart, pin

FAMILY_HASH = "4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18"
KEYS = {"R": (1518,), "U0": (154, 358)}


def main():
    family = pin(HERE / "projected_lift_freeze.json", FAMILY_HASH)
    old = pin(HERE / "outgoing_chart.json", PARENT_HASH)["full_chart"]
    selected = {name: [next(r for r in family[name] if r["labels"][0] == key)
                       for key in keys] for name, keys in KEYS.items()}
    labels = [label for rows in selected.values() for r in rows for label in r["labels"]]
    chart = changed_chart(old, labels)
    digest = sha256(json.dumps(chart, separators=(",", ":")).encode()).hexdigest()
    print(json.dumps(dict(task="M2C-R36", E31_file_sha256=PARENT_HASH,
                          family_file_sha256=FAMILY_HASH, selected=selected,
                          selected_labels=labels, full_chart_sha256=digest,
                          full_chart=chart),separators=(",", ":")))


if __name__ == "__main__":
    main()
