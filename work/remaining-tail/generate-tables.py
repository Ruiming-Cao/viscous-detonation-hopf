"""Generate independent Lean Taylor certificate inputs from the frozen replay archive."""
import argparse
from functools import lru_cache
from hashlib import sha256
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
REPLAY = ROOT.parent / 'round2k-replay'
MANIFEST_HASH = '43b229bbaf1c1c77202c0f805db4f1757cbb33155288537f11775e7ed59a77a2'
HEADER = 'open Round2hTaylor Round2jEngine\nset_option maxRecDepth 32768\nset_option maxHeartbeats 0\n'
def digest(data):
    return sha256(data).hexdigest()

def write(path, data):
    if isinstance(data, str):
        data = data.encode('utf8')
    if not path.exists() or path.read_bytes() != data:
        tmp = path.with_suffix(path.suffix+'.tmp')
        tmp.write_bytes(data)
        tmp.replace(path)

@lru_cache(maxsize=4)
def verify_chunk(name, checksum):
    data = (REPLAY / name).read_bytes()
    if digest(data) != checksum:
        raise ValueError(f'Frozen chunk SHA mismatch: {name}')
    return data

def squares(table, steps, terms, cols):
    out = bytearray()
    for s in range(steps):
        for b in range(2):
            x = []
            for t in range(cols):
                start = 96*terms*6*((2*s+b)*cols+t)
                seq = [int.from_bytes(table[k:k+48],'little')-2**383
                       for k in range(start, start+terms*96, 48)]
                x.append(list(zip(seq[::2],seq[1::2])))
            for t in range(cols):
                for n in range(terms):
                    lo = hi = 0
                    for j in range(n+1):
                        a, c = x[t][j]
                        b0, d = x[0][n-j]
                        prods = a*b0, a*d, c*b0, c*d
                        lo += min(prods)
                        hi += max(prods)
                    factor = 2 if t else 1
                    out.extend((2**767+factor*lo).to_bytes(96,'little'))
                    out.extend((2**767+factor*hi).to_bytes(96,'little'))
    return bytes(out)

def inputs(arc, chunks):
    result = {}
    for kind, cols in [('center',1),('variation',5)]:
        chunk, = [c for c in chunks if c['kind']==kind and c['arcs'][0]<=arc<c['arcs'][1]]
        start,end = chunk['arcs']
        steps,order = chunk['steps'],chunk['order']
        res = {'steps':steps,'order':order,'files':{}}
        for part,info in chunk['files'].items():
            data = verify_chunk(info['path'],info['sha256'])
            width = steps * (2*cols*6*(order+1)*96 if part=='table' else 4*4*cols*144)
            assert len(data)==width*(end-start)==info['bytes']
            offset = width*(arc-start)
            sliced = data[offset:offset+width]
            records = [(part,sliced)]
            if part == 'table':
                records.append(('squares',squares(sliced,steps,order+1,cols)))
            for name,blob in records:
                path = f'data/{arc}-{kind}-{name}.bin'
                write(ROOT/path,blob)
                res['files'][name] = {'path':path,'bytes':len(blob),'sha256':digest(blob)}
        result[kind] = res
    return result

def arc_data(arc,info):
    name=f'TailArc{arc}'
    out = [f'import TailReplay\nnamespace HopfSpec.{name}\nopen Round2hTaylor Round2jEngine Round2hTaylor.FractionBox FrozenMatching']
    for kind,cols in [('center',1),('variation',5)]:
        p,s=info[kind]['order']+1, info[kind]['steps']
        for part,what in [('table','Words'),('stages','Stages'),('squares','Squares')]:
            file=info[kind]['files'][part]
            out.append(f'def {kind}{what} : Array Nat := packed_f64_rows "{file["path"]}" {s} {file["bytes"]//(s*8)}')
    p=info['center']['order']+1; q=info['variation']['order']+1
    nc=info['center']['steps']; nv=info['variation']['steps']
    out.append(f"""
def cTick (s : Fin {nc}) (b : Fin 2) := TailReplay.tick centerWords {p} 1 s.val b.val 0
def tick (s : Fin {nv}) (b : Fin 2) (t : ℕ) := TailReplay.tick variationWords {q} 5 s.val b.val t
def cCell (s : Fin {nc}) (b : Fin 2) := TailReplay.cell (cTick s b)
def cell (s : Fin {nv}) (b : Fin 2) (t : ℕ) := TailReplay.cell (tick s b t)
def cTable (s : Fin {nc}) (b : Fin 2) := TailReplay.table (cTick s b)
def table (s : Fin {nv}) (b : Fin 2) := TailReplay.table (tick s b 0)
def dir (s : Fin {nv}) (b : Fin 2) (j : Fin 4) := TailReplay.table (tick s b (j.val+1))
def cState (s : Fin {nc}) (b : ℕ) : Box := fun k => TailReplay.stage centerStages 4 s.val b k.val
def state (s : Fin {nv}) (b : ℕ) : Box := fun k => TailReplay.stage variationStages 20 s.val b k.val
def columns (s : Fin {nv}) (b : ℕ) (j : Fin 4) : Box :=
  fun k => TailReplay.stage variationStages 20 s.val b (4+4*k.val+j.val)
def fc (s : Fin {nc}) (b : Fin 2) := Round2nArc.fromTicks (cTick s b)
def fv (s : Fin {nv}) (b : Fin 2) (t : ℕ) := Round2nArc.fromTicks (tick s b t)
def csq (s : Fin {nc}) (b : Fin 2) := TailReplay.square centerSquares {p} 1 s.val b.val 0
def vsq (s : Fin {nv}) (b : Fin 2) (t : ℕ) := TailReplay.square variationSquares {q} 5 s.val b.val t
def cc (s : Fin {nc}) (b : Fin 2) := bc physical (fc s b) (csq s b) (1/{4*nc}) {p}
def vc (s : Fin {nv}) (b : Fin 2) := bc physical (fv s b 0) (vsq s b 0) (1/{4*nv}) {q}
def tangent (s : Fin {nv}) (b : Fin 2) (j : Fin 4) := dc physical (fv s b 0) (fv s b (j.val+1))
  (vsq s b 0) (vsq s b (j.val+1)) (1/{4*nv}) {q}

theorem center_sound {{s b N}} (c : ∀ m : Fin {p}, csq s b m = sq (fc s b) m)
    (ini : initialCheck physical (cTable s b) 16 64 = true) (ch : ∀ n : Fin N, cc s b n=true) :
    Round2hTaylor.check physical (cTable s b) (1/{4*nc}) 16 64 N = true := by
  have e : (fc s b).view=cTable s b := TailReplay.table_view _
  rw [←e] at ini ⊢
  exact base_verified c ini ch

theorem variation_sound {{s b N}} (c : ∀ m : Fin {q}, vsq s b 0 m=sq (fv s b 0) m)
    (d : ∀ j : Fin 4, ∀ m : Fin {q}, vsq s b (j.val+1) m=dsq (fv s b 0) (fv s b (j.val+1)) m)
    (ini : initialCheck physical (table s b) 16 64=true)
    (di : ∀ j, dirInitialCheck (table s b) (dir s b j)=true)
    (ch : ∀ n : Fin N, vc s b n=true) (dh : ∀ n : Fin N, ∀ j,tangent s b j n=true) :
    dualCheck physical (table s b) (dir s b) (1/{4*nv}) 16 64 N=true := by
  have e : (fv s b 0).view=table s b := TailReplay.table_view _
  have move : (fun j : Fin 4 => (fv s b (j.val+1)).view)=dir s b := funext fun _ => TailReplay.table_view _
  rw [←e,←move] at di ⊢
  rw [←e] at ini
  exact dual_verified c d (base_verified c ini ch) di dh
end HopfSpec.{name}
""")
    write(ROOT/(name+'Data.lean'),'\n'.join(out))

def check_prop(kind, when, h, order):
    if kind=='center':
        return f'Round2hTaylor.check physical (cTable {when}) (1/{h}) 16 64 {order} = true'
    return f'dualCheck physical (table {when}) (dir {when}) (1/{h}) 16 64 {order} = true'

def rows(arc,info):
    mod=f'TailArc{arc}'
    imports=[]
    step_count=max(data['steps'] for data in info.values())
    for s in range(step_count):
        for b in range(2):
            name=f'{mod}RowS{s}B{b}'
            start=[f'import {mod}Data',f'namespace HopfSpec.{mod}',HEADER]
            tail=[f'import {name}Start',f'namespace HopfSpec.{mod}',HEADER]
            imports.append('import '+name)
            args=f'{s} {b}'
            z=f'{s}_{b}'
            for kind,data in info.items():
                if s>=data['steps']:
                    continue
                p=data['order']+1
                n=p-2+b
                prop=check_prop(kind,args,4*data['steps'],n)
                if kind=='center':
                    start.extend([
                      f'theorem cs{z} : ∀ m : Fin {p}, csq {args} m=sq (fc {args}) m := by decide +kernel',
                      f'theorem ci{z} : initialCheck physical (cTable {args}) 16 64=true := by decide +kernel'])
                    for k in range(n):
                        (start if k<6 else tail).append(
                            f'theorem c{z}_{k} : cc {args} {k}=true := by decide +kernel')
                    tail.extend([f'theorem center{z} : {prop} := by',f'  apply center_sound cs{z} ci{z}',
                                 '  intro n; fin_cases n',*(f'  · exact c{z}_{k}' for k in range(n))])
                else:
                    start.extend([
                      f'theorem vs{z} : ∀ m : Fin {p}, vsq {args} 0 m=sq (fv {args} 0) m := by decide +kernel',
                      f'theorem vi{z} : initialCheck physical (table {args}) 16 64=true := by decide +kernel',
                      f'theorem di{z} : ∀ j,dirInitialCheck (table {args}) (dir {args} j)=true := by decide +kernel'])
                    for j in range(4):
                        start.append(f'private theorem e{z}_{j} : ∀ m : Fin {p},vsq {args} {j+1} m=dsq (fv {args} 0) (fv {args} {j+1}) m := by decide +kernel')
                    start.extend([f'theorem ds{z} (j : Fin 4) : ∀ m : Fin {p}, vsq {args} (j.val+1) m=dsq (fv {args} 0) (fv {args} (j.val+1)) m := by',
                                  '  fin_cases j',*(f'  · exact e{z}_{j}' for j in range(4))])
                    for k in range(n):
                        (start if k<6 else tail).append(f'theorem v{z}_{k} : vc {args} {k}=true ∧ ∀ j,tangent {args} j {k}=true := by decide +kernel')
                    tail.extend([f'theorem variation{z} : {prop} := by',
                                 f'  have h (n : Fin {n}) : vc {args} n=true ∧ ∀ j,tangent {args} j n=true := by',
                                 '    fin_cases n',*(f'    · exact v{z}_{k}' for k in range(n)),
                                 f'  exact variation_sound vs{z} ds{z} vi{z} di{z} (fun n=>(h n).1) (fun n=>(h n).2)'])
                tail.append(f'#print axioms {kind}{z}')
            for suffix,lines in [('Start',start),('',tail)]:
                write(ROOT/(name+suffix+'.lean'),'\n'.join([*lines,f'end HopfSpec.{mod}','']))
    all_rows=[*imports,f'namespace HopfSpec.{mod}',HEADER]
    for kind,data in info.items():
        for b in range(2):
            label=kind+'_'+('tube' if b else 'point')
            prop=check_prop(kind,f's {b}',4*data['steps'],data['order']-1+b)
            all_rows.extend([f'theorem {label} (s : Fin {data["steps"]}) : {prop} := by','  fin_cases s',
                             *(f'  · exact {kind}{s}_{b}' for s in range(data['steps'])),f'#print axioms {label}'])
    write(ROOT/(mod+'Checks.lean'),'\n'.join([*all_rows,f'end HopfSpec.{mod}','']))

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--first',type=int,default=507)
    parser.add_argument('--last',type=int,default=670)
    args=parser.parse_args()
    assert 507<=args.first<=args.last<=670
    raw=(REPLAY/'manifest.json').read_bytes()
    if digest(raw)!=MANIFEST_HASH:
        raise ValueError('Unexpected frozen replay manifest')
    chunks=json.loads(raw)['chunks']
    path=ROOT/'manifest.json'
    manifest=json.loads(path.read_text(encoding='utf8')) if path.exists() else {'input_sha256':MANIFEST_HASH,'arcs':{}}
    assert manifest['input_sha256']==MANIFEST_HASH
    (ROOT/'data').mkdir(exist_ok=True)
    for arc in range(args.first,args.last+1):
        info=inputs(arc,chunks)
        arc_data(arc,info)
        rows(arc,info)
        manifest['arcs'][str(arc)]=info
        write(path,json.dumps(manifest,indent=2,sort_keys=True)+'\n')
        if arc==args.first or arc%10==0 or arc==args.last:
            print(f'Generated {arc}',flush=True)

if __name__=='__main__':
    main()
