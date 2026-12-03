"""Check the remaining order-three, one-trivial-hole seeds on B43 with W4=1.

Apply the formal R15 transition filter before merging states, using its original
B45 C++ solver and the same five-million-transition bound. Output a small receipt.
"""
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b49_fourth import HERE, SEEDS, detects, diagram, read_path
from m2c_b48_twist import direct_input
from m2c_b44_exterior import read_charts
from m2c_e80_replay import digest

SOURCE_SHA = '3e7d915483167c799446a947921cf889b8d38539558d15a99d4e5edd32ac94be'
BRANCH = '        auto e=table.at(i,s.root,q,s.x,s.y);'


def main():
    charts = read_charts()
    old, _ = diagram(charts, 0)
    unit, _ = diagram(charts, 1)
    original = (HERE / 'm2c_b45_seed_rows.cpp').read_bytes()
    assert sha256(original).hexdigest() == SOURCE_SHA
    cpp = original.decode()
    assert cpp.count(BRANCH) == 1
    cpp = cpp.replace(BRANCH, '        if(i==3 && s.root!=q) return false;\n' + BRANCH)
    rows = json.loads((HERE / 'm2c_b46_orbits.json').read_text())['rows']
    seeds = [s for r in rows if r['h'] == 1 for s in ((1,0,r['k']), (1,r['k'],0)) if s not in SEEDS]
    assert len(seeds) == len(set(seeds)) == 22
    lines = direct_input(charts,old).splitlines(keepends=True)
    trials = []
    with tempfile.TemporaryDirectory() as work:
        source = Path(work) / 'filtered.cpp'
        exe = Path(work) / 'join'
        source.write_text(cpp)
        subprocess.run(['c++','-std=c++17','-O3',source,'-o',exe], check=True)
        for seed in seeds:
            lines[60] = (' '.join(map(str,seed)) + '\n').encode()
            output = subprocess.check_output([exe,'1'], input=b''.join(lines), timeout=180)
            log = output.decode().splitlines()
            trial = dict(seed=seed, log=log)
            trials.append(trial)
            winners = [list(map(int,s.split()[1:])) for s in log if s.startswith('witness ')]
            if winners:
                path, = winners
                restored, twist = read_path(old,path), read_path(unit,path)
                assert path[3] == path[4] and restored['disk_longitude'] == twist['disk_longitude'] == 0
                assert detects(restored) and detects(twist)
                trial.update(assignment=path, restored=restored, unit=twist)
                break
    report = dict(restored_marked_sha256=digest(old), physical_marked_sha256=digest(unit),
                  full_restoration_and_disk_sha256=digest(old['movie_relators'] +
                      old['inverse_product_longitudes'] + [[1349,1348]]), trials=trials)
    print(json.dumps(report,indent=2))


if __name__ == '__main__':
    main()
