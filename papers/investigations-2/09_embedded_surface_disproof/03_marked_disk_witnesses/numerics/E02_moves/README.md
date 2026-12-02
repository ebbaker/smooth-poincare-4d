# Marked moves for the two #75 exterior maps

2 December 2026. Prepared for Edward B. Baker III by the SP4-MDW lead, Codex `gpt-6.2-astra` / ultra as configured. Checkout `63512a30ce677b86941a2eee5d5ac670618195cf`. The [producer receipt](../E02_producer/receipt.json) contains the raw and terminal oriented charts, cusp curves, and the terminal vertex and tetrahedron maps. It supplies the four ends of these move words. The fifth producer chart belongs to the direct-filling cross-check.

| Leg | Raw → terminal tetrahedra | Elementary moves |
| --- | --- | ---: |
| Primary ordered link exterior | 20 → 24 | 62 |
| Rebased copy of the archived two-cusp exterior | 22 → 24 | 42 |
| Literal signed recipient exterior | 18 → 21 | 37 |
| Seed-zero filling of the archived exterior, rebased on the remaining cusp | 20 → 21 | 41 |

Run `python -B replay.py` from this directory in SnapPy 3.1.1. The [verifier](replay.py) restores the original charts from integral gluing, cusp and normal-curve arrays. Each [move](paths.json) gives its type, tetrahedron, opposite face or local edge index, and the oriented, cusp-ordered, signed decorated isomorphism signature after the move. The starting spelling identifies the labelling decoded for the first move. Subsequent indices use the updated triangulation in place. The checker verifies the marked class of both endpoints and each intermediate result using triangulations with no shape parameters. Run the producer's plain-Python verifier separately for the terminal maps and inverses. The [independent review](../../reviews/E02_MOVE_CHECK.md) describes its local checks.

Geometric tilts and dihedral angles selected trial bipyramid replacements. The first unrestricted degree-three selector found two paths on unpinned PD/refill constructions and left the four-leg comparison incomplete. Restricting to concave moves under the 40-step trial also left it incomplete. On the four pinned producer legs, ordering the admissible moves and checking angles found three complete paths within 50 moves. The primary link reached a 26-tetrahedron state at 50 and required 12 more moves. Only the accepted words enter the finite certificate. Their selection requires no assertion about the canonicity of the endpoints. [Bounded trials](../../research-progress/handoffs/REQUEST_MDW_E02_PINNED_PATHS_20261202.md) · [Last joint connection](../../research-progress/handoffs/REQUEST_MDW_E02_LAST_JOINT_20261202.md)

The diagram-to-exterior and single-cusp filling constructions use the versioned topology routines in the producer. The transcripts begin at their raw triangulations. The old length attached to the word `FdHaGfEHeFgA` is a numerical observation. The witness uses the stored marked exterior itself and its identification with the primary diagram.
