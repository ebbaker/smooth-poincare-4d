"""CERT E07. Integral Euler cost of oriented boundary words in a rose."""
from functools import lru_cache
from hashlib import sha256
from pathlib import Path
import json
import resource
import time

def inverse(w):
    return w.swapcase()[::-1]

@lru_cache(maxsize=32768)
def necklace(w):
    stack = []
    for a in w:
        if stack and stack[-1] == a.swapcase():
            stack.pop()
        else:
            stack.append(a)
    i, j = 0, len(stack)
    while i + 1 < j and stack[i] == stack[j - 1].swapcase():
        i += 1
        j -= 1
    r = ''.join(stack[i:j])
    return min((r[k:] + r[:k] for k in range(len(r))), default='')

def state(words):
    return tuple(sorted(filter(None, map(necklace, words)), key=lambda r: (len(r), r)))

def run():
    start = time.monotonic()
    expansions = matches = 0

    @lru_cache(maxsize=120000)
    def accepts(words, budget):
        nonlocal expansions, matches
        expansions += 1
        if expansions % 64 == 1:
            if (time.monotonic() - start > 180 or expansions > 5000000
                    or matches > 80000000 or resource.getrusage(resource.RUSAGE_SELF).ru_maxrss > 512 * 1024**2):
                raise RuntimeError("E07 resource cap")
        if not words:
            return True
        if budget < 0:
            return False
        w, *rest = words
        a = w[0].swapcase()
        for i, z in enumerate(rest):
            if z == necklace(inverse(w)) and accepts(tuple(rest[:i]+rest[i+1:]), budget):
                return True
        if not budget:
            return False
        for j in range(1, len(w)):
            if w[j] == a:
                matches += 1
                child = state(rest + [w[1:j], w[j+1:]])
                if accepts(child, budget-1):
                    return True
        for i, z in enumerate(rest):
            for j, ch in enumerate(z):
                if ch == a:
                    matches += 1
                    merged = necklace(w[1:] + z[j+1:] + z[:j])
                    if merged and accepts(state(rest[:i] + rest[i+1:] + [merged]), budget-1):
                        return True
        return False

    cert = Path(__file__).resolve().parents[3] / '05_certificates/numerics/e47_realized_partners_receipt.json'
    raw = cert.read_bytes()
    assert sha256(raw).hexdigest() == '969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6'
    native = next(row for row in json.loads(raw)['mounts'] if row['tag'] == 168)
    h = 'xyxYXY'
    w = h + 'y' + inverse(h) + 'Y'
    for name, u, v in [('fourth power', 'x', 'x' + w*4), ('tag 168', *native['partners'])]:
        words = [v, inverse(u)]
        outcomes = {}
        for degree, cost in [(1,0), (1,2), (1,4), (2,6)]:
            if degree == 2 and (outcomes[2] or not outcomes[4]):
                continue
            answer = accepts(state(words * degree), cost)
            outcomes[cost] = answer
            print(name, 'copies',degree,'budget',cost,answer,'cumulative states',expansions,'matches',matches,flush=True)
    print('seconds',round(time.monotonic()-start,3),'peak_rss_bytes',resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)

if __name__ == '__main__':
    run()
