"""Replay E74 on macOS with SnapPy 3.1.1, Clang and the pinned source tarball.

Pass the downloaded snappy-3.1.1.tar.gz as the first argument. The default
verifies the saved trace. --record also regenerates that trace. --disk runs
Regina 7.4.1's literal-triangle or simple compression probe on the result.
"""

import argparse
from collections import Counter
import ctypes
import gzip
from hashlib import sha256
from pathlib import Path
import signal
import subprocess
import sys
import tarfile
from tempfile import TemporaryDirectory
from time import monotonic

from m2c_e72_compact_torus import (
    SOURCE, SOURCE_HASH, TIME_LIMIT, boundary_stats, native_copy, report, triangle_probe,
)


TARBALL_HASH = 'da771a4b07bba9f679525b718cfbf5bf98364ead81a5d102e6f2f4a5ecb789fe'
TRACE = Path(__file__).with_name('m2c_e74_ideal_moves.bin.gz')
TRACE_HASH = 'f5deef4e67798f25b32c04aa2052777a7e610af6ea51501687e8e0cfd31819d2'
TRIANGULATION_HASH = '28550382c5f412327ce8dfff7b2c8ad3195e5e43d4b353b771618f47655b6cd9'
DECORATED = Path(__file__).with_name('m2c_e74_k_cusp.isosig')
MOVE_COUNTS = {0: 1, 20: 980, 23: 71083, 32: 69174}


TRACE_HEADER = r'''
#include <stdio.h>
#include <stdlib.h>

static Triangulation *traced;
static FILE *trace;

static void emit_move(int move, Tetrahedron *tet, int local_index) {
    if (!trace)
        return;
    number_the_tetrahedra(traced);
    const unsigned index = tet ? (unsigned)tet->index : 0;
    if (index >= 65536 || local_index < 0 || local_index >= 6)
        abort();
    const unsigned char item[4] = {move, index & 255, index >> 8, local_index};
    if (fwrite(item, 1, sizeof(item), trace) != sizeof(item))
        abort();
}
'''

TRACE_ENTRY_POINTS = r'''
static int is_oriented_ideal(Triangulation *tri) {
    if (tri->orientability != oriented_manifold || tri->solution_type[complete] != not_attempted)
        return 0;
    for (Cusp *cusp = tri->cusp_list_begin.next; cusp != &tri->cusp_list_end; cusp = cusp->next)
        if (cusp->is_finite)
            return 0;
    return 1;
}

int e74_record(Triangulation *tri, const char *filename) {
    if (!is_oriented_ideal(tri))
        return 0;
    traced = tri;
    trace = fopen(filename, "wb");
    if (!trace)
        return 0;
    srand(74);
    randomize_triangulation_with_options(tri, 30, 1);
    const int success = fclose(trace) == 0;
    trace = NULL;
    return success;
}

int e74_replay(Triangulation *tri, const unsigned char *log, unsigned length) {
    if (length % 4 || !is_oriented_ideal(tri))
        return -1;
    for (unsigned i = 0; i < length; i += 4) {
        const int move = log[i];
        const int index = log[i + 1] + 256 * log[i + 2];
        const int local_index = log[i + 3];
        if (move == 0 && index == 0 && local_index == 0) {
            tidy_peripheral_curves(tri);
            continue;
        }
        if (index >= tri->num_tetrahedra || local_index >= 6)
            return i / 4 + 1;
        Tetrahedron *tet = get_tet(tri, index);
        if (move == 23) {
            if (local_index >= 4 || two_to_three(tet, local_index, &tri->num_tetrahedra) != func_OK)
                return i / 4 + 1;
        } else if (move == 32 || move == 20) {
            EdgeClass *edge = tet->edge_class[local_index];
            if (edge->incident_tet != tet || edge->incident_edge_index != local_index
                    || edge->order != (move == 32 ? 3 : 2))
                return i / 4 + 1;
            EdgeClass *resume;
            FuncResult status = move == 32
                ? three_to_two(edge, &resume, &tri->num_tetrahedra)
                : cancel_tetrahedra(edge, &resume, &tri->num_tetrahedra);
            if (status != func_OK)
                return i / 4 + 1;
        } else {
            return i / 4 + 1;
        }
    }
    return 0;
}
'''


def instrument(source):
    header = '#include "kernel.h"'
    assert source.count(header) == 1
    source = source.replace(header, header + '\n' + TRACE_HEADER)
    probes = (
        ('cancel_tetrahedra', 'Before compressing',
         'emit_move(20, edge->incident_tet, edge->incident_edge_index);'),
        ('three_to_two', 'Create the new Tetrahedra',
         'emit_move(32, edge->incident_tet, edge->incident_edge_index);'),
        ('two_to_three', 'Allocate the three new Tetrahedra', 'emit_move(23, tet0, f);'),
    )
    for function, comment, probe in probes:
        beginning = source.index(f'FuncResult {function}(')
        position = source.index(f'    /*\n     *  {comment}', beginning)
        source = source[:position] + f'    {probe}\n\n' + source[position:]
    tidy = '    tidy_peripheral_curves(manifold);'
    assert source.count(tidy) == 1
    source = source.replace(tidy, '    emit_move(0, NULL, 0);\n' + tidy)
    return source + TRACE_ENTRY_POINTS


def compile_tracer(tarball, folder):
    assert sha256(tarball.read_bytes()).hexdigest() == TARBALL_HASH
    root = Path('snappy-3.1.1/kernel')
    directories = ('headers', 'real_type', 'unix_kit', 'addl_code')
    kernel_source = root / 'kernel_code/simplify_triangulation.c'
    with tarfile.open(tarball, 'r:gz') as source:
        for member in source.getmembers():
            path = Path(member.name)
            include = any(path.parent == root / directory for directory in directories)
            if member.isfile() and (path == kernel_source or (include and path.suffix == '.h')):
                target = folder / path
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(source.extractfile(member).read())
    tracer = folder / 'trace.c'
    tracer.write_text(instrument((folder / kernel_source).read_text()))
    library = folder / 'trace.dylib'
    subprocess.run(['clang', '-O2', '-dynamiclib', '-undefined', 'dynamic_lookup',
                    *[f'-I{folder / root / directory}' for directory in directories],
                    '-o', str(library), str(tracer)], check=True, timeout=TIME_LIMIT)
    return library


def bind(library, name, result_type, *argument_types):
    function = getattr(library, name)
    function.restype = result_type
    function.argtypes = argument_types
    return function


def run_kernel(snappy, library, folder, source, records, record):
    pointer, string, integer = ctypes.c_void_p, ctypes.c_char_p, ctypes.c_int
    kernel = ctypes.CDLL(snappy.SnapPy.__file__, ctypes.RTLD_GLOBAL)
    tracer = ctypes.CDLL(str(library))
    load = bind(kernel, 'read_triangulation_from_string', pointer, string)
    export = bind(kernel, 'string_triangulation', pointer, pointer)
    free_buffer = bind(ctypes.CDLL(None), 'free', None, pointer)
    free_triangulation = bind(kernel, 'free_triangulation', None, pointer)
    regenerate = bind(tracer, 'e74_record', integer, pointer, string)
    replay = bind(tracer, 'e74_replay', integer, pointer, string, ctypes.c_uint)

    def take_output(tri):
        output = export(tri)
        assert output
        data = ctypes.string_at(output)
        free_buffer(output)
        free_triangulation(tri)
        return data

    if record:
        recorded = folder / 'moves.bin'
        start = monotonic()
        tri = load(source)
        assert tri and regenerate(tri, str(recorded).encode()) == 1
        assert recorded.read_bytes() == records
        assert sha256(take_output(tri)).hexdigest() == TRIANGULATION_HASH
        report('regenerated', wall_seconds=round(monotonic() - start, 3))

    start = monotonic()
    tri = load(source)
    assert tri
    status = replay(tri, records, len(records))
    assert status == 0, f'First failed move record: {status}'
    data = take_output(tri)
    assert sha256(data).hexdigest() == TRIANGULATION_HASH
    report('replayed', wall_seconds=round(monotonic() - start, 3), atomic_counts=MOVE_COUNTS,
           labeled_output_sha256=TRIANGULATION_HASH)
    return snappy.Triangulation(data.decode(), remove_finite_vertices=False)


def check_peripheral(triangulation, size):
    assert triangulation.num_tetrahedra() == size and triangulation.num_cusps() == 1
    assert triangulation.is_orientable() and triangulation._num_fake_cusps() == 0
    cusp = triangulation.cusp_info(0)
    assert cusp.is_complete and cusp.topology == 'torus cusp'


def disk_probe(output, probe):
    import regina

    compact = native_copy(output, regina)
    assert compact.isOriented() and compact.truncateIdeal() and not compact.isIdeal()
    stats = boundary_stats(compact)
    assert stats['tetrahedra'] == 95200 and stats['boundary_triangles'] == 13600
    report('compact', **stats)
    if probe == 'triangles':
        triangle_probe(compact)
    else:
        found = compact.hasSimpleCompressingDisc()
        report('simple_compression', found=found)


def main():
    import snappy

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('tarball', type=Path)
    parser.add_argument('--record', action='store_true')
    parser.add_argument('--disk', choices=('triangles', 'simple'))
    parser.add_argument('--disk-worker', action='store_true', help=argparse.SUPPRESS)
    args = parser.parse_args()
    assert snappy.__version__ == '3.1.1'
    if args.disk_worker:
        compact_input = snappy.Triangulation(args.tarball.read_text(), remove_finite_vertices=False)
        check_peripheral(compact_input, 3400)
        disk_probe(compact_input, args.disk)
        return
    source = SOURCE.read_bytes()
    assert sha256(source).hexdigest() == SOURCE_HASH
    ideal = snappy.Triangulation(source.decode().strip(), remove_finite_vertices=False)
    check_peripheral(ideal, 3451)
    records = gzip.decompress(TRACE.read_bytes())
    assert sha256(records).hexdigest() == TRACE_HASH and Counter(records[::4]) == MOVE_COUNTS
    with TemporaryDirectory(prefix='m2c-e74-') as temporary:
        folder = Path(temporary)
        signal.alarm(TIME_LIMIT)
        library = compile_tracer(args.tarball, folder)
        signal.alarm(TIME_LIMIT)
        output = run_kernel(snappy, library, folder, ideal._to_string().encode(), records, args.record)
        signal.alarm(TIME_LIMIT)
        check_peripheral(output, 3400)
        signature = output.triangulation_isosig(decorated=True, ignore_cusp_ordering=False,
                                              ignore_curve_orientations=False, ignore_orientation=False)
        assert signature == DECORATED.read_text().strip()
        restored = snappy.Triangulation(signature, remove_finite_vertices=False)
        check_peripheral(restored, 3400)
        assert any(iso.cusp_images() == [0] and
                   all(iso.cusp_maps()[0][i, j] == int(i == j) for i in range(2) for j in range(2))
                   for iso in output.isomorphisms_to(restored))
        report('marked_ideal', tetrahedra=3400, sole_torus=True,
               directed_basis=[[1, 0], [0, 1]], isosig_sha256=sha256(DECORATED.read_bytes()).hexdigest())
        signal.alarm(0)
        if args.disk:
            intermediate = folder / 'ideal.tri'
            intermediate.write_text(output._to_string())
            try:
                subprocess.run([sys.executable, '-B', __file__, str(intermediate),
                                '--disk-worker', '--disk', args.disk], check=True, timeout=TIME_LIMIT)
            except subprocess.TimeoutExpired:
                report('disk_probe_timeout', probe=args.disk, wall_limit_seconds=TIME_LIMIT)


if __name__ == '__main__':
    main()
