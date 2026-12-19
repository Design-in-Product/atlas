#!/usr/bin/env python3
"""Test a hand-labelled column for a tiebreak cycle (brief 2026-12-19, Klatch unit 648).

A column labelled by hand against a rule with several criteria has overlap rows:
rows where two criteria point at different labels. The label chosen for such a
row implies a pairwise priority, "criterion A beats criterion B". This script
reads those implied pairs and asks whether ANY single priority order over the
criteria reproduces them all. If the pairs contain a cycle (A>B, B>C, C>A), no
rule does, and the column is incoherent in a way no one rule can fix; the rows
behind the cycle's edges are the cells to re-examine.

Input: a TSV/CSV with one implied pair per line, columns
    row_id, criterion_won, criterion_lost[, source]
Lines starting with # and blank lines are ignored; a header whose first cell is
"row_id" is ignored. Read from the path given, or stdin when the path is "-".

Exit 0: acyclic, prints the implied order (ties where the pairs do not decide).
Exit 1: a cycle, printed with the rows that imply each edge.
Exit 2: no pairs to test (an empty fixture is reported, never passed as clean).
--self-test runs a planted cycle, its one-cell fix and an empty input, and exits
0 only if all three behave; the planted cycle is how we know the detector can
say no.
"""
import sys, csv, io
from collections import defaultdict

def read_pairs(text):
    pairs = []
    rdr = csv.reader(io.StringIO(text), delimiter='\t' if '\t' in text else ',')
    for parts in rdr:
        if not parts or not ''.join(parts).strip() or parts[0].lstrip().startswith('#'):
            continue
        parts = [p.strip() for p in parts]
        if parts[0].lower() == 'row_id':
            continue
        if len(parts) < 3 or not parts[1] or not parts[2]:
            raise ValueError(f"line needs row_id, won, lost: {parts!r}")
        if parts[1] == parts[2]:
            raise ValueError(f"row {parts[0]}: a criterion cannot beat itself")
        pairs.append((parts[0], parts[1], parts[2], parts[3] if len(parts) > 3 else ''))
    return pairs

def find_cycle(pairs):
    edges = defaultdict(set); rows = defaultdict(list); nodes = set()
    for rid, won, lost, src in pairs:
        edges[won].add(lost); rows[(won, lost)].append(rid); nodes.update((won, lost))
    WHITE, GREY, BLACK = 0, 1, 2
    color = {n: WHITE for n in nodes}; stack = []
    def dfs(u):
        color[u] = GREY; stack.append(u)
        for v in sorted(edges[u]):
            if color[v] == GREY:
                return stack[stack.index(v):] + [v]
            if color[v] == WHITE:
                c = dfs(v)
                if c: return c
        stack.pop(); color[u] = BLACK; return None
    for n in sorted(nodes):
        if color[n] == WHITE:
            c = dfs(n)
            if c: return c, rows
    return None, rows

def topo_order(pairs):
    edges = defaultdict(set); indeg = defaultdict(int); nodes = set()
    for _, won, lost, _ in pairs:
        if lost not in edges[won]:
            edges[won].add(lost); indeg[lost] += 1
        nodes.update((won, lost))
    layers = []; ready = sorted(n for n in nodes if indeg[n] == 0)
    while ready:
        layers.append(ready); nxt = []
        for u in ready:
            for v in sorted(edges[u]):
                indeg[v] -= 1
                if indeg[v] == 0: nxt.append(v)
        ready = sorted(nxt)
    return layers

def run(text, label='input'):
    pairs = read_pairs(text)
    if not pairs:
        print(f"{label}: no implied pairs to test (0 overlap rows recorded) — nothing measured, not clean")
        return 2
    cycle, rows = find_cycle(pairs)
    crits = sorted({c for _, w, l, _ in pairs for c in (w, l)})
    if cycle:
        print(f"{label}: CYCLE over {len(pairs)} pair(s), {len(crits)} criteria — no single priority order reproduces the column:")
        for a, b in zip(cycle, cycle[1:]):
            print(f"  {a} beats {b}   (rows: {', '.join(rows[(a, b)])})")
        return 1
    layers = topo_order(pairs)
    order = ' > '.join(' = '.join(l) if len(l) > 1 else l[0] for l in layers)
    tie = ' (= means the pairs do not decide between them)' if any(len(l) > 1 for l in layers) else ''
    print(f"{label}: acyclic — {len(pairs)} pair(s) over {len(crits)} criteria imply the order {order}{tie}")
    return 0

def self_test():
    planted = ("# Klatch unit 648, the published column: three overlap rows, three criteria\n"
               "r03\tprovenance\tshape\nr11\tshape\tprovenance\nr19\trole\tprovenance\n"
               "r07\tshape\trole\n")
    # r11 contradicts r03 directly (a 2-cycle); drop it to get the 3-cycle the brief describes
    planted3 = "r03\tprovenance\tshape\nr07\tshape\trole\nr19\trole\tprovenance\n"
    fixed = "r03\tprovenance\tshape\nr07\tshape\trole\nr19\tprovenance\trole\n"
    results = []
    print("self-test 1: planted 3-cycle (must exit 1)"); results.append(run(planted3, 'planted') == 1)
    print("self-test 2: planted 2-cycle (must exit 1)"); results.append(run(planted, 'planted2') == 1)
    print("self-test 3: one cell (r19) flipped (must exit 0)"); results.append(run(fixed, 'fixed') == 0)
    print("self-test 4: empty input (must exit 2)"); results.append(run("# nothing\n", 'empty') == 2)
    ok = all(results)
    print(f"self-test: {sum(results)} of {len(results)} behaved — {'OK' if ok else 'NOT OK'}")
    return 0 if ok else 1

if __name__ == '__main__':
    if len(sys.argv) == 2 and sys.argv[1] == '--self-test':
        sys.exit(self_test())
    if len(sys.argv) != 2:
        print(__doc__); sys.exit(2)
    text = sys.stdin.read() if sys.argv[1] == '-' else open(sys.argv[1]).read()
    sys.exit(run(text, sys.argv[1]))
