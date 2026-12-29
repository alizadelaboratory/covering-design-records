"""Check a covering design. Usage: python verify.py designs/46-10-3-b168.txt
The numbers v-k-t and the block count are read from the file name. Python 3, no other packages."""
import itertools, os, re, sys


def check(path):
    v, k, t, b = map(int, re.fullmatch(r"(\d+)-(\d+)-(\d+)-b(\d+)\.txt", os.path.basename(path)).groups())
    with open(path) as f:
        blocks = [tuple(sorted(map(int, line.split()))) for line in f if line.strip()]
    assert len(blocks) == b == len(set(blocks)), "wrong number of blocks, or a repeated block"
    for x in blocks:
        assert len(x) == k == len(set(x)) and x[0] >= 1 and x[-1] <= v, f"bad block {x}"
    covered = set()
    for x in blocks:
        covered.update(itertools.combinations(x, t))
    total = sum(1 for _ in itertools.combinations(range(1, v + 1), t))
    print(f"C({v},{k},{t}) <= {b}: {len(covered)} of {total} {t}-sets covered, {total - len(covered)} missing")
    return len(covered) == total


if __name__ == "__main__":
    sys.exit(0 if all([check(p) for p in sys.argv[1:]]) else 1)
