"""Compare the bundled game and conclusion to the recorded upstream statement."""
from pathlib import Path
import argparse
import hashlib
import re
import zipfile

here = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", nargs="?", type=Path, help="optional original statements/oeis-a225552.lean")
args = parser.parse_args()
git_blob = "7d32088bb53c9fdd24e6ca46be9e55f7c853cf4e"
upstream_sha = "a9542dd93bc3b34fd7bc51faaede3814db6fcda33b35132d399595b5b051c1ff"
body_sha = "c19e9eba1a536a22a4bb4dc1a46b5f2ab670e355332818f438e7fc8625d726a7"
target = "∀ n : ℕ, 24 < n → (a n : ℤ) = 2 * n - 3 + (((n + 1) / 2 : ℕ) : ℤ) - ((n / 6 : ℕ) : ℤ)"

def segment(data, left, right):
    start = data.index(left)
    return data[start:data.index(right, start)]

def require(test, message):
    if not test:
        raise SystemExit(message)

def digest(data):
    return hashlib.sha256(data).hexdigest()

def canonical(s):
    return re.sub(r"\s+", " ", s).strip()

with zipfile.ZipFile(here / "Rook_Proof_29.zip") as z:
    game = z.read("Rook_Proof_29/KRK/Published.lean")
body = segment(game, b"/-!", b"\nend OMA.S_oeis_a225552")
require(digest(body) == body_sha, "Archived game body has changed.")
review = (here / "Submission.lean").read_text(encoding="utf-8")
theorem = review.split("theorem OMA.solution :", 1)[1].split(":=", 1)[0]
require(canonical(theorem) == target, "Review proposition differs from the recorded target.")
print("PASS. Game body matches the recorded SHA-256 (" + str(len(body)) + " bytes).")
print("PASS. The proposition of OMA.solution matches the recorded target after normalizing whitespace.")
if args.source:
    data = args.source.read_bytes()
    git_id = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    require(git_id == git_blob and digest(data) == upstream_sha, "Upstream file is a different version.")
    require(segment(data, b"/-!", b"\ntheorem main :") == body, "Game definitions differ.")
    original = data.decode("utf-8").split("theorem main :", 1)[1].split(":=", 1)[0]
    require(canonical(original) == canonical(theorem), "Theorem propositions differ.")
    print("PASS. Direct comparison to upstream Git blob " + git_id + ".")
else:
    print("For a direct comparison, supply the original statements/oeis-a225552.lean as an argument.")
