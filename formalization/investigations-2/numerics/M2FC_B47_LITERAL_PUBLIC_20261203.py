"""Replay the additional noncyclic B47 lift and its two noncommuting block words in Lean."""

from pathlib import Path

from M2FC_B46_LITERAL_PUBLIC_20261203 import run_audit
from M2FC_B47_EXTRA_LIFT_20261203 import extract


if __name__ == "__main__":
    template = Path(__file__).with_suffix(".lean.in")
    run_audit(template, "-- GENERATED LITERAL B47 INPUT", extract, __doc__)
