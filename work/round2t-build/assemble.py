"""Bind prechecked coefficient tables and endpoint estimates to the physical theorem."""
from pathlib import Path
import sys,time,subprocess
d=Path(__file__).resolve().parent
w=d.parent
runner=d/'check.py'
def wait_for(paths):
  until=time.monotonic()+2100
  while not all(p.exists() for p in paths):
    if time.monotonic()>until:raise TimeoutError(str([str(p) for p in paths if not p.exists()]))
    time.sleep(4)
wait_for([w/'round2t-kernel'/f'Round2tData{i:02}.olean' for i in range(16)])
subprocess.run([sys.executable,runner,'Round2tPanelNodes'],check=True)
until=time.monotonic()+2100
for name,dirs in [('Round2tSound',[w/'round2t-kernel',w/'round2t-poly']),('Round2tPanelAnchors',[w/'round2t-kernel',w/'round2t-red'])]:
  while not any((r/(name+'.olean')).exists() for r in dirs):
    if time.monotonic()>until:raise TimeoutError(name)
    time.sleep(4)
subprocess.run([sys.executable,runner,'Round2tPanels'],check=True)
subprocess.run([sys.executable,runner,'Round2tPhysical'],check=True)
