"""Compare fasts against the khoca oracle records in tests/oracle.json.

usage: python run_validation.py [--fields 2,3,5] [--check] [--extra "--no-trunc"] [--log FILE] [--kinds a,b]
Each record is run once per field; with --check the binary verifies d^2 = 0 and the filtration
degree of every matrix entry after every tensor/simplify step.
"""
import argparse, json, os, subprocess, sys, tempfile, time, collections

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.environ.get('FASTS_BIN', os.path.join(HERE, '..', 'fasts'))

ap = argparse.ArgumentParser()
ap.add_argument('--fields', default='2,3,5')
ap.add_argument('--check', action='store_true')
ap.add_argument('--extra', default='')
ap.add_argument('--log', default=None)
ap.add_argument('--kinds', default=None)
ap.add_argument('--maxc', type=int, default=1000)
ap.add_argument('--oracle', default=os.path.join(HERE, 'oracle.json'))
args = ap.parse_args()

recs = json.load(open(args.oracle))
if args.kinds:
    ks = set(args.kinds.split(','))
    recs = [r for r in recs if r['kind'] in ks]
recs = [r for r in recs if r['crossings'] <= args.maxc]
fields = [int(x) for x in args.fields.split(',')]
log = open(args.log, 'w') if args.log else None

def out(line):
    print(line, flush=True)
    if log:
        log.write(line + '\n'); log.flush()

out('# fasts validation  %s  binary=%s  extra=%r check=%s  records=%d fields=%s' % (
    time.strftime('%Y-%m-%d %H:%M:%S'), os.path.realpath(BIN), args.extra, args.check, len(recs), fields))
stats = collections.Counter()
fails = []
t0 = time.time()
tmp = tempfile.NamedTemporaryFile('w', suffix='.json', delete=False); tmp.close()
for r in recs:
    json.dump(r['pd'], open(tmp.name, 'w'))
    for F in fields:
        want = r['s'].get(str(F))
        if not isinstance(want, int):
            stats['oracle_error'] += 1
            out('ORACLE-ERROR %s F%d %r' % (r['name'], F, want)); continue
        cmd = [BIN, tmp.name, str(F)] + (['--check'] if args.check else []) + args.extra.split()
        p = subprocess.run(cmd, capture_output=True, text=True)
        got = None
        for line in p.stdout.splitlines():
            if line.startswith('s_F'):
                got = int(line.split('=')[1])
        key = (r['kind'], F)
        if log:
            log.write('%s %-24s %-8s n=%-3d F%d oracle=%r fasts=%r\n' % ('ok  ' if got == want else 'FAIL', r['name'], r['kind'], r['crossings'], F, want, got))
        if got == want:
            stats['ok'] += 1; stats[('ok',) + key] += 1
        else:
            stats['FAIL'] += 1; stats[('FAIL',) + key] += 1
            fails.append((r['name'], F, want, got))
            out('FAIL %s (%s, %d crossings) F%d: oracle %r fasts %r  %s' % (r['name'], r['kind'], r['crossings'], F, want, got, (p.stdout + p.stderr).strip()[-300:]))
os.unlink(tmp.name)
out('# summary: %d comparisons ok, %d failures, %d oracle errors, %.1fs' % (stats['ok'], stats['FAIL'], stats['oracle_error'], time.time() - t0))
kinds = sorted(set(k[1] for k in stats if isinstance(k, tuple)))
for kd in kinds:
    for F in fields:
        out('#   %-9s F%d: ok %4d  fail %d' % (kd, F, stats[('ok', kd, F)], stats[('FAIL', kd, F)]))
if fails:
    out('# FAILURES: %r' % fails[:50])
