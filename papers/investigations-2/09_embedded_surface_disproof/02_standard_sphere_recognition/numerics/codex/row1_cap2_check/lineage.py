"""Replay the frozen pure disk movie and trace the tested circle to terminal cap 2."""
import json

from bracket import HERE, digest, load_lift


def json_value(value):
    return json.loads(json.dumps(value))


def replay():
    lift = load_lift()
    movie = lift.movie
    files = [movie.HERE / f"stage_{n}.json" for n in (1, 2)]
    first, second = [json.loads(p.read_bytes()) for p in files]
    inputs, links, bands, outputs = movie.certified_inputs()
    assert all(json_value(inputs) == x["input"] for x in (first, second))
    states = []
    endpoints = []
    for start, old in zip(outputs, (first, second)):
        checked, path = movie.trace(start, [row["move"] for row in old["search"]["moves"]])
        assert json_value(movie.diagram(checked)) == old["search"]["endpoint"]
        assert json_value(path) == old["search"]["moves"]
        states.append(path)
        endpoints.append(checked)

    cap2_receipt = json.loads((HERE / "receipt.json").read_bytes())["reconstruction"]
    band_receipt_file = HERE.parent / "row1_joint_band/receipt.json"
    band_receipt = json.loads(band_receipt_file.read_bytes())
    assert band_receipt["cap2_pair"]["pd"] == cap2_receipt["ordered_sublink_pd"]
    assert band_receipt["lifted_band"]["slots"] == cap2_receipt["band_slots"]
    assert band_receipt["lifted_band"]["band_over_strand"] == cap2_receipt["band_strand_under_band"]
    cap2_joint_slot = 1
    pure_slot = cap2_receipt["initial_pure_cap_component_slot"]
    joint_component_map = cap2_receipt["pure_chart_to_full"]["component_map"]
    assert pure_slot == 1 and joint_component_map[pure_slot] == [cap2_joint_slot, 1]
    assert all(pure_slot in step["live_components"] for step in states[0])

    stage1_to_stored = [
        movie.transport_report(endpoints[0], mapping, bands[1])
        for mapping in movie.chart_maps(endpoints[0], links[1])
    ]
    assert json_value(stage1_to_stored) == first["search"]["endpoint_maps"]
    stored_slot, into_stored_direction = stage1_to_stored[0]["component_images_and_arrow_multipliers"][pure_slot]
    second_saddle = inputs["bands"][1]["witness"]
    assert second_saddle["foot_components"] == [0, 0] and stored_slot == 1
    descendant, = [
        slot for slot, (source, _) in enumerate(second_saddle["output_component_sources_and_arrow_multipliers"])
        if source == stored_slot
    ]
    assert descendant == 2 and endpoints[1].unlinked_unknot_components == 3
    cap_discharges_at = next(
        index for index, step in enumerate(states[1], 1)
        if descendant in step["isolated_components"]
    )
    first_sources = inputs["bands"][0]["witness"]["output_component_sources_and_arrow_multipliers"]
    _, after_second_saddle_direction = second_saddle["output_component_sources_and_arrow_multipliers"][descendant]
    return dict(
        pure_movie_hashes={p.name: digest(p) for p in files},
        matching_first_saddle_receipt_sha256=digest(band_receipt_file),
        pure_stage_1_moves=len(states[0]),
        pure_stage_2_moves=len(states[1]),
        first_joint_output_slot=cap2_joint_slot,
        first_pure_output_slot=pure_slot,
        first_pure_output_arrow_relative_to_seed=first_sources[pure_slot][1],
        pure_slot_to_stored_intermediate=[stored_slot, into_stored_direction],
        second_saddle_feet=second_saddle["foot_components"],
        second_output_slot=descendant,
        second_output_arrow_from_stored_direction=after_second_saddle_direction,
        cap_slot=descendant,
        cap_orientation_relative_to_literal_stage_2=(
            first_sources[pure_slot][1] * into_stored_direction * after_second_saddle_direction
        ),
        cap_discharges_at_move=cap_discharges_at,
        cap_discharge_move=states[1][cap_discharges_at - 1]["move"],
        terminal_cap_discharge_order=states[1][-1]["isolated_components"],
    )


if __name__ == "__main__":
    print(json.dumps(replay(), indent=1))

