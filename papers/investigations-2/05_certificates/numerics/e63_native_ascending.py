"""CERT E63: literal native-182 ascending presentation, offsets and carrier automorphisms."""

import argparse
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import platform
from time import monotonic

from e51_held_mount import HERE, ONE, code, mat_det, mat_inv, mat_trace, value


WORD_CAP = 15_000
WORD_OP_CAP = 50_000
TIME_CAP = 600
SHEAR_CHECK_CAP = 12
CANDIDATE_CAP = 4
OLD_MATRIX_CAP = 4
PINS = {
    "e47_realized_partners_receipt.json": "969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6",
    "e51_held_mount_receipt.json": "bafc9887ce31280e3a3584b42629dafc9f10613b4ee6600ee3e9269eea8b363f",
}


def pinned(name):
    raw = (HERE / name).read_bytes()
    if sha256(raw).hexdigest() != PINS[name]:
        raise ValueError(f"Unexpected native input bytes for {name}")
    return json.loads(raw)


def inverse(word):
    return word[::-1].swapcase()


def power(word, n):
    return (word if n >= 0 else inverse(word)) * abs(n)


class Words:
    def __init__(self):
        self.started = monotonic()
        self.operations = 0
        self.max_expanded = 0

    def free(self, *pieces):
        if monotonic() - self.started >= TIME_CAP or self.operations >= WORD_OP_CAP:
            raise ValueError("Frozen E63 time or word-operation cap reached")
        self.operations += 1
        size = sum(map(len, pieces))
        if size > WORD_CAP:
            raise ValueError("Frozen E63 expanded-word cap reached")
        self.max_expanded = max(size, self.max_expanded)
        result = []
        for piece in pieces:
            for letter in piece:
                if result and result[-1] == letter.swapcase():
                    result.pop()
                else:
                    result.append(letter)
        return "".join(result)

    def substitute(self, word, domain, images):
        lookup = dict(zip(domain + domain.upper(), (*images, *map(inverse, images))))
        return self.free(*(lookup[letter] for letter in word))

    def cyclic_split(self, word):
        word = self.free(word)
        k = 0
        while 2*k+1 < len(word) and word[k] == word[-k-1].swapcase():
            k += 1
        core = word[k:len(word)-k]
        assert self.free(word[:k], core, inverse(word[:k])) == word
        return word[:k], core


def heights(word):
    level = 0
    entries = []
    for c in word:
        if c in "xX":
            level += 1 if c == "x" else -1
        else:
            assert c in "yY"
            entries.append((level, 1 if c == "y" else -1))
    return entries, level


def grouped_levels(entries):
    runs = []
    for level, sign in entries:
        if runs and runs[-1][0] == level:
            runs[-1][1] += sign
        else:
            runs.append([level, sign])
    return runs


def indexed_word(level):
    return power("x", level) + "y" + power("x", -level)


def offset(words, stable, carrier, f):
    events, degree = heights(stable)
    assert degree == 1
    minimum, maximum = min(j for j, _ in events), max(j for j, _ in events)
    assert minimum >= -carrier-1
    magnus = {-carrier-1: "p", -carrier: "q"}
    for level in range(-carrier+1, maximum+1):
        magnus[level] = words.substitute(magnus[level-1], "pq", f)
    offset_word = words.free(*(power(magnus[level], sign) for level, sign in events))
    expanded_levels = words.free(*(power(indexed_word(level), exponent) for level, exponent in events))
    assert words.free(expanded_levels, "x") == stable
    substitution = (indexed_word(-carrier-1), indexed_word(-carrier))
    literal_carrier_image = words.substitute(offset_word, "pq", substitution)
    check_events, check_degree = heights(literal_carrier_image)
    assert check_degree == 0
    assert words.free(*(power(magnus[level], sign) for level, sign in check_events)) == offset_word
    assert words.free(stable, "X") == expanded_levels
    return {"stable": stable, "t_degree": degree, "height_range": [minimum, maximum],
            "grouped_levels": grouped_levels(events), "magnus_level_words": sorted(magnus.items()),
            "offset": offset_word, "literal_offset_in_t_a": expanded_levels,
            "carrier_representative_in_t_a": literal_carrier_image, "carrier_substitution": substitution}


def peel_q(word):
    first, last = 0, len(word)
    while first < last and word[first] in "qQ":
        first += 1
    while first < last and word[last-1] in "qQ":
        last -= 1
    count = lambda part: part.count("q")-part.count("Q")
    return count(word[:first]), word[first:last], count(word[last:])


def cyclic_length_formula(eta, k):
    if k == 0:
        return 1
    return 4*abs(k) - 3 if eta*k > 0 else 4*abs(k) + 1


def outer_candidates(words, f):
    controls = []
    for eta, k in product((1, -1), range(-2, 3)):
        reduced_length = len(words.cyclic_split(words.free(power("q", eta), power("pqPQ", k)))[1])
        assert reduced_length == cyclic_length_formula(eta, k)
        controls.append([eta,k,reduced_length])
    assert len(controls) <= SHEAR_CHECK_CAP
    records = []
    for eta in (1, -1):
        for k in (0, eta):
            P = (power("p", eta) + power("q", k), power("q", eta))
            first, second = (tuple(words.substitute(word, "pq", P) for word in f),
                             tuple(words.substitute(word, "pq", f) for word in P))
            prefix, first_core = words.cyclic_split(second[0])
            assert first_core == first[0] == power("q", eta)
            h0 = inverse(prefix)
            assert words.free(h0, second[0], inverse(h0)) == first[0]
            conjugated_q = words.free(h0, second[1], inverse(h0))
            l1, c1, r1 = peel_q(first[1])
            l2, c2, r2 = peel_q(conjugated_q)
            assert c1 and c2
            shift = l1-l2
            possible = c1 == c2 and r1 == r2-shift
            h = words.free(power("q", shift), h0) if possible else None
            if possible:
                assert tuple(words.free(h, word, inverse(h)) for word in second) == first
            records.append({"eta": eta, "k": k, "p_q_images": P, "P0_f": first, "f_P0": second,
                            "first_image_conjugator": h0, "second_stripped_cores": [c1,c2],
                            "both_images_conjugator": h})
    assert len(records) == CANDIDATE_CAP
    return controls, records


def finite_obstruction(H, U, V, exact):
    checks = []
    for candidate in exact["signed_candidates"]:
        witness = candidate["witness"]
        if witness is None:
            continue
        p = witness["prime"]
        x,y = tuple(witness["x"]),tuple(witness["y"])
        assert mat_det(x,p) == mat_det(y,p) == 1
        images = x,mat_inv(x,p),y,mat_inv(y,p)
        evaluated = [value(code(word),images,p) for word in (H,U,V)]
        traces = [mat_trace(image,p) for image in evaluated[1:]]
        assert evaluated[0] == ONE and traces[0] != traces[1] and traces == witness["traces"]
        assert evaluated == [tuple(witness[key]) for key in ("held_image","native_image","control_image")]
        checks.append({"prime":p,"x":x,"y":y,"images_H_U_V":evaluated,"traces":traces})
    assert 0 < len(checks) <= OLD_MATRIX_CAP
    return checks


def run():
    words = Words()
    saved, = (r for r in pinned("e47_realized_partners_receipt.json")["mounts"] if r["tag"] == 182)
    witness, = (r for r in pinned("e51_held_mount_receipt.json")["mounts"] if r["tag"] == 182)
    H,U,V = saved["shared_H"],*saved["partners"]
    assert (H,U,V) == tuple(witness[key] for key in ("held","native_partner","control_partner"))
    assert all(words.free(word) == word for word in (H,U,V))
    conjugator, core = words.cyclic_split(H)
    asserted = "xyXyyyyXyxYXYxYYY"
    assert core == asserted and words.free(conjugator, asserted, inverse(conjugator)) == H
    h_events,h_degree = heights(core)
    assert h_degree == 0 and grouped_levels(h_events) == [[1,1],[0,4],[-1,1],[0,-1],[-1,-1],[0,-3]]
    h_symbols = {1:"b",0:"q",-1:"p"}
    h_magnus = words.free(*(power(h_symbols[level],sign) for level,sign in h_events))
    assert h_magnus == "bqqqqpQPQQQ"
    f = "q",words.free("qqq","pqPQ","QQQ")
    assert words.free(h_magnus.replace("b", f[1])) == ""
    assert words.free(f[1], "qqqqpQPQQQ") == ""
    assert words.substitute("bqqqqpQPQQQ", "bpq", ("xyX","Xyx","y")) == core
    assert words.free("x", "Xyx", "X") == "y"
    assert all(sum(1 if c == "x" else -1 if c == "X" else 0 for c in word) == -1 for word in (U,V))
    s,r = inverse(U),inverse(V)
    carrier = max(0,-1-min(j for word in (s,r) for j,_ in heights(word)[0]))
    assert carrier == 1
    offset_s,offset_r = (offset(words,stable,carrier,f) for stable in (s,r))
    controls,candidates = outer_candidates(words,f)
    survivors = [item for item in candidates if item["both_images_conjugator"] is not None]
    assert [(item["eta"],item["k"],item["both_images_conjugator"]) for item in survivors] == [(1,0,"")]
    assert survivors[0]["p_q_images"] == ("p","q")
    separation = finite_obstruction(H,U,V,witness)
    return {"task":"SP4-CERT-E63","native_tag":182,"revision":"cf64966eb4d2a835fc98a1dacf6ff0387a61a717",
            "input_H_U_V":(H,U,V),"based_H_conjugating_prefix":conjugator,"cyclic_H":core,
            "H_grouped_Magnus_levels":grouped_levels(h_events),"rewritten_H_bpq":h_magnus,
            "f_p_q_images":f,"f_exponent_matrix_on_column_vectors":((0,0),(1,0)),
            "carrier_N":carrier,"source_offset":offset_s,"target_offset":offset_r,
            "derived_f_s_images":[words.free(offset_s["offset"],image,inverse(offset_s["offset"])) for image in f],
            "derived_f_r_images":[words.free(offset_r["offset"],image,inverse(offset_r["offset"])) for image in f],
            "integral_shear_controls":controls,"outer_candidates":candidates,
            "surviving_outer_extension":{"p_N":"p_N","q_N":"q_N","t":"t","inverse":"identity"},
            "old_exact_matrix_checks":separation,"lag_zero":"excluded","lag_one":"reduces_to_lag_zero_by_cover_lemma",
            "larger_lags":"untested","caps":{"outer_candidates":CANDIDATE_CAP,"integral_shear_controls":SHEAR_CHECK_CAP,
                        "word_operations":WORD_OP_CAP,"expanded_symbols_per_word":WORD_CAP,
                        "old_matrix_checks_per_comparison":OLD_MATRIX_CAP,"seconds":TIME_CAP},
            "usage":{"stored_word_operations":words.operations,"max_expanded_letters":words.max_expanded},
            "sha256_by_input":{**PINS,Path(__file__).name:sha256(Path(__file__).read_bytes()).hexdigest(),
                                "e51_held_mount.py":sha256((HERE/"e51_held_mount.py").read_bytes()).hexdigest()},
            "execution":{"seconds":round(monotonic()-words.started,6),"python":platform.python_version(),
                         "platform":platform.platform()}}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output",type=Path,default=HERE/"e63_native_ascending_receipt.json")
    args=parser.parse_args()
    receipt=run()
    args.output.write_text(json.dumps(receipt,indent=2)+"\n")
    print(json.dumps({key:receipt[key] for key in ("carrier_N","usage","lag_zero","lag_one","larger_lags")}))


if __name__=="__main__":
    main()
