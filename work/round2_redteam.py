"""Sensitivity of the corrected 1/4 mesh to its two left boundary rows only."""
import json
from pathlib import Path

import numpy as np
from scipy.sparse.linalg import splu

from round1_matching import assemble, boundary_rows, free_coordinates, load_archive, model


def main():
    width = 0.25
    grid = np.arange(-168, 1 + width/2, width)
    phase = np.flatnonzero(grid == 0).item()
    nodes = np.empty((len(grid), 4))
    spline = load_archive()
    nodes[:phase+1] = spline(1+grid[:phase+1]/200)[:,:4]
    nodes[phase+1:] = spline(grid[phase+1:])[:,4:] - model.base
    nodes[-1,2] = 1 - nodes[-1,3]
    left = boundary_rows()
    J, F, _ = assemble(nodes, phase, width, 64, left, left@nodes[0], 0.)
    delta = splu(J).solve(-F).reshape((-1,4))
    trial = nodes + delta
    trial[-1,2] = 1-trial[-1,3]
    trial_J, _, _ = assemble(trial, phase, width, 64, left, left@trial[0], 0.)
    rhs = np.zeros((J.shape[0],2))
    rhs[:2] = np.eye(2)
    response = splu(trial_J).solve(rhs)
    gain = np.abs(response).sum(axis=1).reshape((-1,4))
    P = np.stack([free_coordinates(e) for e in np.eye(4)], axis=1)
    shift = P@delta[0]
    margin = np.array([1e-31,1e-29]) - np.abs(shift)
    rleft = min(margin/np.abs(P).sum(axis=1))
    rright = 1e-15 - np.max(np.abs(delta[-1,[0,1,3]]))
    left_label_gain = np.abs(P@response[:4]).sum(axis=1)
    psize = max(abs(P@trial[0]))
    left_value_old = 2*1e-9*psize
    left_value_new = 2*3100*(200*psize)**2
    radius_profile = np.maximum(rleft/2, np.min([np.full(len(grid),1e-10),1e-6*np.abs(trial).max(axis=1)],axis=0))
    radius_profile[0] = rleft/2
    radius_profile[-1] = rright/2
    scaled_gain = gain.max(axis=1)/radius_profile
    mode_lip = 2*3100*(200**2)*(psize+max(margin))
    mod_input = np.max(np.abs(P).sum(axis=1))*radius_profile[0]
    info = dict(mesh_width=width,dimension=J.shape[0],
        left_row_l1=np.abs(left).sum(axis=1).tolist(),free_row_l1=np.abs(P).sum(axis=1).tolist(),
        left_correction=shift.tolist(),label_margins=margin.tolist(),max_admissible_isotropic_left_radius=rleft,
        right_margin=float(rright),gain_max=float(gain.max()),gain_left=gain[0].tolist(),gain_right=gain[-1].tolist(),
        left_label_gain=left_label_gain.tolist(),worst_normalized_gain=float(scaled_gain.max()),
        normalized_peak_x=float(grid[scaled_gain.argmax()]),radius_left=radius_profile[0],radius_right=radius_profile[-1],
        old_left_residual_cap=left_value_old,new_left_residual_cap=left_value_new,
        left_Y_old=scaled_gain.max()*left_value_old,left_Y_new=scaled_gain.max()*left_value_new,
        left_Z_new=scaled_gain.max()*mode_lip*mod_input,
        left_Z_from_frame_9s=scaled_gain.max()*2e-3*radius_profile[0]
           *max(np.abs(P[0]).sum(),1e-6*np.abs(P[1]).sum()),
        left_Z_from_frame_coarse_projection=scaled_gain.max()*4e-3*radius_profile[0],
        weight_rule="virtual nodal isotropic audit weights = max(rleft/2,min(1e-10, 1e-6*max_abs(trial node))), except first and last nodes rleft/2 and rright/2",
        status="floating diagnostic at trial Jacobian, only left two rows. LeftBoundaryQuadratic proves the scalar center formula for exact left eigendata. Specific row identification, preconditioner and floating constants still require rigorous bounds. left_Z_new uses a proposed stronger chord bound; the other two Z estimates use the existing 9s tangent bound.")
    out = Path(__file__).with_name("round2-redteam.json")
    out.write_text(json.dumps(info, indent=2)+"\n", encoding="utf-8")
    print(out.read_text())
if __name__ == "__main__":
    main()
