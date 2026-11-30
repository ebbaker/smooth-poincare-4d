#!/usr/bin/env python
"""Search driver for bands.py: 1-band and 2-band ribbon searches on one or more diagrams of a knot.

  search.py run --pd-json FILE [--key K] --tag TAG [--max-len 2] [--two-band] [--budget SEC]
            [--alt-backtrack N] [--alt-exterior N] [--stop-at-cert]

Writes runs/<tag>.json incrementally.  See README.md."""
import sys, os, json, time, random, argparse, subprocess
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import snappy
from bands import *

PY = sys.executable


def now():
    return time.process_time()


def exterior_alt_diagrams(pd, count, seed, timeout=240):
    """Other diagrams of the same knot from randomized triangulations of the exterior, generated in a
    short-lived subprocess (exterior_to_link leaks memory)."""
    code = r'''
import sys, json, random
import snappy
pd = json.loads(sys.argv[1]); count = int(sys.argv[2]); seed = int(sys.argv[3])
random.seed(seed)
E = snappy.Link([tuple(x) for x in pd]).exterior()
out = []
for i in range(count * 3):
    if len(out) >= count: break
    F = E.copy()
    for j in range(1 + i % 4): F.randomize()
    try:
        L = F.exterior_to_link()
    except Exception as e:
        continue
    L.simplify('global')
    if len(L.link_components) != 1: continue
    out.append([list(x) for x in L.PD_code()])
print(json.dumps(out))
'''
    try:
        r = subprocess.run([PY, '-W', 'ignore', '-c', code, json.dumps(pd), str(count), str(seed)],
                           capture_output=True, text=True, timeout=timeout)
        return json.loads(r.stdout.strip().splitlines()[-1])
    except Exception as e:
        return []


def backtrack_alt_diagrams(pd, count, seed, steps=40, simplify='global'):
    rnd = random.Random(seed)
    st = random.getstate()
    out = []
    try:
        for i in range(count * 3):
            if len(out) >= count:
                break
            random.seed(rnd.randrange(10 ** 9))
            L = snappy.Link([tuple(x) for x in pd])
            L.backtrack(steps=steps)
            if simplify:
                L.simplify(simplify)
            if len(L.link_components) != 1:
                continue
            q = [list(x) for x in L.PD_code()]
            if q not in out:
                out.append(q)
    finally:
        random.setstate(st)
    return out


def same_knot(pd, E0):
    try:
        return bool(snappy.Link([tuple(x) for x in pd]).exterior().is_isometric_to(E0))
    except Exception as e:
        return None


def link_id(L):
    """Isotopy-class key for deduplication (hyperbolic: isometry signature of the link exterior,
    otherwise None)."""
    try:
        E = L.exterior()
        for i in range(3):
            if E.solution_type() == 'all tetrahedra positively oriented':
                return E.isometry_signature(of_link=True)
            E.randomize()
    except Exception:
        pass
    return None


class Searcher:
    def __init__(self, tag, out_path, max_len=2, max_twist=2, two_band=False, stop_at_cert=True,
                 sample_check=0.002, seed=0, log=sys.stdout, l1_limit=None, len2=1):
        self.tag = tag; self.out_path = out_path; self.max_len = max_len; self.max_twist = max_twist
        self.two_band = two_band; self.stop_at_cert = stop_at_cert; self.sample_check = sample_check
        self.rng = random.Random(seed); self.log = log; self.len2 = len2
        self.certs = []; self.records = []; self.l1_limit = l1_limit

    def p(self, *a):
        print(*a, file=self.log, flush=True)

    # -- unlink tests ----------------------------------------------------------------------
    def unlink_tests(self, pd, ncomp, E0=None):
        """Order: Spherogram simplify('basic') (ms), SnapPy group (ms), simplify('global') (0.1-1 s).
        If R1/R2 moves split off unknots and what is left is isometric to the input knot K (a nontrivial
        knot), the link is certainly not an unlink and the expensive test is skipped (returns 'skip')."""
        L = snappy.Link([tuple(x) for x in pd]); L.simplify('basic')
        ok1 = len(L.crossings) == 0 and L.unlinked_unknot_components == ncomp
        i1 = {'mode': 'basic', 'crossings_left': len(L.crossings)}
        try:
            ok2, i2 = unlink_test_group(pd, ncomp)
        except Exception as e:
            ok2, i2 = False, {'error': repr(e)[:100]}
        if ok1 or ok2:
            if not ok1:
                ok1, i1 = unlink_test_simplify(pd, ncomp, tries=4, seed=1)
            return ok1, i1, ok2, i2
        if (E0 is not None and L.unlinked_unknot_components >= 1 and len(L.link_components) >= 1
                and len(L.link_components) == E0.num_cusps()):
            # R1/R2 moves split off unknots and the rest is the (hyperbolic, hence non-trivial) base link
            try:
                if L.exterior().is_isometric_to(E0):
                    return 'skip', i1, False, i2
            except Exception:
                pass
        ok1, i1 = unlink_test_simplify(pd, ncomp, tries=0, seed=1)
        return ok1, i1, ok2, i2

    def record_cert(self, rec, steps, ok1, i1, ok2, i2, original_pd):
        cert = {'tag': self.tag, 'original_pd': [list(x) for x in original_pd], 'steps': steps,
                'certificate_type': [x for x, ok in (('simplify_global_to_0_crossings', ok1),
                                                      ('free_fundamental_group', ok2)) if ok],
                'simplify_info': i1, 'group_info': i2}
        self.certs.append(cert)
        rec.setdefault('certificates', []).append(cert)
        self.p('*** CERTIFICATE', self.tag, cert['certificate_type'])
        return cert

    # -- one diagram -----------------------------------------------------------------------
    def run_diagram(self, pd, label, original_pd, budget, two_band_budget=0.0):
        t_start = now()
        deadline_wall = time.time() + budget * 4 + 60     # safety net in wall-clock terms
        D = Diagram(pd)
        rec = {'label': label, 'crossings': D.n, 'max_len': self.max_len, 'max_twist': self.max_twist,
               'stage1': {}, 'stage2': {'L1_considered': 0}, 'certificates': []}
        self.records.append(rec)
        ff = FastFilter(D)
        E0 = snappy.Link([tuple(x) for x in pd]).exterior()
        if D.num_components() != 1 or E0.solution_type() != 'all tetrahedra positively oriented':
            E0 = None
        counts = rec['stage1']
        survivors = []
        cert_found = [False]

        def on_surv(band, nus):
            survivors.append((band, nus))
            return False
        cpu_deadline = t_start + budget
        # enumerate (process time based deadline checked inside via wall clock proxy)
        if getattr(self, 'long_only', False):
            surv = []
            counts.update({'enumerated': 0, 'filter_pass': 0, 'sample_checked': 0, 'sample_mismatch': 0,
                           'enum': {'raw': 0, 'pruned_slide': 0}})
        else:
            cap = getattr(self, 'stage1_cap', None)
            surv, counts = search_one_band(D, self.max_len, self.max_twist, pts=PTS, ff=ff,
                                           deadline=(time.time() + cap) if cap else None,
                                           sample_check=self.sample_check, rng=self.rng,
                                           counts=counts, log=self.log,
                                           on_survivor=None)
        if getattr(self, 'long_max', 0) >= 3:
            from bands import enumerate_long_uniform_bands
            lm = self.long_max
            cl = {}
            s_long, cl = search_one_band(D, self.max_len, self.max_twist, pts=PTS, ff=ff, sample_check=self.sample_check,
                                         rng=self.rng, counts=cl, log=self.log,
                                         enumerator=lambda D, comps=None, counts=None: enumerate_long_uniform_bands(
                                             D, 3, lm, self.max_twist, comps=comps, counts=counts))
            rec['stage1_long_uniform'] = {'max_len': lm, 'enumerated': cl['enumerated'], 'filter_pass': cl['filter_pass'],
                                          'raw': cl['enum']['raw'], 'pruned_slide': cl['enum']['pruned_slide'],
                                          'sample_checked': cl['sample_checked'], 'sample_mismatch': cl['sample_mismatch']}
            self.p('  [%s] %s long uniform bands (len 3..%d): enumerated %d, pass filter %d' % (
                self.tag, label, lm, cl['enumerated'], cl['filter_pass']))
            surv = surv + s_long
        counts['enum_cpu_s'] = round(now() - t_start, 1)
        counts['lk_nonzero'] = 0; counts['direct_nu_disagree'] = 0; counts['direct_nu_checked'] = 0
        counts['unlink_tests'] = 0; counts['unlink_success'] = 0
        counts['nu_not_exact'] = 0; counts['knotted_component'] = 0; counts['both_knotted'] = 0
        L1s = []
        cap = getattr(self, 'stage1_cap', None)
        t_surv = time.time()
        for si, (band, nus) in enumerate(surv):
            if cap and time.time() - t_surv > cap:
                counts['survivors_unprocessed'] = len(surv) - si
                break
            exact = all(v == D.num_components() + 1 for v in nus)
            if not exact and not self.two_band:
                counts['nu_not_exact'] += 1
                continue
            pd1, hint = apply_band(D, band, return_hint=True)
            D1 = Diagram(pd1, orient_hint=hint)
            assert D1.num_components() == D.num_components() + 1
            assert D1.n == D.n + abs(band['h']) + 2 * len(band['path'])
            lks = D1.linking_numbers()
            if si < 25 or (counts['direct_nu_checked'] < 60 and self.rng.random() < 0.02):   # independent re-computation
                counts['direct_nu_checked'] += 1
                dn = [D1.nu(p, t0) for (p, t0) in PTS]
                if dn != nus:
                    counts['direct_nu_disagree'] += 1
                    self.p('!!! fast/direct nu disagree on a survivor', dn, nus)
            if any(v != 0 for v in lks.values()):
                counts['lk_nonzero'] += 1
                continue
            kn = None
            if exact:
                kn = [certainly_knotted(D1, c) for c in range(D1.num_components())]
            if kn is not None and all(kn):
                counts['both_knotted'] += 1
            elif self.two_band and (label == 'given' or getattr(self, 'keep_all_L1', False)):
                # memory: keep only the PD and a compact orientation hint; D1 is rebuilt in stage 2
                hl = tuple(sorted(hint.items()))
                L1s.append((band, tuple(pd1), hl, kn))
            if not exact:
                counts['nu_not_exact'] += 1          # the unlink has nu = #components exactly
                continue
            if any(kn):
                counts['knotted_component'] += 1     # every component of an unlink is unknotted
                continue
            counts['unlink_tests'] += 1
            ok1, i1, ok2, i2 = self.unlink_tests(pd1, D1.num_components(), E0=E0)
            if ok1 == 'skip':
                counts['split_unknot_plus_K'] = counts.get('split_unknot_plus_K', 0) + 1
                continue
            if ok1 or ok2:
                counts['unlink_success'] += 1
                steps = [{'diagram_pd': [list(x) for x in pd], 'band': band_to_json(D, band),
                          'result_pd': [list(x) for x in pd1]}]
                self.record_cert(rec, steps, ok1, i1, ok2, i2, original_pd)
                if self.stop_at_cert:
                    break
        counts['cpu_s'] = round(now() - t_start, 1)
        self.p('  [%s] %s: %d crossings, stage1 enumerated %d (raw %d, pruned %d), pass filter %d, lk!=0 %d, '
               'nu!=2 %d, knotted comp %d, unlink-tested %d, success %d, sample checks %d (mismatch %d), '
               'survivor direct checks %d (disagree %d), cpu %.1fs' % (
                   self.tag, label, D.n, counts['enumerated'], counts['enum']['raw'], counts['enum']['pruned_slide'],
                   counts['filter_pass'], counts['lk_nonzero'], counts['nu_not_exact'], counts['knotted_component'],
                   counts['unlink_tests'], counts['unlink_success'],
                   counts['sample_checked'], counts['sample_mismatch'], counts['direct_nu_checked'],
                   counts['direct_nu_disagree'], counts['cpu_s']))
        self.save()
        self.pending = getattr(self, 'pending', [])
        if not (rec['certificates'] and self.stop_at_cert) and self.two_band and L1s:
            self.pending.append((rec, D, pd, L1s, original_pd))
            if two_band_budget > 0:
                self.stage2(rec, D, pd, L1s, original_pd, two_band_budget)
                self.pending.pop()
        self.save()
        return rec

    def stage2(self, rec, D, pd, L1s, original_pd, budget):
        t0 = now(); s2 = rec['stage2']
        for k in ('L1_total', 'L1_dupe', 'L1_both_knotted', 'L1_split_same_knot', 'L1_searched', 'enumerated',
                  'filter_pass', 'lk_nonzero', 'unlink_tests', 'unlink_success', 'timeout_skipped'):
            s2.setdefault(k, 0)
        s2['L1_total'] = len(L1s)
        E0 = snappy.Link([tuple(x) for x in pd]).exterior()
        prepared = []; seen = set()
        st = random.getstate()
        for band, pd1, hl, kn in L1s:
            if now() - t0 > budget:
                s2['timeout_skipped'] += 1
                continue
            D1 = Diagram(pd1, orient_hint=dict(hl))
            if kn is None:
                kn = [certainly_knotted(D1, c) for c in range(2)]
                if all(kn):
                    s2['L1_both_knotted'] += 1; continue
            random.seed(7)
            L = snappy.Link([tuple(x) for x in pd1])
            Lb = L.copy(); Lb.simplify('basic')
            if Lb.unlinked_unknot_components >= 1 and len(Lb.link_components) == 1:
                try:
                    if Lb.exterior().is_isometric_to(E0):
                        s2['L1_split_same_knot'] += 1; continue
                except Exception:
                    pass
            if getattr(self, 'cheap_prep', False):
                # no global simplification / signature dedupe: search the raw L1 diagram directly
                allowed = {c for c in range(2) if not kn[1 - c]}
                prepared.append((D1.n, band, pd1, D1, 'raw', allowed))
                continue
            Ls = L.copy(); Ls.simplify('global')
            key = None
            if Ls.unlinked_unknot_components == 0 and len(Ls.link_components) == 2:
                key = link_id(Ls)
            if key is not None:
                if key in seen:
                    s2['L1_dupe'] += 1; continue
                seen.add(key)
            # split off an unknot and the rest is K itself: redundant with the 1-band search
            if Ls.unlinked_unknot_components >= 1 and len(Ls.link_components) == 1:
                try:
                    if Ls.exterior().is_isometric_to(E0):
                        s2['L1_split_same_knot'] += 1; continue
                except Exception:
                    pass
            # one component of L1 must be the unknot (it survives to the final unlink)
            allowed = {c for c in range(2) if not kn[1 - c]}
            # diagram for the second band: the simplified one if it is verifiably the same link
            use = D1; how = 'raw'
            if len(Ls.link_components) == 2 and Ls.unlinked_unknot_components == 0 and len(Ls.crossings) < D1.n:
                try:
                    from spherogram.links.bands.merge_links import are_isometric_as_links
                    if are_isometric_as_links(L, Ls):
                        q = [tuple(x) for x in Ls.PD_code()]
                        Dq = Diagram(q)
                        # component correspondence: map allowed components by unknottedness pattern
                        knq = [certainly_knotted(Dq, c) for c in range(2)]
                        if sorted(knq) == sorted(kn):
                            use = Dq; how = 'simplified'
                            allowed = {c for c in range(2) if not knq[1 - c]}
                except Exception:
                    pass
            prepared.append((use.n, band, pd1, use, how, allowed))
        random.setstate(st)
        prepared.sort(key=lambda x: x[0])
        for (nc, band, pd1, use, how, allowed) in prepared:
            if now() - t0 > budget:
                s2['timeout_skipped'] += 1
                continue
            s2['L1_searched'] += 1
            E1 = None
            try:
                E1 = snappy.Link([tuple(x) for x in use.pd]).exterior()
                if E1.solution_type() != 'all tetrahedra positively oriented':
                    E1 = None
            except Exception:
                E1 = None
            cnt = {}
            surv, cnt = search_one_band(use, self.len2, self.max_twist, comps=allowed, counts=cnt,
                                        sample_check=self.sample_check, rng=self.rng, log=self.log)
            s2['enumerated'] += cnt['enumerated']; s2['filter_pass'] += cnt['filter_pass']
            for band2, nus in surv:
                pd2, hint = apply_band(use, band2, return_hint=True)
                D2 = Diagram(pd2, orient_hint=hint)
                if any(v != 0 for v in D2.linking_numbers().values()):
                    s2['lk_nonzero'] += 1; continue
                if any(v != 3 for v in nus):
                    s2['nu_not_exact'] = s2.get('nu_not_exact', 0) + 1; continue
                if any(certainly_knotted(D2, c) for c in range(3)):
                    s2['knotted_component'] = s2.get('knotted_component', 0) + 1; continue
                s2['unlink_tests'] += 1
                ok1, i1, ok2, i2 = self.unlink_tests(pd2, 3, E0=E1)
                if ok1 == 'skip':
                    s2['split_unknot_plus_L1'] = s2.get('split_unknot_plus_L1', 0) + 1
                    continue
                if ok1 or ok2:
                    s2['unlink_success'] += 1
                    steps = [{'diagram_pd': [list(x) for x in pd], 'band': band_to_json(Diagram(pd), band),
                              'result_pd': [list(x) for x in pd1]},
                             {'diagram_pd': [list(x) for x in use.pd], 'band': band_to_json(use, band2),
                              'result_pd': [list(x) for x in pd2], 'diagram_from': how}]
                    self.record_cert(rec, steps, ok1, i1, ok2, i2, original_pd)
                    if self.stop_at_cert:
                        break
            if rec['certificates'] and self.stop_at_cert:
                break
        s2['cpu_s'] = round(now() - t0, 1)
        self.p('  [%s] stage2: L1 total %d, dupes %d, split-same %d, both-knotted %d, searched %d (skipped %d), '
               'enumerated %d, pass %d, unlink-tested %d, success %d, cpu %.1fs' % (
                   self.tag, s2['L1_total'], s2['L1_dupe'], s2['L1_split_same_knot'], s2['L1_both_knotted'],
                   s2['L1_searched'], s2['timeout_skipped'], s2['enumerated'], s2['filter_pass'],
                   s2['unlink_tests'], s2['unlink_success'], s2['cpu_s']))

    def save(self, extra=None):
        if not self.out_path:
            return
        d = {'tag': self.tag, 'records': self.records, 'certificates_found': len(self.certs)}
        if extra:
            d.update(extra)
        tmp = self.out_path + '.tmp'
        json.dump(d, open(tmp, 'w'))
        os.replace(tmp, self.out_path)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('cmd')
    ap.add_argument('--pd-json'); ap.add_argument('--key'); ap.add_argument('--name')
    ap.add_argument('--tag', required=True)
    ap.add_argument('--max-len', type=int, default=2)
    ap.add_argument('--len2', type=int, default=1)
    ap.add_argument('--two-band', action='store_true')
    ap.add_argument('--budget', type=float, default=600)
    ap.add_argument('--two-band-budget', type=float, default=0)
    ap.add_argument('--alt-backtrack', type=int, default=0)
    ap.add_argument('--alt-exterior', type=int, default=0)
    ap.add_argument('--no-stop', action='store_true')
    ap.add_argument('--seed', type=int, default=0)
    ap.add_argument('--long', type=int, default=0, help='also long uniform bands of path length 3..LONG')
    ap.add_argument('--long-only', action='store_true')
    ap.add_argument('--keep-all-L1', action='store_true', help='stage 2 also for alternative diagrams')
    ap.add_argument('--cheap-prep', action='store_true', help='stage 2 on raw L1 diagrams, no dedupe')
    a = ap.parse_args()
    if a.name:
        pd0 = [tuple(x) for x in snappy.Link(a.name).PD_code()]
    else:
        data = json.load(open(a.pd_json))
        if isinstance(data, list):
            rec = [r for r in data if str(r.get('index')) == str(a.key)][0]
        else:
            rec = data[str(a.key)]
        pd0 = [tuple(x) for x in rec['pd']]
    out = os.path.join(HERE, 'runs', a.tag + '.json')
    log = open(os.path.join(HERE, 'runs', a.tag + '.log'), 'a')
    S = Searcher(a.tag, out, max_len=a.max_len, two_band=a.two_band, stop_at_cert=not a.no_stop, seed=a.seed,
                 log=log, len2=a.len2)
    S.long_max = a.long; S.long_only = a.long_only; S.keep_all_L1 = a.keep_all_L1; S.cheap_prep = a.cheap_prep
    t0 = now()
    E0 = snappy.Link(pd0).exterior()
    S.p('== %s start: %d crossings, budget %.0fs cpu' % (a.tag, len(pd0), a.budget))
    diagrams = [('given', pd0)]
    S.save({'status': 'running'})
    n_d = 1 + a.alt_backtrack + a.alt_exterior
    per = a.budget / n_d
    rec = S.run_diagram(pd0, 'given', pd0, per, 0)
    alts = []
    if a.alt_backtrack:
        alts += [('backtrack%d' % i, q) for i, q in enumerate(backtrack_alt_diagrams(pd0, a.alt_backtrack, a.seed + 1))]
    if a.alt_exterior:
        alts += [('exterior%d' % i, q) for i, q in enumerate(exterior_alt_diagrams(pd0, a.alt_exterior, a.seed + 2))]
    for lab, q in alts:
        if S.certs and S.stop_at_cert:
            break
        if now() - t0 > a.budget:
            S.p('  budget exhausted before diagram', lab); break
        iso = same_knot(q, E0)
        if not iso:
            S.p('  diagram', lab, 'NOT confirmed isometric; skipped'); continue
        r = S.run_diagram([tuple(x) for x in q], lab, pd0, per, 0)
        r['isometric_to_given'] = iso
        S.save({'status': 'running'})
    # phase B: second band, in diagram order, until the overall budget is used
    t1 = now()
    for (rec, D, pd, L1s, opd) in list(getattr(S, 'pending', [])):
        if S.certs and S.stop_at_cert:
            break
        left = a.budget + a.two_band_budget - (now() - t0)
        if left <= 5:
            S.p('  no budget left for stage 2 of', rec['label']); rec['stage2']['skipped_no_budget'] = 1; continue
        S.stage2(rec, D, pd, L1s, opd, min(left, a.two_band_budget if a.two_band_budget else left))
        S.save({'status': 'running'})
    S.save({'status': 'done', 'cpu_s': round(now() - t0, 1)})
    S.p('== %s done: certificates %d, cpu %.0fs' % (a.tag, len(S.certs), now() - t0))


if __name__ == '__main__':
    main()
