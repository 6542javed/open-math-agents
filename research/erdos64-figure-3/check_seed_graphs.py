#!/usr/bin/env python3
"""Check the eight-vertex cubic seed construction by exhaustive enumeration."""

from collections import Counter
from collections.abc import Iterator
from itertools import combinations

ORDER = 8
Graph = tuple[frozenset[int], ...]


def graphs_after_edge_deletion() -> Iterator[Graph]:
    """Label the deleted edge 0–1 and the other neighbors of 0 as 2 and 3."""
    neighbors = [set() for _ in range(ORDER)]
    neighbors[0].update((2, 3))
    neighbors[2].add(0)
    neighbors[3].add(0)

    # Vertex 1 lost the marked edge. Vertices 2 and 3 already have an edge to 0.
    remaining = [0, 2, 2, 2, 3, 3, 3, 3]

    def fill(vertex: int) -> Iterator[Graph]:
        if vertex == ORDER:
            yield tuple(frozenset(row) for row in neighbors)
            return

        # Each edge is chosen at its smaller endpoint.
        candidates = (v for v in range(vertex + 1, ORDER) if remaining[v] > 0)
        for selected in combinations(candidates, remaining[vertex]):
            for other in selected:
                remaining[other] -= 1
                neighbors[vertex].add(other)
                neighbors[other].add(vertex)

            yield from fill(vertex + 1)

            for other in selected:
                remaining[other] += 1
                neighbors[vertex].remove(other)
                neighbors[other].remove(vertex)

    yield from fill(1)


def has_cycle(graph: Graph, length: int) -> bool:
    def extend(start: int, end: int, visited: set[int]) -> bool:
        if len(visited) == length:
            return start in graph[end]
        return any(
            extend(start, other, visited | {other})
            for other in graph[end]
            if other > start and other not in visited
        )

    # Start at the least vertex of each cycle.
    return any(extend(start, start, {start}) for start in range(ORDER - length + 1))


def main() -> int:
    counts = Counter(
        (has_cycle(graph, 4), has_cycle(graph, 8))
        for graph in graphs_after_edge_deletion()
    )
    total = sum(counts.values())
    print(f"Normalized labeled graphs: {total}")
    print(f"4-cycle only: {counts[True, False]}")
    print(f"8-cycle only: {counts[False, True]}")
    print(f"Both lengths: {counts[True, True]}")
    print(f"Neither length: {counts[False, False]}")
    return 0 if total == 553 and counts[False, False] == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
