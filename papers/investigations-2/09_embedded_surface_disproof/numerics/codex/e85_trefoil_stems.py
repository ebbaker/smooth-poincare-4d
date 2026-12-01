"""Verify the signed rim witness for the exponent -3 without a search."""
import json
from hashlib import sha256
from pathlib import Path

BASE = Path(__file__).resolve().parents[2]
RIM = BASE / "02_standard_sphere_recognition/numerics/codex/row1_pierced_rim"
IMAGES = {
    0: "31245", 2: "51342", 3: "34521", 10: "45213", 12: "45213",
    16: "34152", 20: "12453", 21: "24513", 22: "34521", 34: "53214",
    45: "23154", 46: "45132", 47: "34521", 48: "53421",
}
IDENTITY = "12345"


def compose(left, right):
    return "".join(left[int(i) - 1] for i in right)


def value(word):
    result = IDENTITY
    for arc, sign in word:
        permutation = IMAGES[arc]
        if sign == -1:
            permutation = "".join(str(permutation.index(i) + 1) for i in IDENTITY)
        else:
            assert sign == 1
        result = compose(result, permutation)
    return result


def check():
    source = (RIM / "receipt.json").read_bytes()
    assert sha256(source).hexdigest() == "8608ce53d69fac179f8c54d78f1864ae30eacb194d12031136e88d62833dba37"
    rim = json.loads(source)
    relations = rim["relations_in_over_out_sign"]
    assert len(relations) == len(IMAGES) == 14
    for incoming, over, outgoing, sign in relations:
        assert value([(over, -sign), (incoming, 1), (over, sign)]) == IMAGES[outgoing]
    assert rim["X"] == [[22, 1]]
    changed = rim["W"] + [[22, -1]] * 3 + rim["Y"] + [[22, 1]] * 3
    control = rim["single_turn_conjugate"]
    assert value(rim["W"] + rim["Y"]) == value(control)
    assert value(changed) == "41352" and value([(48, 1)]) == "53421"
    print(f"14 relations. Trial {value(changed)} (4,1). Meridian {IMAGES[48]} (3,2).")


if __name__ == "__main__":
    check()
