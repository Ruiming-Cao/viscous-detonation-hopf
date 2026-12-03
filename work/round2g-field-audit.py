"""Rebuild the quadratic expansion and moving-chart proofs with a fresh output path."""

import hashlib
import os
from pathlib import Path
import subprocess
import tempfile


WORK = Path(__file__).resolve().parent
OUT = WORK.parent / 'outputs'
FORMAL = Path('E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal')
LEAN = FORMAL / 'tooling/lean-4.19.0-windows/bin/lean.exe'
MODULES = (
    ('QuadraticCoefficients', 'QuadraticField', ('chemApprox_error',)),
    ('QuadraticIgnition', 'QuadraticField', ('ignition_taylor',)),
    ('QuadraticBilinear', 'QuadraticField', ('Q_bound', 'Q_diag_lipschitz')),
    ('QuadraticField', 'QuadraticField', ('polynomial_expansion', 'cubic_remainder')),
    ('QuadraticTensor', 'QuadraticField', ('Q_eq_sum', 'qCoeff_error')),
    ('QuadraticMovingChart', 'MovingChart', ('core_physical', 'lift_solution', 'project_solution')),
    ('MovingChartNodeBounds', 'TransitionNodes', ('chart_margins_through_zero',)),
    ('QuadraticTerminalIVP', 'QuadraticTerminal', ('last_arc_local_solution',)),
)


def main():
    reports = [subprocess.check_output([LEAN, '--version'], text=True).strip()]
    base = next(
        line.split(': ', 1)[1] for line in
        (OUT / 'HopfSpec-build.txt').read_text(encoding='utf-8').splitlines()
        if line.startswith('Project output (empty at start): ')
    )
    with tempfile.TemporaryDirectory(dir=WORK, prefix='round2g-field-audit-') as tmp:
        paths = [tmp, WORK / 'center-certificate-build', base, WORK / 'reuse-lib',
                 *sorted((FORMAL / '.lake/packages').glob('*/.lake/build/lib/lean'))]
        env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, paths)))
        for module, namespace, names in MODULES:
            src = OUT / (module + '.lean')
            run = subprocess.run(
                [LEAN, f'--root={OUT}', '-o', Path(tmp) / (module + '.olean'), src],
                env=env, capture_output=True,
            )
            rows = (run.stdout + run.stderr).decode('utf-8').strip().splitlines()
            expected = [
                f"'HopfSpec.{namespace}.{name}' depends on axioms: [propext, Classical.choice, Quot.sound]"
                for name in names
            ]
            if run.returncode or rows != expected:
                raise SystemExit(module + ' audit failed\n' + '\n'.join(rows))
            reports.append(f'{module}.lean exit=0 SHA256={hashlib.sha256(src.read_bytes()).hexdigest()}')
            reports.extend(rows)
    report = '\n'.join(reports) + '\n'
    (WORK / 'round2g-field-audit.log').write_text(report, encoding='utf-8')
    print(report, end='')


if __name__ == '__main__':
    main()
