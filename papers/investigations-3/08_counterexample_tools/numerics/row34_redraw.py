"""Try one seeded simplification of the signed 82-crossing #84 recipient."""
from hashlib import sha256
import json
from pathlib import Path
import random
import signal
import snappy

from row34_signed_comparison import RAW, compare

HERE = Path(__file__).resolve().parent
if __name__ == "__main__":
    signal.alarm(30)
    random.seed(84)
    snappy.set_rand_seed(84)
    old_pd = json.loads((HERE / "06_row34_84/recipient_pd.json").read_bytes())["PD"]
    digest = sha256(json.dumps(old_pd, separators=(",", ":")).encode()).hexdigest()
    assert digest == "af211d8984f59e5e75338c84deb6b7fc2fac35526bd27e40082ed5f5a4665159"
    before = snappy.Link(old_pd)
    after = before.copy()
    after.simplify("global", type_III_limit=100)
    r = next(r for r in json.loads(RAW.read_bytes())["friends"] if r["index"] == 84)
    recipient = snappy.Manifold(r["X_isosig"])
    recipient.set_peripheral_curves([[(0, 1), (-1, 0)]])
    pd = after.PD_code()
    maps = compare(snappy.Link(pd).exterior(), recipient)
    print(json.dumps({"input_sha256": digest, "crossings": len(pd),
                      "pd": pd, "pd_to_framed_recipient": maps}, indent=1))
