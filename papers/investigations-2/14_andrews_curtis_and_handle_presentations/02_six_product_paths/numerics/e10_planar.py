"""Run the E08 connected solver on the single frozen E10 planar multiset."""

from hashlib import sha256
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

from e02_native_replay import CERT, RECEIPTS, TAG, inv, row


def main():
    receipt, expected = RECEIPTS[1]
    raw = (CERT / f"{receipt}_receipt.json").read_bytes()
    assert sha256(raw).hexdigest() == expected
    native, = [mount for mount in json.loads(raw)["mounts"] if mount["tag"] == TAG]
    h = native["shared_H"]
    u, v = native["partners"]
    assert row(h) == [1, -3] and row(u) == row(v) == [-1, 2]
    words = [v, inv(u), h, inv(h), u, inv(u), h, inv(h), v, inv(v)]
    source = Path(__file__).with_name("e08_connected_surfaces.cpp")
    print("solver_sha256=" + sha256(source.read_bytes()).hexdigest(), flush=True)
    with TemporaryDirectory(prefix="cert-e10-") as directory:
        executable = Path(directory) / "e08_connected_surfaces"
        subprocess.run(
            ["c++", "-std=c++20", "-O3", str(source), "-o", str(executable)],
            check=True,
        )
        completed = subprocess.run([str(executable), "0", *words], check=False)
    return completed.returncode


if __name__ == "__main__":
    raise SystemExit(main())
