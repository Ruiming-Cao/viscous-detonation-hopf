"""Independently compare the original decimal endpoint pairs and both frozen cap arrays."""
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
from struct import iter_unpack
import json

root = Path(__file__).resolve().parent
manifest = json.loads((root / 'round2g-direct-caps.json').read_text())
for name, digest in manifest['sha256'].items():
    assert sha256((root / name).read_bytes()).hexdigest() == digest, name
weights = [Fraction(x) for x, in iter_unpack('<d', (root / 'round2d-radii.f64le').read_bytes())]
stored = (root / 'round2g-direct-caps.bin').read_bytes()
assert len(stored) == 2048 * 32
expected = []
count = 0
for name, width in [('center-416-672-32x22', 4), ('variation-416-672-32x18', 16)]:
    rows = (root / ('round2g-validated-' + name + '.txt')).read_text('ascii').splitlines()
    assert len(rows) == 256
    for index, row in enumerate(rows, 416):
        tokens = row.split()
        assert int(tokens[0]) == index and len(tokens) == width*2+5
        ends = list(map(Fraction, tokens[1:1+width*2]))
        assert all((a*10**100).denominator == 1 for a in ends)
        count += len(ends)
        spans = []
        for left, right in zip(ends[::2],ends[1::2]):
            assert left <= right
            spans.append(max(-left,right))
        for k in range(4):
            val = spans[k] if width == 4 else sum(spans[4*k:4*k+4])*weights[index]
            expected.append(-((-val.numerator * 2**210)//val.denominator))
assert expected == [int.from_bytes(stored[j:j+32],'little') for j in range(0,len(stored),32)]
print(f'{count} exact decimal endpoints; {len(expected)} exact integer cap equalities')
