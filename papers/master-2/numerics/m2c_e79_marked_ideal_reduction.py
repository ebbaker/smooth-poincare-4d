"""Replay the best E79 move log on macOS with SnapPy 3.1.1 and Clang."""

import argparse
from collections import Counter
import ctypes
import gzip
from hashlib import sha256
from itertools import accumulate
from pathlib import Path
import signal
from tempfile import TemporaryDirectory
from time import monotonic

from m2c_e74_marked_ideal_reduction import (
    DECORATED as E74_SIGNATURE,
    TIME_LIMIT,
    bind,
    check_peripheral,
    compile_tracer,
    report,
)


INPUT_HASH = '81d079655021187540a0896205c51fcc7673874b147699a78354f0a10dbd5524'
TRACE = Path(__file__).with_name('m2c_e79_ideal_moves.bin.gz')
TRACE_HASH = '5ee2352fe2c9e75c00aaf6e9bfaed876008ff74663ded33bf6c4516974ba1797'
SIGNATURE = Path(__file__).with_name('m2c_e79_k_cusp.isosig')
SIGNATURE_HASH = 'bf06a49829047e0d2ac1ec19203e22623b00f583e22016474cf8ee07fb6a0fb5'
LABELED_HASH = '9f3ea3631596bf7bf117ffd803c787671d849ae92920842586c9096db7e7b7bb'
MOVE_COUNTS = {0: 1, 20: 944, 23: 54998, 32: 53131}
SIZE_CHANGE = {0: 0, 20: -2, 23: 1, 32: -1}
INPUT_SIZE = 3400
OUTPUT_SIZE = 3379


def replay(snappy, library, source, records):
    pointer, string, integer = ctypes.c_void_p, ctypes.c_char_p, ctypes.c_int
    kernel = ctypes.CDLL(snappy.SnapPy.__file__, ctypes.RTLD_GLOBAL)
    verifier = ctypes.CDLL(str(library))
    load = bind(kernel, 'read_triangulation_from_string', pointer, string)
    export = bind(kernel, 'string_triangulation', pointer, pointer)
    free_buffer = bind(ctypes.CDLL(None), 'free', None, pointer)
    free_triangulation = bind(kernel, 'free_triangulation', None, pointer)
    apply_log = bind(verifier, 'e74_replay', integer, pointer, string, ctypes.c_uint)

    triangulation = load(source)
    assert triangulation
    try:
        status = apply_log(triangulation, records, len(records))
        assert status == 0, f'E74 verifier returned {status}'
        output = export(triangulation)
        assert output
        try:
            return ctypes.string_at(output)
        finally:
            free_buffer(output)
    finally:
        free_triangulation(triangulation)


def main():
    import snappy

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('tarball', type=Path, help='pinned SnapPy 3.1.1 source archive')
    args = parser.parse_args()
    assert snappy.__version__ == '3.1.1'
    source = E74_SIGNATURE.read_bytes()
    assert sha256(source).hexdigest() == INPUT_HASH
    initial = snappy.Triangulation(source.decode().strip(), remove_finite_vertices=False)
    check_peripheral(initial, INPUT_SIZE)

    records = gzip.decompress(TRACE.read_bytes())
    assert sha256(records).hexdigest() == TRACE_HASH
    assert len(records) == 4 * sum(MOVE_COUNTS.values())
    opcodes = records[::4]
    assert Counter(opcodes) == MOVE_COUNTS and records[-4:] == bytes(4)
    sizes = list(accumulate((SIZE_CHANGE[opcode] for opcode in opcodes), initial=INPUT_SIZE))
    assert sizes[-1] == OUTPUT_SIZE and max(sizes) == 5041

    with TemporaryDirectory(prefix='m2c-e79-') as temporary:
        signal.alarm(TIME_LIMIT)
        library = compile_tracer(args.tarball, Path(temporary))
        signal.alarm(TIME_LIMIT)
        start = monotonic()
        data = replay(snappy, library, initial._to_string().encode(), records)
        assert sha256(data).hexdigest() == LABELED_HASH
        report('replayed', wall_seconds=round(monotonic() - start, 3),
               atomic_counts=MOVE_COUNTS, peak_tetrahedra=max(sizes),
               labeled_output_sha256=LABELED_HASH)

    signal.alarm(TIME_LIMIT)
    output = snappy.Triangulation(data.decode(), remove_finite_vertices=False)
    check_peripheral(output, OUTPUT_SIZE)
    signature = output.triangulation_isosig(
        decorated=True, ignore_cusp_ordering=False,
        ignore_curve_orientations=False, ignore_orientation=False)
    expected = SIGNATURE.read_bytes()
    assert sha256(expected).hexdigest() == SIGNATURE_HASH
    assert signature.encode() + b'\n' == expected
    restored = snappy.Triangulation(signature, remove_finite_vertices=False)
    check_peripheral(restored, OUTPUT_SIZE)
    assert any(iso.cusp_images() == [0] and
               all(iso.cusp_maps()[0][i, j] == int(i == j) for i in range(2) for j in range(2))
               for iso in output.isomorphisms_to(restored))
    signal.alarm(0)
    report('marked_ideal', tetrahedra=OUTPUT_SIZE, sole_torus=True,
           directed_basis=[[1, 0], [0, 1]], isosig_sha256=SIGNATURE_HASH)


if __name__ == '__main__':
    main()
