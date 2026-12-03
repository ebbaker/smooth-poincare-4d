"""Write the B43 physical band charts. No belt or disk test is run here."""
import hashlib
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
SOURCE = HERE / "m2c_b42_split_handle.json"
DEN = 32768
ORIGIN = [0, -DEN]
ROOT = [0, -2 * DEN]


def grid(x2, y):
    """x2 is twice the planar x-coordinate of a lollipop vertex."""
    return [x2 * (DEN // 2), y * DEN]


def letter_path(letter):
    if letter.lower() == "x":
        corners = [grid(-1, -1), grid(-1, 1), grid(-3, 1), grid(-3, -1)]
    elif letter.lower() == "y":
        corners = [grid(1, -1), grid(3, -1), grid(3, 1), grid(1, 1)]
    else:
        raise ValueError(letter)
    path = [ORIGIN, *corners, corners[0], ORIGIN]
    return path if letter.islower() else path[::-1]


def material():
    src = SOURCE.read_bytes()
    digest = hashlib.sha256(src).hexdigest()
    assert digest == "0fb5da6ebdfa081d436e9ae04f3fdb31cd882c62f0afea15d187d914b9de5a96"
    data = json.loads(src)
    rows = []
    for donor in (1, 2):
        center = 0 if donor == 1 else DEN // 16
        for path, sign in data[f"r{donor}_slides"]:
            j = len(rows) + 1
            foot = [center + j, center]
            vertices = [ROOT, ORIGIN]
            for letter in path:
                vertices.extend(letter_path(letter)[1:])
            vertices.extend([[foot[0], ORIGIN[1]], foot])
            rows.append({"station": j, "donor": donor, "sign": sign,
                         "basing": path, "foot_xy": foot,
                         "time_ends_over_256": [2*j, 2*j+1],
                         "vertices_xy": vertices})
    return {"format": "M2C-B43 material ribbon charts v1", "ledger_sha256": digest,
            "xy_denominator": DEN, "ribbon_halfwidth_power_of_two": -64,
            "page_time": "longitude divided by 2*pi",
            "front_schedule": "native phase 0 on [0,1/4], (4t-1)/3 on [1/4,1]",
            "front_offsets_xy": [[0, 0], [DEN//16, DEN//16]],
            "parallel_offset_xy": "[station,0] in the donor's planar normal chart in grid units",
            "meridians": "fixed time 1/2, planar radius 1/256 around each front, zero frame",
            "split_rectangle": {"x_over_16": [-1,0], "y": -2,
                                "time_over_256": [1,61], "active_edge": "x=0, increasing time"},
            "side_vectors": "root +e_t, every interior vertex +e_X, donor -sign*e_t",
            "interpolation": "Freeze note, equal time steps, increasing longitude, rounded feet",
            "bands": rows}


if __name__ == "__main__":
    print(json.dumps(material(), separators=(",", ":")))
