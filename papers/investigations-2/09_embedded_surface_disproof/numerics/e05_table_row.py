"""Extract the frozen knot's row from Hanselman's published 16n-0.txt."""
import argparse
from hashlib import sha256
import json
from pathlib import Path

from e07_kh_comparison import source_pd, WEX_SHA256


def extract_row(path):
    digest = sha256()
    entry = None
    count = 0
    with path.open("rb") as source:
        for count, line in enumerate(source, start=1):
            digest.update(line)
            if count == 68278:
                entry = line.decode("ascii").strip()
    if count != 100000 or not entry:
        raise ValueError("Expected the complete first block of 100,000 knot records")
    return {
        "source_url": "https://web.math.princeton.edu/~jh66/CFK_curves/16n-0.txt",
        "file_sha256": digest.hexdigest(),
        "line": 68278,
        "curve_record": entry,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("table", type=Path, help="Local copy of the primary 16n-0.txt")
    args = parser.parse_args()
    source_pd()  # Checks the original WEX input digest.
    print(json.dumps({"signed_pd_sha256": WEX_SHA256, **extract_row(args.table)}, indent=2))
