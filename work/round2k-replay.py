"""Reconstruct the selected higher Taylor coefficients through arc 670."""
import hashlib
import json
import runpy
import argparse
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

WORK = Path(__file__).resolve().parent
TRACES = WORK / "round2i-lower-budget" / "traces" / "manifest.json"
OUTPUT = WORK / "round2k-replay"
MANIFEST_SHA = "3f9ff37e01a99217e408f8394f4ce17cdb9914eab9f43e48a58d5bf2d1f034a2"


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def verify(**data):
    assert data["source_sha256"] == MANIFEST_SHA == digest(TRACES)
    source = json.loads(TRACES.read_text(encoding="utf8"))
    for kind, dim in (("center",4), ("variation",20)):
        cursor = 475
        for block in (b for b in data["chunks"] if b["kind"] == kind):
            start, end = block["arcs"]
            steps, order = block["steps"], block["order"]
            assert cursor == start < end <= 671
            group, = (g for g in source[kind]["chunks"] if g["arcs"][0] <= start < end <= g["arcs"][1])
            assert (steps,order,block["trace_sha256"]) == (group["steps"],group["order"],group["sha256"])
            blobs = {}
            for part, info in block["files"].items():
                raw = (OUTPUT / info["path"]).read_bytes()
                assert info["bytes"] == len(raw) and hashlib.sha256(raw).hexdigest() == info["sha256"]
                blobs[part] = memoryview(raw)
            # Integer endpoints use grids 2^-512 (stages) and 2^-320 (coefficients).
            stages, table = blobs["stages"], blobs["table"]
            cols = 1 if dim == 4 else 5
            stage_size = dim*2*72
            row_size = (order+1)*2*48
            count = (end-start)*steps
            assert len(stages) == count*4*stage_size
            assert len(table) == count*2*cols*6*row_size
            def pair(blob, offset, size):
                bias = 1 << (8*size-1)
                return tuple(int.from_bytes(blob[offset+i:offset+i+size],"little")-bias for i in (0,size))
            for t in range(count):
                st = 4*t*stage_size
                if t % steps:
                    assert stages[st-stage_size:st] == stages[st:st+stage_size]
                for k in range(dim):
                    component, col = (k,0) if k<4 else ((k-4)//4,1+(k-4)%4)
                    x, tube, tail, end_box = (pair(stages,st+b*stage_size+k*144,72) for b in range(4))
                    def coeff(b, n):
                        offset = (((2*t+b)*cols+col)*6+component)*row_size+n*96
                        lo, hi = pair(table, offset, 48)
                        assert lo <= hi
                        return lo << 192, hi << 192
                    assert coeff(0,0) == x and coeff(1,0) == tube
                    a, b = coeff(1,1)
                    assert tube[0] < x[0]+min(0,a) and x[1]+max(0,b) < tube[1]
                    a, b = coeff(1,order)
                    assert tail[0] <= a <= b <= tail[1]
                    for n in range(order):
                        lo,hi = coeff(0,n)
                        a += lo
                        b += hi
                    assert end_box[0] <= a <= b <= end_box[1]
            cursor = end
        assert cursor == 671


def replay(job):
    kind, start, end, steps, order, source = job
    prefix = f"{start}-{end}"
    gen = runpy.run_path(str(WORK / "round2j-data.py"))["gen"]
    report = gen(kind, start, end-start, f"{OUTPUT.name}/{prefix}")
    assert (report["steps"], report["order"], report["trace_sha256"]) == (steps, order, source)
    count = (end-start)*steps
    dim = 4 if kind == "center" else 20
    size = {"stages": count*4*dim*2*72,
            "table": count*2*(1 if dim == 4 else 5)*6*(order+1)*2*48}
    for part in ("stages", "table"):
        path = OUTPUT / f"{prefix}-{kind}-{part}.bin"
        entry = report["files"][part]
        assert entry["bytes"] == size[part] == path.stat().st_size
        assert entry["sha256"] == digest(path)
        entry["path"] = path.name
    return dict(kind=kind, arcs=[start,end], **report)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--verify", action="store_true", help="audit the saved integer tables")
    args = parser.parse_args()
    save = OUTPUT / "manifest.json"
    if args.verify:
        verify(**json.loads(save.read_text(encoding="utf8")))
        print("verified integer inclusions and substep links on arcs 475..670", flush=True)
        return
    assert digest(TRACES) == MANIFEST_SHA
    selected = json.loads(TRACES.read_text(encoding="utf8"))
    jobs = []
    for kind in ("center", "variation"):
        cursor = 475
        for group in selected[kind]["chunks"]:
            start, end = group["arcs"]
            if end <= cursor:
                continue
            assert start <= cursor < end <= 671
            jobs.append((kind,cursor,end,group["steps"],group["order"],group["sha256"]))
            cursor = end
        assert cursor == 671
    OUTPUT.mkdir(exist_ok=True)
    with ProcessPoolExecutor(max_workers=2) as pool:
        reports = list(pool.map(replay, jobs))
    verify(source_sha256=MANIFEST_SHA, chunks=reports)
    save.write_text(json.dumps(dict(source_sha256=MANIFEST_SHA, chunks=reports),
                               indent=2) + "\n", encoding="utf8")
    for kind in ("center", "variation"):
        blocks = [b for b in reports if b["kind"] == kind]
        steps = sum((b["arcs"][1]-b["arcs"][0])*b["steps"] for b in blocks)
        print(kind, len(blocks), "blocks,", steps, "substeps", flush=True)
    print(digest(save), flush=True)


if __name__ == "__main__":
    main()
