"""Rebuild the four positive directional witnesses for the first physical arc."""
from pathlib import Path
from decimal import Decimal as R
from fractions import Fraction as F
from struct import unpack_from
from hashlib import sha256
import argparse,json,re,runpy

h=Path(__file__).resolve().parent
w=h.parent
old=runpy.run_path(str(w/'round2t-generate.py'))
D=old['D']; ef=old['ef']; ti=old['ti']; series=old['series']; nodes=old['nodes']; bv=old['bv']; be=old['be']
arg=argparse.ArgumentParser()
arg.add_argument('--check',action='store_true')
args=arg.parse_args()
def save(name,text):
    p=h/name
    if args.check:
        assert p.read_bytes()==text.encode(),name
    else:
        p.write_bytes(text.encode())
anchor_book=(w/'round2t-red'/'Round2tPanelAnchorValues.lean').read_text(encoding='utf8')
anchor_mn=[tuple(map(int,pair)) for pair in re.findall(r'\(m:=(\d+)\) \(n:=(\d+)\)',anchor_book)]
assert len(anchor_mn)==10
blocks=(w/'round2f-blocks.f64le').read_bytes()
trial=unpack_from('<16d',blocks,320*16*8)
def at(p,s):
    a,b,n,j,e=(sum(y*(s**i) for i,y in enumerate(row)) for row in p)
    return [F(1)+F(a,D),F(ef)+F(b,D),F(1)+F(n-j,D),F(j,D)]
def data(l):
    v,e,z,j=nodes[320]
    if l==0:v+=R('1e-10')
    if l==1:e+=R('1e-10')
    if l==2:z+=R('1e-10')
    if l==3:j+=R('1e-10')
    state=(bv+v-1,be+e-ef,z+j-1,j)
    panels=[]
    for idx in range(16):
        hot=state[1]+ef-ti>R('.024')
        assert hot==(idx<10)
        for half in range(2):
            for i in range(8):
                s=series(state,R(1)/1024,40,state[1]+ef-ti>R('.016'))
                state=tuple(map(sum,s[:4]))
            if half==0:
                p=[[int((a*D).to_integral_value()) for a in row] for row in series(state,R(1)/128,56,hot)]
        panels.append(p)
    return panels
def emit_block(l,m,pp):
    lines=['import Round2tCore','import Round2tPanels','import Round2tPanelAnchorCore',
        'noncomputable section','open Set','namespace HopfSpec.HotPoly.FirstOffsets',
        'open ColdPoly PanelIgnition','set_option maxHeartbeats 0','set_option maxRecDepth 100000']
    for idx in range(4*m,4*m+4):
        p=pp[idx];t=f'o{l}p{idx:02}'
        for k,row in zip('abnje',p):
            lines.append(f'private def {t}_{k} : List ℤ := ['+',\n'.join(map(str,row))+']')
        lines+= [f'def {t} : Curve := ⟨'+','.join(t+'_'+k for k in 'abnje')+'⟩',
                f'theorem {t}_data : DataOK {t} := by decide +kernel']
        branch='hot' if idx<10 else 'cold'
        lines+=[f'private theorem {t}_check : {branch}Check {t}.b {t}.e := by decide +kernel']
        if idx<10:
            b,e=[sum((-1)**i*x for i,x in enumerate(p[k])) for k in (1,4)]
            ar=F(-5,2)/(F(b,D)-F(41,10000))
            digit=(ar*10**30).__floor__();mm,nn=anchor_mn[idx]
            lines += [f'private def {t}bt : ℤ := {b}',f'private def {t}et : ℤ := {e}',
                f'private theorem {t}_fit : HotAnchor.fittedAnchor {t}bt {t}et :=',
                f'  HotAnchor.fitted_of_exp (arg:={digit}) (m:={mm}) (n:={nn}) (by decide +kernel) (by decide +kernel) (by decide +kernel)',
                f'private theorem {t}_anchor : anchor {t}.b {t}.e := by',
                f'  have b : ival {t}.b (-1) = {t}bt := by decide +kernel',
                f'  have e : ival {t}.e (-1) = {t}et := by decide +kernel',
                f'  unfold anchor leftValue; rw [b,e]; simpa only [D,Int.cast_pow,Int.cast_ofNat,HotAnchor.fittedAnchor] using {t}_fit']
        lines += [f'theorem {t}_activation (t : ℝ) (ht : t∈Icc 0 (1/64)) :',
            f'    |value {t}.e t - ignition leftParam ((point {t} t) 1)| ≤ 1/10^25 := by',
            f'  change |PanelIgnition.scaled {t}.e (arg t) - ignition leftParam (freshEnergy+PanelIgnition.scaled {t}.b (arg t))| ≤ _',
            f'  exact {branch}_sound {t}_check '+(f'{t}_anchor ' if idx<10 else '')+'(arg_bound ht)']
    lines+=['end HopfSpec.HotPoly.FirstOffsets']
    save(f'Round2wOffset{l}G{m}.lean','\n'.join(lines)+'\n')
def pack(l):
    p=f'dir{l}';ss=[f'o{l}p{idx:02}' for idx in range(16)]
    lines=[f'import Round2wOffset{l}G{m}' for m in range(4)]+['import Round2wFirstCertificate',
        'noncomputable section','open Set','namespace HopfSpec.HotPoly.FirstOffsets',
        'set_option maxHeartbeats 0','set_option maxRecDepth 100000',
        f'def {p} : Fin 16 → Curve := !['+','.join(ss)+']',
        f'theorem exit_tight{l} : ∀ k : Fin 4, |endpointQ ({p} 15) 1 k-endpointQ (HotPoly.panel 15) 1 k-(1/10^10)*TransitionNodes.rawBlock 320 k {l}| ≤ (1/10^21:ℚ) := by decide +kernel',
        f'theorem certificate{l} : FirstOffsetCertificate {l} {p} := by','  constructor','  · intro j; fin_cases j']
    lines += [f'    · exact {s}_data' for s in ss]
    lines+=['  · intro j t ht; fin_cases j']+[f'    · exact {s}_activation t ht' for s in ss]
    lines+=['  · decide +kernel','  · decide +kernel',f'  · exact fun k => (exit_tight{l} k).trans (by norm_num)','end HopfSpec.HotPoly.FirstOffsets']
    save(f'Round2wOffsetDir{l}.lean','\n'.join(lines)+'\n')
base=data(None)
for i,p in enumerate(base):
    body=(w/'round2t-poly'/f'Round2tData{i:02}.lean').read_text(encoding='utf8')
    parsed=[[int(s) for s in match.split(',')] for match in re.findall(r'List ℤ := \[([^\]]+)\]',body)]
    assert p==parsed
report={'center_panels_exactly_reproduced':16,'degree':56,'tinyticks':D,
    'inputs':{name:sha256((w/name).read_bytes()).hexdigest() for name in
              ('round2t-generate.py','round2s-polynomials.py','round2f-blocks.f64le','round2f-centers.f64le')},
    'files':{},'offsets':[]}
for l in range(4):
    pp=data(l);first=at(pp[0],-1);end=at(pp[15],1);ref=at(base[15],1)
    errors=[abs(end[k]-ref[k]-F(1,10**10)*F(trial[4*k+l])) for k in range(4)]
    seam=max(abs(a-b) for i in range(15) for a,b in zip(at(pp[i],1),at(pp[i+1],-1)))
    initial=at(base[0],-1);entry=max(abs(first[k]-initial[k]-(F(1,10**10) if k==l else 0)) for k in range(4))
    assert seam<=F(1,10**32) and max(errors)<=F(1,10**16) and entry<F(1,10**51)
    for m in range(4):emit_block(l,m,pp)
    pack(l)
    report['offsets'].append(dict(l=l,seam=float(seam),entry_diff=float(entry),end_diff=[float(i) for i in errors],
                                  seam_Q=str(seam),entry_Q=str(entry),end_Q=[str(i) for i in errors]))
lines=[f'import Round2wOffsetDir{l}' for l in range(4)]+['namespace HopfSpec.HotPoly.FirstOffsets',
    'noncomputable def panel : Fin 4 → Fin 16 → Curve := ![dir0,dir1,dir2,dir3]',
    'theorem certificate (l : Fin 4) : FirstOffsetCertificate l (panel l) := by',
    '  fin_cases l']+[f'  · exact certificate{l}' for l in range(4)]
lines+=['theorem exit_tight (l k : Fin 4) : |endpointQ (panel l 15) 1 k-endpointQ (HotPoly.panel 15) 1 k-(1/10^10)*TransitionNodes.rawBlock 320 k l| ≤ (1/10^21:ℚ) := by',
    '  fin_cases l']+[f'  · exact exit_tight{l} k' for l in range(4)]+['end HopfSpec.HotPoly.FirstOffsets']
save('Round2wFirstOffsets.lean','\n'.join(lines)+'\n')
report['files']={p.name:sha256(p.read_bytes()).hexdigest() for p in sorted(h.glob('Round2wOffset*.lean'))}
save('offsets.json',json.dumps(report,indent=2)+'\n')
print(report['offsets'],flush=True)
