"""Rebuild both marked knot exteriors in the second Dunfield–Gong Table 11 row for 17nh_0010647.

Run with SnapPy, Spherogram and NetworkX. Output is JSON on stdout. Optionally
pass --published-mirror with Hexagon 2611.00989v1's anc/knotjob_friend_mirror.txt.
The source index lists byte-hash prefixes. This checks them before reading PDs.
"""

import argparse
import hashlib
import json
from pathlib import Path

import networkx as nx
import snappy
import spherogram
from spherogram.links.simplify import reidemeister_I_and_II

ROOT = Path(__file__).resolve().parents[3]
MARKS = ROOT / "numerics/codex/friend_markings"
DT = "xcdhlXqLTCvumPWsoAikRHbnEDfJg"
FILLINGS = {
    "blue": [(-1, 1), (0, 0), (0, 1)],
    "green": [(-1, 1), (0, 1), (0, 0)],
}
PUBLISHED_PREFIXES = {
    "K_17nh_0010647_PD.txt": "6806abfb659d45f4",
    "friend_K1_PD.txt": "c19f207041066012",
    "knotjob_friend_diagram1.txt": "15bc686fb0aedda7",
    "knotjob_friend_diagram2.txt": "a3acf1cd1f8f8e1c",
    "knotjob_friend_mirror.txt": "9b13b7c249771fe6",
}


def published_pd(path, hashes):
    raw = path.read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    assert digest.startswith(PUBLISHED_PREFIXES[path.name])
    hashes[path.name] = digest
    return json.loads(raw.decode().split(" = PD ")[-1])


def crossing_adjacency(diagram):
    return {
        str(c.label): [[int(n.label), int(i)] for n, i in c.adjacent]
        for c in diagram.crossings
    }


def hopf_reduction(link, partner):
    sublink = link.sublink([0, partner])
    start = crossing_adjacency(sublink)
    signs = {str(c.label): int(c.sign) for c in sublink.crossings}
    moves = []
    for _ in range(len(start)):
        for crossing in list(sublink.crossings):
            removed, _ = reidemeister_I_and_II(sublink, crossing)
            if removed:
                assert len(removed) == 2
                moves.append(sorted(int(c.label) for c in removed))
                break
        else:
            break
    terminal = crossing_adjacency(sublink)
    assert len(terminal) == 2 and all(c.sign == 1 for c in sublink.crossings)
    assert all(str(n) != label for label, edges in terminal.items() for n, _ in edges)
    return dict(initial=start, signs=signs, type_II_deletions=moves, terminal=terminal)


def canonical(manifold):
    # Numerical canonical decomposition in the high-precision kernel, then exact
    # combinatorial isomorphisms and peripheral matrices on the returned complexes.
    return snappy.ManifoldHP(manifold).canonical_retriangulation()


def cusp_matrices(domain, target):
    matrices = []
    for iso in domain.isomorphisms_to(target):
        assert iso.cusp_images() == [0]
        m = iso.cusp_maps()[0]
        matrix = [[int(m[i, j]) for j in range(2)] for i in range(2)]
        assert matrix[1][0] == matrix[0][1] == 0
        assert all(abs(matrix[i][i]) == 1 for i in (0, 1))
        matrices.append(matrix)
    return sorted(matrices)


def projection_graph(pd):
    incidence = {}
    graph = nx.MultiGraph()
    graph.add_nodes_from(range(len(pd)))
    for crossing, labels in enumerate(pd):
        for label in labels:
            incidence.setdefault(label, []).append(crossing)
    assert all(len(ends) == 2 for ends in incidence.values())
    graph.add_edges_from(incidence.values())
    return graph


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--published-mirror", type=Path)
    args = parser.parse_args()
    snappy.set_rand_seed(113048)
    hashes = {}
    published = MARKS / "hexagon"
    base = published_pd(published / "K_17nh_0010647_PD.txt", hashes)
    friend = published_pd(published / "friend_K1_PD.txt", hashes)
    first = published_pd(published / "knotjob_friend_diagram1.txt", hashes)
    second = published_pd(MARKS / "alternate/b/knotjob_friend_diagram2.txt", hashes)
    assert [[x - 1 for x in c] for c in first] == friend
    assert json.loads((MARKS / "alternate/b/input2.json").read_text()) == second
    even_receipt = json.loads(Path(__file__).with_name("knotjob_even_diagram2.json").read_text())
    even_input_digest = hashlib.sha256((json.dumps(second) + "\n").encode()).hexdigest()
    assert even_input_digest == even_receipt["input_sha256"]
    assert even_receipt["attempts"]["sqe"]["value"] == "(2, 2, 0, 0)"
    named_path = MARKS / "dg_named_pds.json"
    pilot_path = ROOT / "numerics/claude/esd_friends/out/pipeline_17nh10647.json"
    for path in [named_path, pilot_path]:
        hashes[path.name] = hashlib.sha256(path.read_bytes()).hexdigest()
    quick = json.loads(named_path.read_text())["17nh_0010647"]
    pilot = json.loads(pilot_path.read_text())["48"]["pd"]

    link = snappy.Link("DT:" + DT)
    linking = [[int(n) for n in row] for row in link.linking_matrix()]
    assert linking == [[0, 1, 1], [1, 0, 0], [1, 0, 0]]
    colors = {str(i): hopf_reduction(link, i) for i in (1, 2)}
    cores = {}
    for color, slopes in FILLINGS.items():
        marked = link.exterior()
        marked.dehn_fill(slopes)
        single_cusp = marked.filled_triangulation()
        assert single_cusp.num_cusps() == 1
        cores[color] = canonical(single_cusp)

    targets = {
        "hexagon_seed": (snappy.Link(base), "blue", 1),
        "quick_access_seed": (snappy.Link(quick), "blue", -1),
        "hexagon_friend": (snappy.Link(friend), "green", 1),
        "published_diagram1": (snappy.Link(first), "green", 1),
        "published_diagram2": (snappy.Link(second), "green", 1),
        "pilot_48": (snappy.Link(pilot), "green", 1),
        "mirror_of_diagram1": (snappy.Link(first).mirror(), "green", -1),
    }
    if args.published_mirror:
        mirror = published_pd(args.published_mirror, hashes)
        targets["published_mirror"] = (snappy.Link(mirror), "green", -1)

    checks = {}
    for name, (diagram, color, expected_sign) in targets.items():
        triangulation = canonical(diagram.exterior())
        matrices = cusp_matrices(triangulation, cores[color])
        wrong_color = "green" if color == "blue" else "blue"
        assert not triangulation.isomorphisms_to(cores[wrong_color])
        assert matrices and all(m[0][0] * m[1][1] == expected_sign for m in matrices)
        checks[name] = dict(
            target=color, PD_crossings=len(diagram.crossings),
            decorated_canonical_isosig=triangulation.triangulation_isosig(),
            cusp_matrices_to_target=matrices, wrong_color_isomorphisms=0,
        )

    report = dict(
        date="2026-11-30", prepared_for="Edward B. Baker III", assistance="OpenAI Codex",
        serving_variant_and_effort="unavailable", repository_baseline="bcacf7aa9e3b",
        seed=113048, snappy=snappy.__version__, spherogram=spherogram.__version__,
        sources=[
            "https://arxiv.org/pdf/2512.21825v1#page=48",
            "https://hexagonmath.org/src/2611.00989v1/files",
            "https://hexagonmath.org/api/v1/works/2611.00989v1/source?path=anc/verify_17nh_0010647.py",
        ],
        DT=DT, crossings=len(link.crossings), component_order=["R", "B", "G"],
        linking_matrix=linking, red_partner_Hopf_reductions=colors,
        surgery_coefficients=[-1, 0, 0], knot_exterior_filling_slopes=FILLINGS,
        source_sha256=hashes, marked_core_signatures={
            color: t.triangulation_isosig() for color, t in cores.items()
        }, exterior_identifications=checks,
        published_diagram1_minus_one_equals_hexagon_friend=True,
        diagram2_knotjob_serialized_input_sha256=even_input_digest,
        diagram2_even_sq1_replay=even_receipt["attempts"]["sqe"]["value"],
        published_friend_projections_isomorphic_as_unsigned_multigraphs=
            nx.is_isomorphic(projection_graph(first), projection_graph(second)),
        conventions="Each tuple is in the original oriented link meridian–Seifert-longitude basis. "
                    "Matrices map source columns to target columns. Equal determinant +1 and "
                    "meridian preservation certify a matched ambient hand on the compared complexes.",
        scope="The diagrammatic Hopf reductions are ordinary type-II moves with recorded adjacency. "
              "The two ordered partial fillings use the original red coefficient, keeping the blue "
              "or green cusp as indicated. SnapPy constructs the filled triangulations and performs "
              "high-precision numerical canonical retriangulation. Matches and peripheral matrices "
              "on the returned triangulations are combinatorial. No interval certification or "
              "end-to-end retriangulation move certificate was produced.",
    )
    print(json.dumps(report, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
