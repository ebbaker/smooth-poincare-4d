"""Bounded exact search of all low-frontier prefixes obeying KnotJob's PD tie rule."""
from functools import lru_cache
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
def scan(pd, width):
    n = len(pd)
    masks = [sum(1 << v for v in crossing) for crossing in pd]
    opposite = [{(1 << crossing[i]) | (1 << crossing[i+2]) for i in (0,1)} for crossing in pd]
    full = (1 << n) - 1
    @lru_cache(maxsize=None)
    def suffix(used, cut):
        if used == full:
            return 0, ()
        rank = -1
        choices = []
        for i in range(n):
            if used >> i & 1:
                continue
            overlap = cut & masks[i]
            priority = 0 if overlap in opposite[i] else overlap.bit_count()
            if priority > rank:
                choices.clear()
                rank = priority
            if priority == rank:
                choices.append(i)
        result = None
        for i in choices:
            newcut = cut ^ masks[i]
            size = newcut.bit_count()
            if size > width:
                continue
            after = suffix(used | (1 << i), newcut)
            if after is not None:
                cost = 3**size + after[0]
                if result is None or cost < result[0]:
                    result = cost, (i,)+after[1]
        return result
    result = suffix(0,0)
    info = suffix.cache_info()
    suffix.cache_clear()
    return result, info.misses


if __name__ == '__main__':
    pd = json.loads((HERE/'input2.json').read_text())
    counts = {}
    for cap in (10,12,14):
        best, count = scan(pd, cap)
        counts[cap] = count
        print(cap, count, best and best[0], flush=True)
        if best is not None:
            ordered = [pd[i] for i in best[1]]
            (HERE/'ordered.json').write_text(json.dumps(ordered)+'\n')
            (HERE/'order_result.json').write_text(json.dumps(dict(states=counts, cost=best[0],
                 cap=cap, path=best[1]),indent=2)+'\n')
            break
