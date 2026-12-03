"""Frozen ACP-C1 inverse-edge pairings for the boundary words V and x^-1."""

import json
import resource
import signal
import sys
from time import monotonic


LETTER_LIMIT = 40
NODE_LIMIT = 10_000_000
TIME_LIMIT = 60
MEMORY_LIMIT = 256 * 1024**2


class CapExit(Exception):
    pass


def cyclic_reduce(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == letter.swapcase():
            reduced.pop()
        else:
            reduced.append(letter)
    start = 0
    end = len(reduced)
    while start < end - 1 and reduced[start] == reduced[end - 1].swapcase():
        start += 1
        end -= 1
    return "".join(reduced[start:end])


def inverse(word):
    return word[::-1].swapcase()


def record(data):
    print(json.dumps(data, sort_keys=True), flush=True)


def peak_rss_bytes():
    rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    return rss if sys.platform == "darwin" else 1024 * rss


def wall_time_exit(_signum, _frame):
    raise CapExit("wall time limit")


def within_rank(rows, max_rank):
    pivots = [0] * len(rows)
    rank = 0
    for row in rows:
        while row:
            column = row.bit_length() - 1
            if pivots[column]:
                row ^= pivots[column]
            else:
                if rank == max_rank:
                    return False
                pivots[column] = row
                rank += 1
                break
    return True


def add_crossings(chords, rows, start, end):
    """Append one chord to the symmetric crossing matrix over F_2."""
    expanded = list(rows)
    last_row = 0
    new_bit = 1 << len(chords)
    for index, (left, right) in enumerate(chords):
        if (start < left < end) != (start < right < end):
            expanded[index] |= new_bit
            last_row |= 1 << index
    return (*expanded, last_row)


def gluing_receipt(letters, pairs):
    """Compute the original two-face quotient directly from the witness."""
    mate = [-1] * len(letters)
    for first, second in pairs:
        if mate[first] != -1 or mate[second] != -1:
            raise ValueError("witness reuses an edge")
        if letters[first] != letters[second].swapcase():
            raise ValueError("witness pairs noninverse letters")
        mate[first], mate[second] = second, first
    if -1 in mate or mate[0] == 0:
        raise ValueError("witness is incomplete or disconnected")

    # Index 0 is the monogon. Indices 1,...,n-1 follow V in boundary order.
    successor = [0, *range(2, len(letters)), 1]
    unvisited = set(range(len(letters)))
    vertices = []
    while unvisited:
        corner = min(unvisited)
        vertex = []
        while corner in unvisited:
            unvisited.remove(corner)
            vertex.append(corner)
            corner = successor[mate[corner]]
        vertices.append(vertex)
    euler_genus = len(pairs) - len(vertices)  # 2 - (vertices - edges + 2)
    return {"euler_genus": euler_genus, "connected": True,
            "pairs": pairs, "vertex_cycles": vertices}


class PairingSearch:
    def __init__(self, letters):
        self.letters = letters
        self.all_edges = (1 << len(letters)) - 1
        self.inverse_edges = []
        for letter in letters:
            mask = sum(1 << index for index, candidate in enumerate(letters)
                       if letter == candidate.swapcase())
            self.inverse_edges.append(mask)
        self.nodes = 0

    def visit(self, remaining, pairs, rows, max_rank):
        if self.nodes == NODE_LIMIT:
            raise CapExit("partial node limit")
        self.nodes += 1
        if self.nodes % 4096 == 0 and peak_rss_bytes() >= MEMORY_LIMIT:
            raise CapExit("working storage limit")
        if rows and not within_rank(rows, max_rank):
            return None
        if not remaining:
            return pairs

        first_bit = remaining & -remaining
        first = first_bit.bit_length() - 1
        remaining ^= first_bit
        candidates = remaining & self.inverse_edges[first]
        while candidates:
            partner_bit = candidates & -candidates
            candidates ^= partner_bit
            partner = partner_bit.bit_length() - 1
            # The first pair joins the two polygons, so its chord is absent
            # from the one-face quotient. The residual order is the order of V
            # with one edge omitted, up to cyclic rotation.
            next_rows = rows
            if pairs:
                next_rows = add_crossings(pairs[1:], rows, first, partner)
            result = self.visit(remaining ^ partner_bit, (*pairs, (first, partner)),
                                next_rows, max_rank)
            if result is not None:
                return result
        return None


def main():
    start = monotonic()
    signal.signal(signal.SIGALRM, wall_time_exit)
    signal.setitimer(signal.ITIMER_REAL, TIME_LIMIT)
    search = None
    try:
        if peak_rss_bytes() >= MEMORY_LIMIT:
            raise CapExit("working storage limit")
        held = "xyxYXY"
        target = cyclic_reduce("x" + (held + "y" + inverse(held) + "Y") * 3)
        letters = "X" + target
        if len(letters) > LETTER_LIMIT:
            raise CapExit("letter limit")
        record({"V": target, "inverse_x": "X", "letters": len(letters),
                "caps": {"letters": LETTER_LIMIT, "nodes": NODE_LIMIT,
                         "seconds": TIME_LIMIT, "rss_bytes": MEMORY_LIMIT}})
        search = PairingSearch(letters)
        for max_rank in (0, 2, 4):
            previous_nodes = search.nodes
            witness = search.visit(search.all_edges, (), (), max_rank)
            summary = {"max_euler_genus": max_rank,
                       "stage_nodes": search.nodes - previous_nodes,
                       "total_nodes": search.nodes}
            if witness is None:
                record({"status": "excluded", **summary})
            else:
                receipt = gluing_receipt(letters, witness)
                if receipt["euler_genus"] != max_rank:
                    raise ValueError("vertex-cycle computation disagrees with minimal rank")
                record({"status": "minimum", **summary, **receipt})
                break
        else:
            record({"status": "lower_bound", "minimum_euler_genus_at_least": 6})
        if peak_rss_bytes() >= MEMORY_LIMIT:
            raise CapExit("working storage limit")
    except CapExit as error:
        record({"status": "incomplete", "reason": str(error),
                "total_nodes": search.nodes if search is not None else 0})
        return 1
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        record({"elapsed_seconds": round(monotonic() - start, 6),
                "peak_rss_bytes": peak_rss_bytes()})
    return 0


if __name__ == "__main__":
    sys.exit(main())
