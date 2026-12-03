"""Evaluate the four new connected roots in the primitive-weight inventory."""
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

from e02_native_replay import RECEIPTS, inv, load_receipt
from e08_connected_surfaces import necklace, run

def main():
    directory = Path(__file__).resolve().parent
    data = json.loads(subprocess.check_output([sys.executable, "-B", str(directory / "e12_exposed.py")]))
    native = next(r for r in load_receipt(*RECEIPTS[1])["mounts"] if r["tag"] == 168)
    u, v = native["partners"]
    values = {"H": native["shared_H"], "U": u, "V": v}
    roots = []
    for item in data["components"]:
        if item["status"] == "new_test":
            names = item["boundary"]
            words = [values[name] if sign == "+" else inv(values[name]) for sign, name in names]
            roots.append((sum(len(necklace(w)) for w in words), item["genus"], names, words))
    assert len(roots) == 4
    with TemporaryDirectory(prefix="acs-e12b-") as temp:
        binary = Path(temp) / "connected_cuts"
        subprocess.run(["c++", "-std=c++20", "-O3", str(directory / "e08_connected_surfaces.cpp"), "-o", str(binary)], check=True)
        for _, genus, names, words in sorted(roots):
            run(binary, f"Exposed g={genus} {names}", genus, words)

if __name__ == "__main__":
    main()
