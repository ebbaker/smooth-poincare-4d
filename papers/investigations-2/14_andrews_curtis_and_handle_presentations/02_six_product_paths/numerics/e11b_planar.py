"""Decide the two new exposed component graphs using the pinned E08 solver."""
from pathlib import Path
import json
import os
import subprocess
import sys
import tempfile

from e02_native_replay import RECEIPTS, inv, load_receipt
from e08_connected_surfaces import run

def main():
    directory = Path(__file__).resolve().parent
    raw = subprocess.check_output([sys.executable, "-B", str(directory / "e11_exposed.py")])
    components = json.loads(raw)["components"]
    native = next(r for r in load_receipt(*RECEIPTS[1])["mounts"] if r["tag"] == 168)
    u, v = native["partners"]
    values = {"H": native["shared_H"], "U": u, "V": v}
    with tempfile.TemporaryDirectory(prefix="acs-e11b-") as temp:
        binary = Path(temp) / "connected_cuts"
        source = directory / "e08_connected_surfaces.cpp"
        subprocess.run([os.environ.get("CXX", "c++"), "-std=c++20", "-O3", str(source), "-o", str(binary)], check=True)
        for component in components:
            genus, labels = component["genus"], component["boundary"]
            if genus:
                assert (genus,labels) in [(1, ["+H","+U","-H","-V"]), (2, ["+U","-V"])]
                print("E08 positive certificate after global boundary reversal:", genus, labels, flush=True)
                continue
            words = [values[name] if sign == "+" else inv(values[name]) for sign, name in labels]
            run(binary, f"Exposed planar component {labels}", genus, words)

if __name__ == "__main__":
    main()
