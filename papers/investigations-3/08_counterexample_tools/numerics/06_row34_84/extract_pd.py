"""Make one timed recipient PD extraction and check its signed basis."""
from contextlib import redirect_stdout
import json
import resource
import signal
import sys
from time import monotonic

import snappy

from replay import ROW, IDENTITY, NEG_IDENTITY, read, matching_maps


def main():
    start = monotonic()
    signal.alarm(120)
    row, = [row for row in read(ROW)["friends"] if row["index"] == 84]
    target = snappy.Manifold(row["X_isosig"])
    target.set_peripheral_curves([[(0, 1), (-1, 0)]])
    snappy.set_rand_seed(34)
    with redirect_stdout(sys.stderr):
        diagram = target.exterior_to_link(
            verbose=False, seed=34, check_answer=False,
            careful_perturbation=True, simplify_link=True)
    if diagram is None:
        raise RuntimeError("The single bounded extraction returned no diagram")
    pd = diagram.PD_code()
    returned = snappy.Link(pd)
    assert len(returned.link_components) == 1
    comparison = matching_maps(
        returned.exterior(with_hyperbolic_structure=False), target,
        [IDENTITY, NEG_IDENTITY])
    result = {
        "crossings": len(pd),
        "PD": pd,
        "comparison": comparison,
        "archived_to_positive_recipient_basis_columns": [[0, 1], [-1, 0]],
        "one_extraction": True,
        "wall_seconds": monotonic() - start,
        "peak_rss_bytes": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
