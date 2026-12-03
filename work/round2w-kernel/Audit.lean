import Round2wWideCold
import Round2wChemical
import Round2wEncoded
import Round2wChemicalWindow
import Round2wFullBounds
import Round2wShifted
import Round2wTwoFlows
import Round2wAxisLip
import Round2wFirstCertificate
import Round2wFirstSound
import Round2wEntries
import Round2wBudget
import Round2wOffset0G0
import Round2wOffset0G1
import Round2wOffset0G2
import Round2wOffset0G3
import Round2wOffsetDir0
import Round2wOffset1G0
import Round2wOffset1G1
import Round2wOffset1G2
import Round2wOffset1G3
import Round2wOffsetDir1
import Round2wOffset2G0
import Round2wOffset2G1
import Round2wOffset2G2
import Round2wOffset2G3
import Round2wOffsetDir2
import Round2wOffset3G0
import Round2wOffset3G1
import Round2wOffset3G2
import Round2wOffset3G3
import Round2wOffsetDir3
import Round2wFirstOffsets
import Round2wPhysical
#print axioms HopfSpec.VolumeFlow.WideCold.coords
#print axioms HopfSpec.VolumeFlow.WideCold.row_norm
#print axioms HopfSpec.VolumeFlow.WideCold.row_diff
#print axioms HopfSpec.VolumeFlow.WideCold.shift_bound
#print axioms HopfSpec.VolumeFlow.WideCold.jac_lip
#print axioms HopfSpec.VolumeFlow.Warm.chemRate_hasDerivAt
#print axioms HopfSpec.VolumeFlow.Warm.chemRate_bound
#print axioms HopfSpec.VolumeFlow.Warm.chemSlope_bound
#print axioms HopfSpec.VolumeFlow.Warm.chemRate_lip
#print axioms HopfSpec.VolumeFlow.Warm.chemSlope_lip
#print axioms HopfSpec.VolumeFlow.Warm.source_smooth
#print axioms HopfSpec.VolumeFlow.Warm.chem_smooth
#print axioms HopfSpec.VolumeFlow.Warm.smooth
#print axioms HopfSpec.VolumeFlow.Warm.in_window
#print axioms HopfSpec.VolumeFlow.Warm.conjugate
#print axioms HopfSpec.VolumeFlow.Warm.encoded_state
#print axioms HopfSpec.VolumeFlow.Warm.encoded_tangent
#print axioms HopfSpec.VolumeFlow.Warm.source_jac
#print axioms HopfSpec.VolumeFlow.Warm.source_deriv_bound
#print axioms HopfSpec.VolumeFlow.Warm.source_deriv_diff
#print axioms HopfSpec.VolumeFlow.Warm.chem_jac
#print axioms HopfSpec.VolumeFlow.Warm.chem_deriv_bound
#print axioms HopfSpec.VolumeFlow.Warm.chem_deriv_diff
#print axioms HopfSpec.VolumeFlow.Warm.shifted_bound
#print axioms HopfSpec.VolumeFlow.Warm.jacobian_diff
#print axioms HopfSpec.VolumeFlow.shifted_growth
#print axioms HopfSpec.VolumeFlow.two_flow_tangent
#print axioms HopfSpec.VolumeFlow.Warm.endpoint_axis_lipschitz
#print axioms HopfSpec.VolumeFlow.Warm.threshold_axis_lip
#print axioms HopfSpec.HotPoly.first_radius
#print axioms HopfSpec.HotPoly.first_secant_of_certificate
#print axioms HopfSpec.MixedReport.FourGain.closed_second_entries_sharp
#print axioms HopfSpec.MixedReport.FourGain.closed_second_entries
#print axioms HopfSpec.MixedReport.FourGain.first_entries_of_offsets_sharp
#print axioms HopfSpec.MixedReport.FourGain.first_entries_of_offsets
#print axioms HopfSpec.MixedReport.FourGain.four_jacobians_of_offsets
#print axioms HopfSpec.MixedReport.FourGain.variation_of_offsets
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p00_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p00_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p01_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p01_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p02_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p02_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p03_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p03_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p04_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p04_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p05_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p05_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p06_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p06_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p07_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p07_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p08_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p08_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p09_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p09_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p10_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p10_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p11_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p11_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p12_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p12_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p13_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p13_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p14_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p14_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p15_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o0p15_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.exit_tight0
#print axioms HopfSpec.HotPoly.FirstOffsets.certificate0
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p00_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p00_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p01_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p01_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p02_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p02_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p03_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p03_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p04_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p04_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p05_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p05_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p06_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p06_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p07_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p07_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p08_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p08_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p09_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p09_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p10_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p10_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p11_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p11_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p12_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p12_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p13_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p13_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p14_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p14_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p15_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o1p15_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.exit_tight1
#print axioms HopfSpec.HotPoly.FirstOffsets.certificate1
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p00_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p00_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p01_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p01_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p02_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p02_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p03_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p03_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p04_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p04_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p05_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p05_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p06_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p06_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p07_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p07_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p08_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p08_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p09_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p09_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p10_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p10_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p11_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p11_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p12_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p12_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p13_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p13_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p14_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p14_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p15_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o2p15_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.exit_tight2
#print axioms HopfSpec.HotPoly.FirstOffsets.certificate2
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p00_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p00_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p01_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p01_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p02_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p02_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p03_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p03_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p04_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p04_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p05_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p05_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p06_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p06_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p07_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p07_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p08_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p08_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p09_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p09_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p10_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p10_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p11_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p11_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p12_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p12_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p13_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p13_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p14_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p14_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p15_data
#print axioms HopfSpec.HotPoly.FirstOffsets.o3p15_activation
#print axioms HopfSpec.HotPoly.FirstOffsets.exit_tight3
#print axioms HopfSpec.HotPoly.FirstOffsets.certificate3
#print axioms HopfSpec.HotPoly.FirstOffsets.certificate
#print axioms HopfSpec.HotPoly.FirstOffsets.exit_tight
#print axioms HopfSpec.MixedReport.FourGain.four_jacobians
#print axioms HopfSpec.MixedReport.FourGain.variation_rows
#print axioms HopfSpec.MixedReport.FourGain.orbit_from_queues
#print axioms HopfSpec.MixedReport.FourGain.orbit_from_relaxed_rows
