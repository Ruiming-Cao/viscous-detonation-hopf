"""Export or inspect exact binary MPFR states without modifying the archived solver."""
import argparse
import ctypes
import gzip
import hashlib
import importlib.util
import json
import os
import struct
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction
from pathlib import Path

W = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("validated", W / "round2g-validated-run.py")
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
source_pin = "8ed5e08a03074d4d109efea09a171cb1e9039a39f2f382e6188363b70fe3a6d4"
endpoint_pins = {4: "feb41d097b0d6e3a8c42a1ea1c52f354b3ce7b99dc3c092680e2086f94b19bd2",
                 20: "8960ca78a9be54087d449ecca5c671843c152c0a7e6b61bb0850bd50240b22e5"}
header = W / "round2g-validated-trace.hpp"
exe = base.BIN / "trace.exe"
header_format = struct.Struct("<8s6I")


def digest(data):
    return hashlib.sha256(data).hexdigest()


def check(condition, error):
    if not condition:
        raise ValueError(error)


def build(folder):
    data = base.SOURCE.read_bytes()
    check(digest(data) == source_pin, "archived source changed")
    original = data.decode("utf-8-sig").replace("\r\n", "\n")
    hooks = [
        ("template<int N>void arc(int index", '#include "round2g-validated-trace.hpp"\n'),
        ("        auto box=picard(val,m,h);", "        storeTrace(val);\n"),
        ("        I vol=m.V+box[0].v", "        storeTrace(box);\n"),
        ("        for(int j=0;j<4;++j){val[j]=low[j]+tail[j];", "        storeTrace(tail);\n"),
        ("    }\n    cout<<index;", "        storeTrace(val);\n"),
    ]
    source = original
    for anchor, insert in hooks:
        check(source.count(anchor) == 1, anchor)
        source = source.replace(anchor, insert + anchor)
    restored = source
    for anchor, insert in reversed(hooks):
        restored = restored.replace(insert + anchor, anchor, 1)
    check(restored == original, "instrumentation changed solver text")
    instrumented = folder / "trace.cpp"
    instrumented.write_bytes(source.encode("utf-8"))
    subprocess.run([base.MINGW / "g++.exe", "-O3", "-std=c++17", "-I", W,
                    "-I", base.PKG / "mpfr-4.2.2-h883a981_0/Library/include",
                    "-I", base.PKG / "gmp-6.3.0-hfeafd45_2/Library/include",
                    instrumented, base.LIB / "libmpfr-6.dll", base.LIB / "libgmp-10.dll",
                    "-o", exe], check=True)
    return digest(instrumented.read_bytes())


def compare_report(path, chunks):
    archive = path.read_bytes()
    newline = b"\r\n" if b"\r\n" in archive else b"\n"
    lines = [line for chunk in chunks for line in chunk.splitlines()]
    check(len(lines) == 256 and newline.join(lines) + newline == archive, str(path))
    return digest(archive)


def tracebase(dim):
    kind, order = ("center", 22) if dim == 4 else ("variation", 18)
    return W / f"round2g-validated-{kind}-416-672-32x{order}"


def export(folder, dim, jobs, instrumented_sha):
    name = tracebase(dim)
    order = 22 if dim == 4 else 18
    def batch(first):
        path = folder / f"{dim}-{first}.raw"
        args = [exe, *base.files[:3], str(first), str(first + 4), "32", str(order),
                "0" if dim == 4 else "4"]
        job = subprocess.run(args, capture_output=True,
                             env={**os.environ, "TAYLOR_TRACE": str(path)})
        if job.returncode != 0:
            raise RuntimeError((first, job.returncode, job.stderr[-1000:]))
        check(path.stat().st_size == 4 * 32 * 4 * dim * 46, path)
        return path, job.stdout, job.stderr
    with ThreadPoolExecutor(jobs) as pool:
        parts = list(pool.map(batch, range(416, 672, 4)))
    endpoint_sha = compare_report(name.with_suffix(".txt"), [p[1] for p in parts])
    check(endpoint_sha == endpoint_pins[dim], "endpoint hash changed")
    domain_sha = compare_report(name.with_suffix(".domain.txt"), [p[2] for p in parts])
    archive = name.with_suffix(".trace.gz")
    assembled = folder / f"{dim}.gz"
    with assembled.open("wb") as file:
        with gzip.GzipFile(filename="", fileobj=file, mode="wb", compresslevel=6, mtime=0) as gz:
            gz.write(header_format.pack(b"VFLOW001", 144, dim, 416, 256, 32, order))
            for path, _, _ in parts:
                gz.write(path.read_bytes())
    assembled.replace(archive)
    audit = inspect(dim)
    audit.update(source_sha256=source_pin, instrumented_sha256=instrumented_sha,
                 header_sha256=digest(header.read_bytes()), reader_sha256=digest(Path(__file__).read_bytes()),
                 input_sha256=base.pins[:3], domain_sha256=domain_sha,
                 reports_reproduced_including_original_line_endings=True)
    name.with_suffix(".trace.json").write_text(json.dumps(audit, indent=2) + "\n", encoding="ascii")
    print(json.dumps(audit), flush=True)


def endpoint(b):
    sign = b[0]
    e = int.from_bytes(b[1:5], "little", signed=True)
    m = int.from_bytes(b[5:23], "little")
    if sign == 0:
        check(m == e == 0, "noncanonical zero")
        return 0
    check(sign in (1, 2) and m.bit_length() == 144 and abs(e) < 1000000, "bad binary endpoint")
    m = m if sign == 1 else -m
    return Fraction(m, 1 << -e) if e < 0 else m << e


def inspect(dim):
    name = tracebase(dim)
    compressed = name.with_suffix(".trace.gz").read_bytes()
    raw = gzip.decompress(compressed)
    magic, prec, n, start, count, steps, order = header_format.unpack_from(raw)
    check((magic, prec, n, start, count, steps, order) ==
          (b"VFLOW001", 144, dim, 416, 256, 32, 22 if dim == 4 else 18), "header mismatch")
    width = 46 * dim
    check(len(raw) == header_format.size + count * steps * 4 * width, "payload length")
    cs, js, ws = [[Fraction(v) for v, in struct.iter_unpack("<d", p.read_bytes())]
                  for p in base.files[:3]]
    report = name.with_suffix(".txt").read_bytes()
    check(digest(report) == endpoint_pins[dim], "endpoint archive mismatch")
    rows = report.splitlines()
    pos = header_format.size
    for i in range(start, start + count):
        offset = 4 * (i - 352)
        initial = [(x, x) for x in cs[offset:offset + 4]]
        if dim == 20:
            initial = [(x-ws[i], x+ws[i]) for x, _ in initial]
            initial.extend((int(k == j), int(k == j)) for k in range(4) for j in range(4))
        prev = None
        for step in range(steps):
            states = []
            for stage in range(4):
                binary = raw[pos:pos + width]
                pos += width
                if stage == 0 and prev is not None:
                    check(binary == prev, (i, step, "continuity"))
                if stage == 3:
                    prev = binary
                values = [(endpoint(binary[k:k+23]), endpoint(binary[k+23:k+46]))
                          for k in range(0, width, 46)]
                check(all(x <= y for x, y in values), (i, step, "empty interval"))
                states.append(values)
            entry, box, tail, out = states
            if step == 0:
                check(entry == initial, (i, "frozen initial state"))
            check(all(l < u and v < h for (l,h),(u,v) in zip(box,entry)), (i, step, "Picard box"))
        endvalues = out if dim == 4 else out[4:]
        target = cs[offset+4:offset+8] if dim == 4 else js[4*offset:4*offset+16]
        fields = rows[i-start].decode("ascii").split()
        check(int(fields[0]) == i, "row index")
        for k, ((l,h), v) in enumerate(zip(endvalues, target)):
            check(Fraction(fields[1+2*k]) <= l-v <= h-v <= Fraction(fields[2+2*k]),
                  (i,k,"outward decimal endpoint"))
    return dict(dimension=dim, arcs=count, steps_per_arc=steps, records=count*steps,
                precision=prec, order=order, bytes=len(raw), compressed_bytes=len(compressed),
                uncompressed_sha256=digest(raw), gzip_sha256=digest(compressed),
                endpoint_sha256=digest(report))


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("command", choices=["export", "inspect"])
    p.add_argument("--jobs", type=int, default=8)
    args = p.parse_args()
    for path, h in zip(base.files[:3], base.pins):
        check(digest(path.read_bytes()) == h, str(path))
    if args.command == "inspect":
        for dim in (4,20):
            print(json.dumps(inspect(dim)), flush=True)
    else:
        ctypes.windll.kernel32.SetErrorMode(3)
        with tempfile.TemporaryDirectory(dir=W) as tmp:
            folder = Path(tmp)
            pin = build(folder)
            for dim in (4,20):
                export(folder, dim, args.jobs, pin)
