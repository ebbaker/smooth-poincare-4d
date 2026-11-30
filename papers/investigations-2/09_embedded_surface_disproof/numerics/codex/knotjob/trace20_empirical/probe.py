"""Measure complete prefixes of KnotJob's even Sq1 Z/4 chain computation."""
import argparse
import json
from pathlib import Path
import time

import jpype

p = argparse.ArgumentParser(description=__doc__)
p.add_argument('jvm')
p.add_argument('jar')
p.add_argument('order', help='comma-separated original PD row numbers')
args = p.parse_args()
order = [int(i) for i in args.order.split(',')]
folder = Path(__file__).resolve().parent
pd = json.loads((folder.parents[2] / 'claude/esd_friends/out/pipeline_17nh10647.json').read_text())['20']['pd']
assert sorted(order) == list(range(len(pd)))
jpype.startJVM(args.jvm, '-Xmx2200m', '-XX:ActiveProcessorCount=1', '-XX:+UseSerialGC',
               '-Djava.awt.headless=true', classpath=[args.jar])
J = jpype.JClass
A = jpype.JArray(jpype.JInt)
AA = jpype.JArray(jpype.JInt, 2)
paths = [[x + 1 for x in pd[i]] for i in order]
link = J('knotjob.links.Link')(A([1] * len(pd)), AA(paths), 0, f'{order.index(0)},0')
link = J('knotjob.links.Reidemeister').freeOfOne(link)
assert link.crossingLength() == len(pd) and link.components() == 1
assert all(list(link.getPath(i)) == paths[i] for i in range(len(pd)))
pos, neg = map(int, link.crossingSigns())
unit = J('knotjob.rings.ModN')(1, 4)
frame = J('knotjob.dialogs.DialogWrap')(None, None)
complex_cls = J('knotjob.homology.evenkhov.sinv.SInvComplex')
girth = list(link.totalGirthArray())
start = time.monotonic()
c = complex_cls(link.getCross(0), link.getPath(0), -neg, pos - 2 * neg, False,
                True, True, False, unit, frame, frame.getAbortInfo())
tsum = -1 - sum(abs(int(x)) for x in list(link.getCrossings())[1:])
print(json.dumps(dict(positive=pos, negative=neg, knots=link.components(),
                      first=order[0])), flush=True)
for u in range(1, len(order)):
    path = link.getPath(u)
    orient = c.negContains(path[0]) or c.negContains(path[2]) or c.posContains(path[1]) or c.posContains(path[3])
    next_complex = complex_cls(link.getCross(u), path, 0, 0, orient, True, True, False, unit, None, None)
    c.modifyComplex(next_complex, 0, str(girth[u]), False)
    c.throwAway(tsum, 2)
    tsum += abs(int(link.getCross(u)))
    print(json.dumps([u + 1, int(c.totalObjects()), round(time.monotonic() - start, 4)]), flush=True)
