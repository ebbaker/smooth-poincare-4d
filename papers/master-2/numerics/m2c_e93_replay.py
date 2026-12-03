"""E93 unrestricted cut-17 search on the restored and station-one marked groups."""

from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_e85_replay import HERE, digest, run as rebuild, validation
from m2c_e86_replay import run_seed as signed_search, tape_input
from m2c_e89_replay import read_candidate, run as fourth_rebuild
from m2c_e90_replay import projected_tape, run_seed as restored_search


SEED = (1, 0, 4)
RESTORED = HERE / 'm2c_e78_reverse.cpp'
STATION_ONE = HERE / 'm2c_e86_join.cpp'
REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E93_MARKED_FIBER_20261203.md'


def run_search(source, search, tape, marked):
    with tempfile.TemporaryDirectory() as temporary:
        binary = Path(temporary) / 'cut17'
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror', source, '-o', binary], check=True)
        try:
            report = search(binary, tape, marked, SEED)
        except subprocess.TimeoutExpired as timeout:
            report = {'seed': SEED, 'limit': 'outer_time_limit',
                      'transcript': (timeout.stdout or b'').decode().splitlines()}
    return {'kernel_sha256': sha256(source.read_bytes()).hexdigest(),
            'marked_sha256': digest(marked), 'tape_sha256': sha256(tape).hexdigest(),
            'filling_word_sha256': list(map(digest, marked['inverse_product_longitudes'])),
            'filling_word_lengths': list(map(len, marked['inverse_product_longitudes'])),
            'positive_meridian': marked['root_meridian'], **report}


def run():
    old, one, _ = rebuild()
    old_marked = old[1]
    one_marked = one[1]
    assert old[0]['marked_sha256'] == 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
    assert one[0]['marked_sha256'] == 'f02d76acdf5bbf20240c3c0297bcf56e26b863a673e045f222fca0c507693a9d'
    old_tape = projected_tape(old_marked)
    one_tape = tape_input(old_marked, one_marked)
    assert one_tape.startswith(old_tape)

    original = run_search(RESTORED, restored_search, old_tape, old_marked)
    changed = run_search(STATION_ONE, signed_search, one_tape, one_marked)
    if 'counts' in original and original['counts']['limit'] == 0:
        assert original['counts']['station_inputs'] == 232_000
    if 'counts' in changed and changed['counts']['limit'] == 0:
        assert changed['counts']['station_inputs'] == 232_000 and changed['first_audit']['tested'] == 8_000

    selected, _ = fourth_rebuild([], False)
    summary, fourth_marked, _, _ = selected
    witness, assignment, source_hash = read_candidate(HERE / 'm2c_b49_fourth.json', summary, fourth_marked)
    assert tuple(assignment[j] for j in (0, 30, 31)) == SEED
    positive = validation(fourth_marked, witness)
    assert positive['detects_meridian'] and positive['image_size'] == 60
    return {'request_sha256': sha256(REQUEST.read_bytes()).hexdigest(), 'seed': SEED,
            'limits': {'restoration_seconds': 90, 'station_one_seconds': 180, 'states_per_layer_per_endpoint': 1_000_000},
            'restoration': original, 'station_one': changed,
            'station_four_positive_control': {'source_sha256': source_hash, 'marked_sha256': summary['marked_sha256'],
                                              'assignment_sha256': digest(assignment), **positive}}


if __name__ == '__main__':
    print(json.dumps(run(), indent=2))
