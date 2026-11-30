"""Check signed peripheral maps and KnotJob's scan girths for second-diagram variants."""
import argparse
import hashlib
import json
from pathlib import Path
import sys

import snappy
import jpype

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
from replay import signed_knot_maps


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--jar', required=True)
    parser.add_argument('--jvm', required=True)
    args = parser.parse_args()
    jpype.startJVM(args.jvm, '-Xmx128m', '-Djava.awt.headless=true', classpath=[args.jar])
    creator = jpype.JClass('knotjob.links.LinkCreator')
    reidemeister = jpype.JClass('knotjob.links.Reidemeister')
    origin = HERE.parents[1]/'hexagon/knotjob_friend_diagram1.txt'
    ref = snappy.Link(json.loads(origin.read_text().split('PD ', 1)[1])).exterior()
    pd2 = json.loads((HERE/'knotjob_friend_diagram2.txt').read_text().split('PD ',1)[1])
    assert pd2 == json.loads((HERE/'input2.json').read_text())
    report = {}
    for path in [HERE/'input2.json', HERE/'ordered.json', *sorted(HERE.glob('trial_*.json'))]:
        pd = json.loads(path.read_text())
        link = creator.enterPDCode(json.dumps(pd), 'K', True, None, None).chosenLink()
        even = reidemeister.freeOfOne(link)
        odd = even.breakUp().girthDiscMinimize()
        profiles = {}
        for label, prepared in [('even', even), ('odd', odd)]:
            widths = list(map(int, prepared.totalGirthArray()))
            profiles[label] = dict(girth=max(widths), cost=sum(3**w for w in widths), widths=widths)
        report[path.name] = dict(signed_maps_to_published_diagram1=signed_knot_maps(snappy.Link(pd).exterior(), ref),
                                 sha256=hashlib.sha256(path.read_bytes()).hexdigest(), profiles=profiles)
    print(json.dumps(report,indent=2))


if __name__ == '__main__':
    main()
