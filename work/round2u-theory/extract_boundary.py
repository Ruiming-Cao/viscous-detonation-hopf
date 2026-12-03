"""Check all archived CSC columns against the four boundary rows' binary64 words."""
from ast import literal_eval
from hashlib import sha256
from pathlib import Path
from struct import iter_unpack, unpack_from
from zipfile import ZipFile

work = Path(__file__).resolve().parent.parent


def load(archive, key, spec, length, digest):
    data = archive.read(key + ".npy")
    assert data[:8] == b"\x93NUMPY\x01\x00"
    size = unpack_from("<H", data, 8)[0]
    header = literal_eval(data[10:10+size].decode().strip())
    assert header == dict(descr=spec, fortran_order=False, shape=(length,))
    raw = data[10+size:]
    assert sha256(raw).hexdigest() == digest
    fmt = "<Q" if spec == "<f8" else "<i"
    return [v for (v,) in iter_unpack(fmt, raw)]


with ZipFile(work/"round2d-frozen.npz") as archive:
    words = load(archive, "J_data", "<f8", 13529,
                 "cee29b1d01e8be7381e01f09620cd82ecb9a90b5e66a1add0115bb15d260502c")
    indices = load(archive, "J_indices", "<i4", 13529,
                   "62393de584243502380cf0b4affb99fcbb10586d8a88d8ed1ceb26c68592ed72")
    offsets = load(archive, "J_indptr", "<i4", 2709,
                   "32b8ef251299123b1872b0a2dc1b74605d5f028cf755ab420162b539bcdeccd8")

expected = {
    0: [(0, 0x3fc89ba9eab0f2a9), (1, 0x3fe98efdcc9ffea8),
        (2, 0x3fd820db69c8d730), (3, 0x3fdb606363cff58e)],
    1: [(2, 0xbfd3d3239c1312a6), (3, 0x3fee6d11cf63cbbf)],
    2706: [(2688, 0x3ff0000000000000)],
    2707: [(2706, 0x3ff0000000000000), (2707, 0x3ff0000000000000)],
}
observed = {r: [] for r in expected}
assert offsets[0] == 0 and offsets[-1] == len(indices) == len(words)
for j in range(2708):
    begin, end = offsets[j:j+2]
    assert 0 <= begin <= end <= len(words)
    assert indices[begin:end] == sorted(set(indices[begin:end]))
    for k in range(begin, end):
        if indices[k] in observed:
            observed[indices[k]].append((j, words[k]))
assert observed == expected
print("All 2708 columns agree on the four full boundary rows.")
