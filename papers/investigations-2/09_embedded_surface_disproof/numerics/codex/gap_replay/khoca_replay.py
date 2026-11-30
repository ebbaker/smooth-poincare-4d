"""Calculate unreduced s on one verified PD, with a bounded subprocess."""
import argparse
import ctypes
import hashlib
import json
from pathlib import Path
import random
import re
import resource
import subprocess
import sys
import time


def measured_tree(mypd, tree):
    """Check the input leaves and count boundary points after each gluing."""
    leaves = []
    widths = []

    def visit(node):
        if isinstance(node, int):
            leaves.append(node)
            boundary = set()
            for label in mypd[node][1:]:
                boundary.symmetric_difference_update({label})
        else:
            left, right = visit(node[0]), visit(node[1])
            if not left.intersection(right):
                raise ValueError('disconnected merge')
            boundary = left ^ right
        widths.append(len(boundary))
        return boundary

    outer = visit(tree)
    if sorted(leaves) != list(range(len(mypd))) or len(outer) != 2:
        raise ValueError('invalid cut-knot tree')
    return max(widths), tree


def worker(pd, field, seed, threads, tree=None, lee=False):
    from khoca import InteractiveCalculator, khoca
    random.seed(seed)
    khoca.NUM_THREADS = threads
    # X^2-X splits over each field. Over odd characteristic it is the
    # filtered change of variable Y=2X-1 from the usual Lee deformation.
    if lee and field == 2:
        raise ValueError('the Lee presentation requires characteristic different from 2')
    algebra, root = ((-1, 0), 1) if lee else ((0, -1), 0)
    calculator = InteractiveCalculator(1 if field == 0 else field, algebra, root)
    default_schedule = khoca.generate_girth_optimised_tree
    try:
        if tree is not None:
            khoca.generate_girth_optimised_tree = lambda mypd: measured_tree(mypd, tree)
        raw, lines = calculator([[x + 1 for x in row] for row in pd],
                                'calcnonred0', print_messages=True)
    finally:
        khoca.generate_girth_optimised_tree = default_schedule
    assert len(raw) == 1 and 'Unreduced Homology:' in lines
    assert lines[-2].endswith('= infinity:')
    match = re.fullmatch(r't\^0q\^(-?\d+) \+ t\^0q\^(-?\d+)', lines[-1])
    if not match:
        raise ValueError('unexpected terminal page: ' + lines[-1])
    low, high = sorted(map(int, match.groups()))
    if high - low != 2:
        raise ValueError('unexpected filtration separation')
    return {'s': low + 1, 'page': lines[-2], 'generators': lines[-1]}


def resident_size(pid):
    if sys.platform == 'darwin':
        data = (ctypes.c_uint64 * 12)()
        size = ctypes.CDLL('/usr/lib/libproc.dylib').proc_pidinfo(
            pid, 4, 0, data, ctypes.sizeof(data))
        if size == ctypes.sizeof(data):
            return data[1]
    else:
        try:
            for line in Path(f'/proc/{pid}/status').read_text().splitlines():
                if line.startswith('VmRSS:'):
                    return 1024 * int(line.split()[1])
        except FileNotFoundError:
            pass
    return None


def run(args):
    data = json.loads(args.input.read_text())
    pd = data['pd'] if isinstance(data, dict) else data
    if args.worker:
        tree_key = 'khoca_tree_original' if args.original_tree else 'khoca_tree'
        tree = data[tree_key] if args.tree or args.original_tree else None
        if args.path:
            order = data['khoca_closed_scan_order']
            cut_arc = data['khoca_cut_arc']
            # The last crossing is incident to the opened arc. Renumbering
            # by a cyclic shift preserves the PD and puts the cut at 2n-1.
            assert cut_arc in pd[order[-1]]
            pd = [[(arc-cut_arc-1) % (2*len(pd)) for arc in row] for row in pd]
            tree = order[0]
            for crossing in order[1:]:
                tree = [tree, crossing]
        print(json.dumps(worker(pd, args.field, args.seed, args.threads, tree, args.lee)))
        return
    from importlib.metadata import version
    digest = hashlib.sha256(json.dumps(pd, separators=(',', ':')).encode()).hexdigest()
    command = [sys.executable, __file__, *sys.argv[1:], '--worker']
    start = time.monotonic()
    child = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    peak = 0
    state = None
    while child.poll() is None:
        rss = resident_size(child.pid)
        if rss is not None:
            peak = max(peak, rss)
        if peak > args.gib * 2**30:
            state = 'memory limit'
        elif time.monotonic() - start > args.seconds:
            state = 'time limit'
        if state:
            child.kill()
            break
        time.sleep(0.2)
    out, err = child.communicate()
    usage = resource.getrusage(resource.RUSAGE_CHILDREN)
    result = {'field': 'Q' if args.field == 0 else f'F{args.field}',
              'khoca': version('khoca'), 'pd_sha256': digest,
              'cutoffs': {'wall_seconds': args.seconds, 'rss_gib': args.gib},
              'seed': args.seed, 'threads': args.threads,
              'schedule': ('closed scan path' if args.path else 'original tree' if args.original_tree
                           else 'rotated tree' if args.tree else 'default'),
              'polynomial': 'X^2-1' if args.lee else 'X^2-X',
              'child_cpu_seconds': round(usage.ru_utime + usage.ru_stime, 2),
              'returncode': child.returncode,
              'sampled_peak_bytes': peak or None, 'wall_seconds': round(time.monotonic() - start, 2),
              'status': state or ('computed' if child.returncode == 0 else 'error')}
    if result['status'] == 'computed':
        result.update(json.loads(out))
    elif err:
        result['diagnostic'] = err[-650:]
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input', type=Path)
    parser.add_argument('field', type=int, choices=[0, 2, 3])
    parser.add_argument('--seconds', type=int, default=360)
    parser.add_argument('--gib', type=float, default=3)
    parser.add_argument('--threads', type=int, default=2)
    parser.add_argument('--seed', type=int, default=1907)
    parser.add_argument('--lee', action='store_true', help='use the odd-characteristic Lee presentation')
    schedules = parser.add_mutually_exclusive_group()
    schedules.add_argument('--path', action='store_true', help='use the stored linear order and endpoint cut')
    schedules.add_argument('--original-tree', action='store_true', help='use the earlier stored binary schedule')
    schedules.add_argument('--tree', action='store_true', help='use the connected subtrees stored with this PD')
    parser.add_argument('--worker', action='store_true', help=argparse.SUPPRESS)
    run(parser.parse_args())
