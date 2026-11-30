"""Retry failed drill words in the saved original triangulation and peripheral basis."""
import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import sys

import snappy
from run_census import next_geometry, prepare_seed, search


class RestrictedSpectrum:
    """Run the pilot's existing search loop only on exact matching spectrum rows."""

    def __init__(self, exterior, failed, bits_prec=None):
        self.bits_prec = bits_prec
        self.exterior = exterior.copy()
        self.failed = failed

    def drill_word(self, word):
        if self.bits_prec is None:
            return self.exterior.drill_word(word)
        return self.exterior.drill_word(word, bits_prec=self.bits_prec)

    def __getattr__(self, attr):
        return getattr(self.exterior, attr)

    def length_spectrum(self, cutoff, **kwargs):
        group = self.fundamental_group(simplify_presentation=False)
        self.matched = []
        subset = []
        for original in self.failed:
            index = original['index']
            word = original['word']
            length = group.complex_length(word)
            if abs(complex(length) - complex(*original['length'])) < 1e-6:
                self.matched.append(index)
                subset.append(dict(word=word, length=length))
        return subset


class RestartSeed:
    def __init__(self, exterior, failed, bits_prec=None):
        self.exterior = RestrictedSpectrum(exterior, failed, bits_prec)

    def copy(self):
        return self.exterior


def precision_retries(exterior, data, records):
    for i, old in enumerate(records):
        if 'InsufficientPrecisionError' not in old['status']:
            continue
        original = old['index']
        for bits in [160, 256]:
            seed = RestartSeed(exterior, [old], bits)
            new = search(seed, data['cutoff'], nmax=data['nmax'])
            if new:
                row = new[0]
                row['index'] = original
                row['precision_history'] = old.get('precision_history', []) + [
                    dict(bits=old.get('bits_prec',53), status=old['status'])]
                row['bits_prec'] = bits
                records[i] = old = row
                if 'InsufficientPrecisionError' not in row['status']:
                    break


def retry(data):
    sys.setrecursionlimit(20000)
    exterior, _, _ = prepare_seed(data['seed']['index'])
    for _ in range(data.get('dirichlet_restarts', 0)):
        try:
            search(exterior, data['cutoff'], nmax=data['nmax'])
        except RuntimeError as error:
            if 'Dirichlet construction failed' not in str(error):
                raise
        next_geometry(exterior)
    # A serialized SnapPea triangulation can reload with a new presentation.
    # Regenerate the original PD exterior and check its combinatorics first.
    saved = snappy.Manifold(data['seed_triangulation'])
    if saved.triangulation_isosig() != exterior.triangulation_isosig():
        raise ValueError('regenerated seed has different decorated triangulation')
    seed = RestartSeed(exterior, data['drilling_failures'])
    records = search(seed, data['cutoff'], nmax=data['nmax'])
    for row, original_index in zip(records, seed.exterior.matched):
        row['index'] = original_index
    missing = [r['index'] for r in data['drilling_failures']
               if r['index'] not in seed.exterior.matched]
    precision_retries(exterior, data, records)
    return dict(records=records, unmatched=missing,
                counts=dict(Counter(r['status'].split(':')[0] for r in records)))


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('seed', type=Path)
    p.add_argument('output', type=Path)
    args = p.parse_args()
    raw = args.seed.read_bytes()
    result = retry(json.loads(raw))
    result['seed_sha256'] = sha256(raw).hexdigest()
    with args.output.open('x') as stream:
        json.dump(result, stream, indent=1)
        stream.write('\n')
    print('Retry', result['counts'], 'unmatched', len(result['unmatched']))
