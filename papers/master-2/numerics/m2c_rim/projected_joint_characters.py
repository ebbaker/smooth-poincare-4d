"""Test the selected compatible drawing beyond the positive local-meridian determinant."""

import json

from checkerboard import COMPONENTS, compare as checkerboard, cycles
from drilled_integral import based_form, with_meridian
from drilled_ranks import SLOTS, compare as scalar_test, presentation
from projected_lift_freeze import HERE, pin

SOURCE = "fa53c73d1113ee9cb575241d10b4b0cb52f430b8c108d3700e82974297d5eefd"


def main():
    chart = pin(HERE / "projected_joint_freeze.json", SOURCE)["full_chart"]
    words = cycles(chart, COMPONENTS)
    results = []
    for slots in ((1,3),(1,2,3),(0,1,3),(0,1,2,3)):
        without = tuple(i for i in slots if i != 1)
        character = dict.fromkeys(slots, -1)
        actual = based_form(presentation(chart, slots), character)
        deleted = based_form(presentation(chart, without), character)
        model = with_meridian(deleted)
        dets = [checkerboard(words, tuple(SLOTS[i] for i in scope))["absolute_determinant"]
                for scope in (slots, without)]
        scalar = scalar_test(chart, slots)
        results.append(dict(slots=slots, drilled_deleted_determinants=dets,
                            based_outgoing=actual, based_deletion=deleted,
                            based_local_meridian=model, scalar=scalar))
    print(json.dumps(dict(task="M2C-R36", source_sha256=SOURCE, tests=results),indent=2))


if __name__ == "__main__":
    main()
