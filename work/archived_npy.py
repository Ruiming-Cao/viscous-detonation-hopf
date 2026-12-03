"""Read little-endian contiguous arrays in the archived collocation data."""
from ast import literal_eval
from math import prod
from struct import unpack_from

def read_array(stored, name, dtype):
    raw = stored.read(name + ".npy")
    assert raw[:8] == b"\x93NUMPY\x01\x00"
    start = 10 + unpack_from("<H", raw, 8)[0]
    meta = literal_eval(raw[10:start].decode("ascii").strip())
    shape = meta["shape"]
    assert not meta["fortran_order"] and meta["descr"] == dtype
    count = prod(shape)
    assert len(raw) - start == count*8
    return shape, unpack_from(f"<{count}{'d' if dtype == '<f8' else 'q'}", raw, start)
