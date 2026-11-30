"""Independent re-verification of a certificate found in runs/<tag>.json; writes CERTIFICATE_<tag>/.
Usage: certify.py <tag> [original_pd_json key]"""
import sys, os, json, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import snappy
from bands import *

tag = sys.argv[1]
d = json.load(open(os.path.join(HERE, 'runs', tag + '.json')))
certs = [c for r in d['records'] for c in r.get('certificates', [])]
cert = certs[0]
outdir = os.path.join(HERE, 'CERTIFICATE_' + tag)
os.makedirs(outdir, exist_ok=True)
json.dump(cert, open(os.path.join(outdir, 'certificate.json'), 'w'), indent=1)
rep = {'tag': tag}
rep['verify_certificate'] = verify_certificate(cert)
pd0 = [tuple(x) for x in cert['original_pd']]
E0 = snappy.Link(pd0).exterior()
for k, st in enumerate(cert['steps']):
    dpd = [tuple(x) for x in st['diagram_pd']]
    if k == 0:
        rep['band1_diagram_isometric_to_original'] = bool(snappy.Link(dpd).exterior().is_isometric_to(E0))
    D = Diagram(dpd); band = band_from_json(st['band'])
    pd1, hint = apply_band(D, band, return_hint=True)
    D1 = Diagram(pd1, orient_hint=hint)
    # dual band check: undoing the band must give back the diagram's link
    a = band['a']
    dual = {'a': D.glue[a], 'path': [], 'over': [], 'b': D1.glue[a], 'h': 0}
    pd_back = apply_band(D1, dual)
    try:
        from spherogram.links.bands.merge_links import are_isometric_as_links
        same = bool(are_isometric_as_links(snappy.Link(pd_back), snappy.Link(dpd)))
    except Exception as e:
        same = repr(e)
    rep['step%d_dual_band_recovers_diagram_link' % k] = same
final = [tuple(x) for x in cert['steps'][-1]['result_pd']]
m = Diagram(final).num_components()
rep['final_components'] = m
rep['test_i_simplify'] = unlink_test_simplify(final, m, tries=8, seed=99)
rep['test_ii_group'] = unlink_test_group(final, m)
json.dump(rep, open(os.path.join(outdir, 'verification.json'), 'w'), indent=1, default=str)
print(json.dumps(rep, indent=1, default=str))
