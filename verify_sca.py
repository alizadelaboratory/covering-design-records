"""Check a sequence covering array. Usage: python verify_sca.py sequence-covering-arrays/4-12-N48.txt
The numbers t-n-N are read from the file name. Python 3, no other packages."""
import itertools, math, os, re, sys


def check(path):
    t, n, rows = map(int, re.fullmatch(r"(\d+)-(\d+)-N(\d+)\.txt", os.path.basename(path)).groups())
    with open(path) as f:
        array = [tuple(map(int, line.split())) for line in f if line.strip()]
    assert len(array) == rows, "wrong number of rows"
    assert all(sorted(r) == list(range(1, n + 1)) for r in array), "a row is not a permutation of 1..n"
    covered = set()
    for r in array:
        covered.update(itertools.combinations(r, t))
    total = math.perm(n, t)
    print(f"SCA({rows};{t},{n}): {len(covered)} of {total} ordered {t}-tuples covered, {total - len(covered)} missing")
    return len(covered) == total


if __name__ == "__main__":
    sys.exit(0 if all([check(p) for p in sys.argv[1:]]) else 1)
