import Round2vOffset20
import Round2vOffset21
import Round2vOffset22
import Round2vOffset23
import Round2vOffset30
import Round2vOffset31
import Round2vOffset32
import Round2vOffset33
import Round2vColdDerivative
import Round2vColdMode
import Round2vColdModeCenter
import Round2vColdSecantSound
import Round2vOffsetData
import Round2vColdEncoded
import Round2vColdMatrix
import Round2vColdRows
import Round2vColdBounds
import Round2vVariation
import Round2vDissipation
import Round2vColdVariation
import Round2vColdSecant
import Round2vGain
import Round2vGainPart0
import Round2vGainPart1
import Round2vGainPart2
import Round2vGainPart3
import Round2vGainPart4
import Round2vGainPart5
import Round2vGainPart6
import Round2vGainChecked
import Round2vGainEstimate
import Round2vGainPhysical
import Round2vColdEntries
import Round2vArcGain
import Round2vArcPart0
import Round2vArcPart1
import Round2vArcPart2
import Round2vArcPart3
import Round2vArcPart4
import Round2vArcPart5
import Round2vArcPart6
import Round2vArcChecked
import Round2vArcEstimate
import Round2vArcPhysical
import Round2vGenericSecant
import Round2vOffset10
import Round2vOffset11
import Round2vOffset12
import Round2vOffset13
import Round2vSecondSecants
import Round2vThreshold
import Round2vPhysical
import Round2vVariationPanels
#print axioms HopfSpec.ColdPoly.p20_data
#print axioms HopfSpec.ColdPoly.p20_in
#print axioms HopfSpec.ColdPoly.p20_out
#print axioms HopfSpec.ColdPoly.p21_data
#print axioms HopfSpec.ColdPoly.p21_in
#print axioms HopfSpec.ColdPoly.p21_out
#print axioms HopfSpec.ColdPoly.p22_data
#print axioms HopfSpec.ColdPoly.p22_in
#print axioms HopfSpec.ColdPoly.p22_out
#print axioms HopfSpec.ColdPoly.p23_data
#print axioms HopfSpec.ColdPoly.p23_in
#print axioms HopfSpec.ColdPoly.p23_out
#print axioms HopfSpec.ColdPoly.p30_data
#print axioms HopfSpec.ColdPoly.p30_in
#print axioms HopfSpec.ColdPoly.p30_out
#print axioms HopfSpec.ColdPoly.p31_data
#print axioms HopfSpec.ColdPoly.p31_in
#print axioms HopfSpec.ColdPoly.p31_out
#print axioms HopfSpec.ColdPoly.p32_data
#print axioms HopfSpec.ColdPoly.p32_in
#print axioms HopfSpec.ColdPoly.p32_out
#print axioms HopfSpec.ColdPoly.p33_data
#print axioms HopfSpec.ColdPoly.p33_in
#print axioms HopfSpec.ColdPoly.p33_out
#print axioms HopfSpec.VolumeFlow.Cold.tangent_total
#print axioms HopfSpec.VolumeFlow.Cold.cold_endpoint_column
#print axioms HopfSpec.VolumeFlow.Cold.trajectory_shear
#print axioms HopfSpec.VolumeFlow.Cold.tangent_mode
#print axioms HopfSpec.VolumeFlow.Cold.endpoint_column_difference
#print axioms HopfSpec.VolumeFlow.Cold.center_input
#print axioms HopfSpec.VolumeFlow.Cold.center_mode_error
#print axioms HopfSpec.VolumeFlow.Cold.tail_secant_sound
#print axioms HopfSpec.VolumeFlow.Cold.cold_secant_sound
#print axioms HopfSpec.VolumeFlow.Cold.offset_checks
#print axioms HopfSpec.VolumeFlow.Cold.E_apply
#print axioms HopfSpec.VolumeFlow.Cold.encode_hasFDerivAt
#print axioms HopfSpec.VolumeFlow.Cold.F_smooth
#print axioms HopfSpec.VolumeFlow.Cold.encoded_state
#print axioms HopfSpec.VolumeFlow.Cold.encoded_tangent
#print axioms HopfSpec.VolumeFlow.Cold.Calc.smooth
#print axioms HopfSpec.VolumeFlow.Cold.Calc.shifted
#print axioms HopfSpec.VolumeFlow.Cold.Calc.row_norm
#print axioms HopfSpec.VolumeFlow.Cold.Calc.row_diff
#print axioms HopfSpec.VolumeFlow.Cold.Calc.shifted_bound
#print axioms HopfSpec.VolumeFlow.Cold.Calc.jacobian_lip
#print axioms HopfSpec.VolumeFlow.Cold.shift_bound
#print axioms HopfSpec.VolumeFlow.Cold.jac_lip
#print axioms HopfSpec.VolumeFlow.Cold.shift_lip
#print axioms HopfSpec.VolumeFlow.variation_column_ode
#print axioms HopfSpec.VolumeFlow.variation_column_panel
#print axioms HopfSpec.MixedReport.four_endpoint_column
#print axioms HopfSpec.VolumeFlow.shifted_error_bound
#print axioms HopfSpec.VolumeFlow.Cold.flow_nonexp
#print axioms HopfSpec.VolumeFlow.Cold.tangent_nonexp
#print axioms HopfSpec.VolumeFlow.Cold.tangent_difference
#print axioms HopfSpec.VolumeFlow.Cold.physical_axis_lip
#print axioms HopfSpec.VolumeFlow.Cold.axis_secant_error
#print axioms HopfSpec.MixedReport.FourGain.gainQ_short
#print axioms HopfSpec.MixedReport.FourGain.gain_at_2705
#print axioms HopfSpec.MixedReport.LastRow.gainBatch00
#print axioms HopfSpec.MixedReport.LastRow.gainBatch01
#print axioms HopfSpec.MixedReport.LastRow.gainBatch02
#print axioms HopfSpec.MixedReport.LastRow.gainBatch03
#print axioms HopfSpec.MixedReport.LastRow.gainBatch04
#print axioms HopfSpec.MixedReport.LastRow.gainBatch05
#print axioms HopfSpec.MixedReport.LastRow.gainBatch06
#print axioms HopfSpec.MixedReport.LastRow.gainBatch07
#print axioms HopfSpec.MixedReport.LastRow.gainBatch08
#print axioms HopfSpec.MixedReport.LastRow.gainBatch09
#print axioms HopfSpec.MixedReport.LastRow.gainBatch10
#print axioms HopfSpec.MixedReport.LastRow.gainBatch11
#print axioms HopfSpec.MixedReport.LastRow.gainBatch12
#print axioms HopfSpec.MixedReport.LastRow.gainBatch13
#print axioms HopfSpec.MixedReport.LastRow.gainBatch14
#print axioms HopfSpec.MixedReport.LastRow.gainBatch15
#print axioms HopfSpec.MixedReport.LastRow.gainBatch16
#print axioms HopfSpec.MixedReport.LastRow.gainBatch17
#print axioms HopfSpec.MixedReport.LastRow.gainBatch18
#print axioms HopfSpec.MixedReport.LastRow.gainBatch19
#print axioms HopfSpec.MixedReport.LastRow.gainBatch20
#print axioms HopfSpec.MixedReport.LastRow.gainBatch21
#print axioms HopfSpec.MixedReport.LastRow.gainBatch22
#print axioms HopfSpec.MixedReport.LastRow.gainBatch23
#print axioms HopfSpec.MixedReport.LastRow.gainBatch24
#print axioms HopfSpec.MixedReport.LastRow.gainBatch25
#print axioms HopfSpec.MixedReport.LastRow.gainBatch26
#print axioms HopfSpec.MixedReport.LastRow.gainBatch27
#print axioms HopfSpec.MixedReport.LastRow.gainBatch28
#print axioms HopfSpec.MixedReport.LastRow.gainBatch29
#print axioms HopfSpec.MixedReport.LastRow.gainBatch30
#print axioms HopfSpec.MixedReport.LastRow.gainBatch31
#print axioms HopfSpec.MixedReport.LastRow.gainBatch32
#print axioms HopfSpec.MixedReport.LastRow.gainBatch33
#print axioms HopfSpec.MixedReport.LastRow.gainBatch34
#print axioms HopfSpec.MixedReport.LastRow.gainBatch35
#print axioms HopfSpec.MixedReport.LastRow.gainBatch36
#print axioms HopfSpec.MixedReport.LastRow.gainBatch37
#print axioms HopfSpec.MixedReport.LastRow.gainBatch38
#print axioms HopfSpec.MixedReport.LastRow.gainBatch39
#print axioms HopfSpec.MixedReport.LastRow.gainBatch40
#print axioms HopfSpec.MixedReport.LastRow.gainBatch41
#print axioms HopfSpec.MixedReport.LastRow.gainBatch42
#print axioms HopfSpec.MixedReport.FourGain.gain_bound
#print axioms HopfSpec.MixedReport.FourGain.fourAbsRow_le
#print axioms HopfSpec.MixedReport.FourGain.physical_bound
#print axioms HopfSpec.MixedReport.FourGain.orbit_of_last_entries
#print axioms HopfSpec.VolumeFlow.Cold.closed_entries
#print axioms HopfSpec.MixedReport.FourGain.arc_sound
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch00
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch01
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch02
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch03
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch04
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch05
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch06
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch07
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch08
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch09
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch10
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch11
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch12
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch13
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch14
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch15
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch16
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch17
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch18
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch19
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch20
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch21
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch22
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch23
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch24
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch25
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch26
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch27
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch28
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch29
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch30
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch31
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch32
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch33
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch34
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch35
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch36
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch37
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch38
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch39
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch40
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch41
#print axioms HopfSpec.MixedReport.LastRow.arcGainBatch42
#print axioms HopfSpec.MixedReport.FourGain.arc_bound
#print axioms HopfSpec.MixedReport.FourGain.fourAbsRow_le_arcs
#print axioms HopfSpec.MixedReport.FourGain.budget_exact
#print axioms HopfSpec.MixedReport.FourGain.fourAbsRow_caps
#print axioms HopfSpec.MixedReport.FourGain.fourAbsRow_budget
#print axioms HopfSpec.MixedReport.FourGain.orbit_of_arc_tolerances
#print axioms HopfSpec.VolumeFlow.endpoint_axis_secant
#print axioms HopfSpec.ColdPoly.p10_data
#print axioms HopfSpec.ColdPoly.p10_in
#print axioms HopfSpec.ColdPoly.p10_out
#print axioms HopfSpec.ColdPoly.p11_data
#print axioms HopfSpec.ColdPoly.p11_in
#print axioms HopfSpec.ColdPoly.p11_out
#print axioms HopfSpec.ColdPoly.p12_data
#print axioms HopfSpec.ColdPoly.p12_in
#print axioms HopfSpec.ColdPoly.p12_out
#print axioms HopfSpec.ColdPoly.p13_data
#print axioms HopfSpec.ColdPoly.p13_in
#print axioms HopfSpec.ColdPoly.p13_out
#print axioms HopfSpec.VolumeFlow.Cold.second_offset_checks
#print axioms HopfSpec.VolumeFlow.Cold.second_secants
#print axioms HopfSpec.VolumeFlow.threshold_coordinate
#print axioms HopfSpec.VolumeFlow.threshold_entries_of_lip
#print axioms HopfSpec.MixedReport.FourGain.orbit_from_first_two_jacobians
#print axioms HopfSpec.MixedReport.FourGain.orbit_from_first_and_threshold_lip
#print axioms HopfSpec.MixedReport.four_endpoint_from_panels
