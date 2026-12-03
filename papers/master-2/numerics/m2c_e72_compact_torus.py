"""Build and check the compact E66 exterior with bounded Regina operations.

Run with Python 3.10, SnapPy 3.1.1 and Regina 7.4.1 on macOS. Put any
temporary package directory on PYTHONPATH. The supervisor stores intermediate
triangulations in a temporary directory and limits each worker to 90 seconds.
"""

import argparse
import ctypes
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from time import monotonic, sleep


SOURCE = Path(__file__).with_name('m2c_e66_k_cusp.isosig')
SOURCE_HASH = '951a0915daba7892ebc672f70415a3c525e36f9d8c18fec6fb7b07df12df8ce5'
TIME_LIMIT = 90
MEMORY_LIMIT = 3 * 1024**3


def report(stage, **data):
    print(json.dumps(dict(stage=stage, **data), sort_keys=True), flush=True)


def boundary_stats(tri):
    assert tri.isValid() and tri.isOrientable() and tri.isConnected()
    assert tri.countBoundaryComponents() == 1
    boundary = tri.boundaryComponent(0)
    surface = boundary.build()
    assert surface.isClosed() and surface.isOrientable() and surface.eulerChar() == 0
    return {'tetrahedra': tri.size(), 'vertices': tri.countVertices(),
            'ideal': tri.isIdeal(), 'boundary_triangles': surface.size(),
            'boundary_vertices': surface.countVertices(), 'boundary_euler': surface.eulerChar()}


def native_copy(source, regina):
    data = source._get_tetrahedra_gluing_data()
    result = regina.Triangulation3()
    tetrahedra = result.newTetrahedra(len(data))
    for index, (neighbours, permutations) in enumerate(data):
        for face, (neighbour, perm) in enumerate(zip(neighbours, permutations, strict=True)):
            if (index, face) < (neighbour, perm[face]):
                tetrahedra[index].join(face, tetrahedra[neighbour], regina.Perm4(*perm))
    for tet, (neighbours, permutations) in zip(tetrahedra, data, strict=True):
        for face, (neighbour, perm) in enumerate(zip(neighbours, permutations, strict=True)):
            assert tet.adjacentTetrahedron(face).index() == neighbour
            assert [tet.adjacentGluing(face)[i] for i in range(4)] == perm
    return result


def boundary_cycle_is_essential(tri, cycle):
    # A simple closed curve in a torus is essential exactly when its mod-2
    # homology class is nonzero. Test if the cycle bounds a set of triangles.
    incident = {}
    for face in tri.boundaryComponent(0).triangles():
        for i in range(3):
            incident.setdefault(face.edge(i).index(), []).append(face.index())
    assert cycle <= incident.keys()
    neighbours = {}
    for edge, faces in incident.items():
        a, b = faces
        parity = edge in cycle
        neighbours.setdefault(a, []).append((b, parity))
        neighbours.setdefault(b, []).append((a, parity))
    start = next(iter(neighbours))
    values = {start: False}
    pending = [start]
    while pending:
        face = pending.pop()
        for other, parity in neighbours[face]:
            needed = values[face] ^ parity
            if other not in values:
                values[other] = needed
                pending.append(other)
            elif values[other] != needed:
                return True
    assert len(values) == len(neighbours)
    return False


def triangle_probe(tri):
    boundary_edges = {edge.index() for edge in tri.boundaryComponent(0).edges()}
    internal = 0
    embedded = 0
    essential = []
    for face in tri.triangles():
        if face.isBoundary():
            continue
        edges = {face.edge(i).index() for i in range(3)}
        if not edges <= boundary_edges:
            continue
        internal += 1
        if len(edges) == 3 and len({face.vertex(i).index() for i in range(3)}) == 3:
            embedded += 1
            if boundary_cycle_is_essential(tri, edges):
                essential.append({'triangle': face.index(), 'boundary_edges': sorted(edges)})
    report('literal_triangles', all_triangles=tri.countTriangles(),
           interior_with_boundary_edges=internal, embedded=embedded, essential=essential)


def prepare(folder, regina):
    import snappy

    report('versions', regina_distribution=version('regina'), regina=regina.versionString(),
           snappy=snappy.__version__)
    # Removing one unknotted Whitehead component by meridian filling leaves
    # the exterior of the other unknot, with its single ideal torus.
    control = snappy.Link('L5a1').exterior(with_hyperbolic_structure=False)
    control.dehn_fill((1, 0), 1)
    control = control.filled_triangulation()
    control = native_copy(control, regina)
    report('ideal_solid_torus_control', **boundary_stats(control))
    assert control.isIdeal() and control.truncateIdeal() and not control.isIdeal()
    report('compact_solid_torus_control', **boundary_stats(control))
    control.simplify()
    assert control.isSolidTorus() and control.hasSimpleCompressingDisc()
    face = control.boundaryComponent(0).triangle(0)
    edges = {face.edge(i).index() for i in range(3)}
    assert len(edges) == 3 and not boundary_cycle_is_essential(control, edges)
    assert boundary_cycle_is_essential(control, {min(edges)})
    report('solid_torus_control', simple_compression=True, **boundary_stats(control))

    data = SOURCE.read_bytes()
    assert sha256(data).hexdigest() == SOURCE_HASH
    ideal = snappy.Triangulation(data.decode('ascii').strip(), remove_finite_vertices=False)
    assert ideal.num_cusps() == 1 and ideal.cusp_info(0).is_complete
    assert ideal.cusp_info(0).topology == 'torus cusp' and ideal.is_orientable()
    assert ideal.num_tetrahedra() == 3451 and ideal._num_fake_cusps() == 0
    # Keep the oriented basis and cusp indices in the SnapPy copy. Native
    # Regina receives exactly the same labeled face pairings.
    restored = snappy.Triangulation(ideal._to_string(), remove_finite_vertices=False)
    assert ideal._get_tetrahedra_gluing_data() == restored._get_tetrahedra_gluing_data()
    assert (ideal._get_cusp_indices_and_peripheral_curve_data()
            == restored._get_cusp_indices_and_peripheral_curve_data())
    compact = native_copy(ideal, regina)
    report('marked_import', face_pairings_and_peripheral_arrays_match=True,
           **boundary_stats(compact))
    assert compact.truncateIdeal() and not compact.isIdeal()
    report('truncated', **boundary_stats(compact))
    assert regina.PacketOfTriangulation3(compact).save(str(folder / 'compact.rga'))


def worker(stage, folder):
    import regina

    if stage == 'prepare':
        prepare(folder, regina)
    else:
        source = folder / ('compact.rga' if stage in ('simplify', 'triangles') else 'simplified.rga')
        tri = regina.open(str(source))
        assert tri is not None and not tri.isIdeal()
        report('input', **boundary_stats(tri))
        if stage == 'triangles':
            triangle_probe(tri)
        elif stage == 'simplify':
            tri.simplify()
            report('simplified', **boundary_stats(tri), homology=str(tri.homology()))
            assert tri.save(str(folder / 'simplified.rga'))
        elif stage == 'simple':
            result = tri.hasSimpleCompressingDisc()
            report('simple_compression', found=result)
        else:
            surface = tri.nonTrivialSphereOrDisc()
            if surface is None:
                report('normal_surface', found=False)
            else:
                boundary = surface.hasRealBoundary()
                disc = boundary and surface.isCompressingDisc()
                report('normal_surface', found=True, euler=str(surface.eulerChar()),
                       connected=surface.isConnected(), real_boundary=boundary,
                       compressing_disc=disc)
                if disc:
                    gluings = []
                    for tet in tri.tetrahedra():
                        row = []
                        for face in range(4):
                            neighbour = tet.adjacentTetrahedron(face)
                            row.append(None if neighbour is None else
                                       [neighbour.index(), str(tet.adjacentGluing(face))])
                        gluings.append(row)
                    report('disk_certificate', vector=[str(x) for x in surface.vector()],
                           encoding=surface.encoding().intValue(), gluings=gluings)


def supervise(stage, folder):
    # Darwin rusage_info_v0, oversized to keep storage independent of padding.
    proc = ctypes.CDLL('/usr/lib/libproc.dylib').proc_pid_rusage
    proc.argtypes = [ctypes.c_int, ctypes.c_int, ctypes.c_void_p]
    proc.restype = ctypes.c_int
    counters = (ctypes.c_uint64 * 32)()
    start = monotonic()
    stop_at = start + TIME_LIMIT - 0.05
    ctrl = subprocess.Popen([sys.executable, '-B', __file__, '--worker', stage, str(folder)])
    peak = 0
    samples = 0
    stopped = None
    while ctrl.poll() is None:
        if proc(ctrl.pid, 0, ctypes.byref(counters)) == 0:
            peak = max(peak, counters[9])  # ri_phys_footprint, in bytes
            samples += 1
        remaining = stop_at - monotonic()
        if remaining <= 0 or peak >= MEMORY_LIMIT:
            stopped = 'time' if remaining <= 0 else 'memory'
            ctrl.kill()
            break
        sleep(min(0.1, remaining))
    outcome = ctrl.wait()
    report(stage, return_code=outcome, wall_seconds=round(monotonic() - start, 3),
           sampled_peak_bytes=peak, memory_samples=samples, stopped=stopped)
    return outcome == 0


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--worker', choices=['prepare', 'triangles', 'simplify', 'simple', 'normal'])
    parser.add_argument('--triangles-only', action='store_true', help='skip the bulk simplifier')
    parser.add_argument('folder', nargs='?', type=Path)
    args = parser.parse_args()
    if args.worker:
        worker(args.worker, args.folder)
    else:
        with tempfile.TemporaryDirectory(prefix='m2c-e72-') as temporary:
            folder = Path(temporary)
            stages = ('prepare', 'triangles')
            if not args.triangles_only:
                stages += ('simplify', 'simple', 'normal')
            for stage in stages:
                if not supervise(stage, folder):
                    break
