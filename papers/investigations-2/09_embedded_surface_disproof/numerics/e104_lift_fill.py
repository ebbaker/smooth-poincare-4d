"""Check the explicit affine actions on the original signed lifted diagram.

Run directly with Python 3.10+. The independent E107 checker rebuilds the
Wirtinger data from darts; this reader follows the original SSR conventions.
"""
from hashlib import sha256
import json
from pathlib import Path
import runpy

BASE = Path(__file__).resolve().parents[1]
CHART = BASE / '02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json'
SSR = CHART.parent.parent / 'row1_drilled_y_global/replay.py'
DIGEST = 'ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd'
FILES = ('e104_fivefold.json', 'e109_enlarged_fills.json',
         'e112_seven_hits.json', 'e113_old_dot.json')


def check_case(data, certificate, case):
    owner, relations, rim, levels, _, starts = data
    degree = certificate['degree']
    rows = dict(zip(certificate['arc_order'], case['arc_images'], strict=True))
    assert sorted(rows) == sorted(owner)
    assert all(len(row) == degree and set(row) <= set('012345') for row in rows.values())
    middle = case['trefoil_middle']
    trefoil = middle if isinstance(middle, list) else [-1, middle, 1]
    filled = {'m': {j % degree for j in trefoil},
              'U0': set(case['old_dot_fill']),
              'gamma_u': set(case.get('upper_fill', [0]))}

    def image(word, sheet):
        slope, offset = 1, 0
        base = sheet
        for arc, sign in word:
            advance = int(owner[arc] == 'U1')
            before = (sheet - (sign < 0) * advance) % degree
            code = int(rows[arc][before])
            a, b = (1 if code < 3 else -1), code % 3
            if sign < 0:
                b = -a*b
            offset = (offset + slope*b) % 3
            slope *= a
            sheet = (sheet + sign*advance) % degree
        assert sheet == base
        return [slope, offset]

    for arc, name in owner.items():
        for sheet in range(degree):
            if (sheet-levels[arc]) % degree in filled.get(name, set()):
                assert rows[arc][sheet] == '0'
    assert rows[starts['U1']][:degree-1] == '0' * (degree-1)
    for rel in relations:
        for sheet in range(degree):
            assert image(rel, sheet) == [1, 0]
    result = image(rim, 0)
    assert result == case['longitude'] and result in ([1, 1], [1, 2])
    return result[1]


def main():
    assert sha256(CHART.read_bytes()).hexdigest() == DIGEST
    data = runpy.run_path(str(SSR))['read_chart'](json.loads(CHART.read_bytes()))
    assert len(data[1]) == 128
    for name in FILES:
        certificate = json.loads((BASE / 'numerics' / name).read_text())
        assert certificate['chart_sha256'] == DIGEST
        assert certificate['initial_outgoing_arcs'] == data[-1]
        shifts = [check_case(data, certificate, case) for case in certificate['cases']]
        print(f'{name}  {len(shifts)} witnesses  translations {shifts}')


if __name__ == '__main__':
    main()
