"""Exact replay of the 352-node weighted gain and its maximizing output row."""
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
from struct import iter_unpack
import json

WORK = Path(__file__).resolve().parent
ROWS = 2708
SCALE = 1 << 1074
A_DIGEST = "c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad"
R_DIGEST = "2f52d6b73e3021d7452b3889ca4ab8604f432d9bb21908809046f7303d1bafbf"


def abs_ticks(word):
    exponent = (word >> 52) & 2047
    assert exponent != 2047
    mantissa = word & ((1 << 52) - 1)
    return mantissa if not exponent else ((1 << 52) + mantissa) << (exponent - 1)


def main():
    raw_weights = (WORK / "round2d-radii.f64le").read_bytes()
    assert len(raw_weights) == 8*677 and sha256(raw_weights).hexdigest() == R_DIGEST
    bits = [w for w, in iter_unpack("<Q", raw_weights)]
    assert all(w < (1 << 63) for w in bits)
    weights = list(map(abs_ticks, bits))
    assert min(weights) > 0
    selected_weights = [w for w in weights[:352] for _ in range(4)]
    peak, worst = Fraction(0), None
    h = sha256()
    with (WORK / "round2d-A.f64le").open("rb") as source:
        for q in range(ROWS):
            row = source.read(8*ROWS)
            h.update(row)
            assert len(row) == 8*ROWS
            words = iter_unpack("<Q", row[8*2:8*1410])
            cost = sum(abs_ticks(w)*v for (w,),v in zip(words, selected_weights,strict=True))
            denom = SCALE*weights[q//4]
            assert cost <= 942*denom, q
            if cost*peak.denominator > denom*peak.numerator:
                peak, worst = Fraction(cost,denom), q
        assert not source.read(1)
    assert h.hexdigest() == A_DIGEST
    lower=(peak.numerator*10**12)//peak.denominator
    def decimal(v):
        return f"{v//10**12}.{v%10**12:012d}"
    info=dict(rows=ROWS,input_column_range_inclusive=[2,1409],first_node=0,last_node=351,
              row=worst,node=worst//4,component=worst%4,coordinate_in_quarters=-672+worst//4,
              exact=str(peak),decimal_enclosure=[decimal(lower),decimal(lower+1)],
              A_sha256=A_DIGEST,radii_sha256=R_DIGEST)
    print(json.dumps(info))
    Path(__file__).with_suffix(".json").write_text(json.dumps(info,indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
