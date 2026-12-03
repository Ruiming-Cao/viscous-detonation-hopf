"""Reuse the 2q short-row grouping and previously generated 2v finite case splits."""
from pathlib import Path
import re
h=Path(__file__).resolve().parent
for part in range(7):
    src=(h/f'Round2vGainPart{part}.lean').read_text(encoding='utf8')
    src=src.replace('import Round2vGain','import Round2vArcGain')
    src=src.replace('shortGain ','shortArcGood ').replace(' ≤ 2631754','')
    src=src.replace('gainQ ', 'arcGood ')
    src=src.replace('gainBatch', 'arcGainBatch')
    src=re.sub(r'\(gainQ_short _ _ (\([^\n]+?\))\)\.trans_le (\(pass\d+_\d+ t\))',r'arc_sound _ _ \1 \2',src)
    src=re.sub(r'\b(pass|v)(\d+_\d+)',r'arc_\1\2',src)
    (h/f'Round2vArcPart{part}.lean').write_text(src,encoding='utf8')
s=(h/'Round2vGainChecked.lean').read_text(encoding='utf8')
s=s.replace('Round2vGainPart','Round2vArcPart').replace('gain_bound','arc_bound').replace('gainQ ','arcGood ').replace(' ≤ 2631754','').replace('gainBatch','arcGainBatch')
(h/'Round2vArcChecked.lean').write_text(s,encoding='utf8')
