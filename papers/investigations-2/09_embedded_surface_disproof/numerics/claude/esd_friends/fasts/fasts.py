"""Python wrapper for the `fasts` binary (Rasmussen s-invariant over F_p from a PD code).

    from fasts import s_fast
    s = s_fast(pd, p)               # pd: list of 4-lists in SnapPy/spherogram PD convention
    s, info = s_fast(pd, p, return_info=True)

Command line:  python fasts.py <pd.json> <p> [extra fasts options]
"""
import json, os, re, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
FASTS_BIN = os.path.join(HERE, 'fasts')

_RE_S = re.compile(r'^s_F(\d+) = (-?\d+)$', re.M)
_RE_T = re.compile(r'^time (\S+)s (.*)$', re.M)


class FastsError(RuntimeError):
    pass


def s_fast(pd, p, timeout=None, extra_args=(), return_info=False):
    """Rasmussen s-invariant of the knot with PD code `pd` over F_p (p = 2 or an odd prime).

    Raises FastsError if the binary reports an error, subprocess.TimeoutExpired on timeout
    (the child process is killed)."""
    pd = [list(map(int, c)) for c in pd]
    fd, path = tempfile.mkstemp(suffix='.json', prefix='fasts_pd_')
    try:
        with os.fdopen(fd, 'w') as f:
            json.dump(pd, f)
        cmd = [FASTS_BIN, path, str(int(p))] + list(extra_args)
        r = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout)
        m = _RE_S.search(r.stdout)
        if r.returncode != 0 or not m:
            raise FastsError('fasts failed (rc=%s): %s %s' % (r.returncode, r.stdout.strip()[-500:], r.stderr.strip()[-500:]))
        s = int(m.group(2))
        if return_info:
            t = _RE_T.search(r.stdout)
            info = {'stdout': r.stdout, 'stderr': r.stderr}
            if t:
                info['time'] = float(t.group(1))
                info['details'] = t.group(2)
            return s, info
        return s
    finally:
        try:
            os.unlink(path)
        except OSError:
            pass


if __name__ == '__main__':
    if len(sys.argv) < 3:
        print(__doc__)
        sys.exit(2)
    pd = json.load(open(sys.argv[1]))
    s, info = s_fast(pd, int(sys.argv[2]), extra_args=sys.argv[3:], return_info=True)
    sys.stdout.write(info['stdout'])
