import HopfSpec.Checks
import HopfSpec.BenchmarkCalibration
import HopfSpec.BenchmarkBounds
import HopfSpec.ProfileFlow
import HopfSpec.BurntTail
import HopfSpec.BurntTraceDerivative
import HopfSpec.BurntTraceTangent
import HopfSpec.PhaseCrossing
import HopfSpec.ShootingCertificate
import HopfSpec.TailBlock
import HopfSpec.FirstBlock
import HopfSpec.FirstJoin
import HopfSpec.MultiJoin
import HopfSpec.DownstreamMatching
import HopfSpec.ColdReverseStep
import HopfSpec.ColdMeshProfile
import HopfSpec.IgnitionPassage
import HopfSpec.PhaseTubePassage
import HopfSpec.PhaseSensitivity
import HopfSpec.TraceStep
import HopfSpec.FreshPhysical
import HopfSpec.ODEMeshExample
import Lean.Util.CollectAxioms

#check HopfSpec.ForFamilyWithBounds
#check HopfSpec.FinalStatement
#check HopfSpec.ClosedRealization
#check HopfSpec.Refutation
#check HopfSpec.closedRefutation_iff
#check HopfSpec.energyEquations_iff
#check HopfSpec.translatedSolution
#check HopfSpec.weakStep_iff_tests_all_orders
#print axioms HopfSpec.FinalStatement
#check HopfSpec.strongBranch_root
#check HopfSpec.strongBranch_jump
#check HopfSpec.halfLength_iff
#check HopfSpec.rate_smooth
#check HopfSpec.benchmark_iff_after_calibration
#print axioms HopfSpec.strongBranch_jump
#print axioms HopfSpec.benchmark_rate_unique
#print axioms HopfSpec.rate_smooth
#check HopfSpec.productCheck_sound
#check HopfSpec.complexProductCheck_sound
#check HopfSpec.rowErrorCheck_sound
#check HopfSpec.taylorCheck_sound
#check HopfSpec.expCheck_sound
#print axioms HopfSpec.burntIgnition_certified
#print axioms HopfSpec.certificate_examples
#check HopfSpec.tubeLipschitz_of_jacobian
#check HopfSpec.defectBound_of_derivative
#check HopfSpec.certifiedStep_exists
#check HopfSpec.certifiedMesh_exists
#check HopfSpec.profileField_stationary
#check HopfSpec.profileField_stationary_of_enclosure
#check HopfSpec.profileEnergy_preprint_difference
#print axioms HopfSpec.profileEnergy_preprint_lt
#check HopfSpec.profileJet_mesh_with_directions
#print axioms HopfSpec.certifiedMesh_exists
#print axioms HopfSpec.profileField_stationary
#print axioms HopfSpec.profileJet_mesh_with_directions
#print axioms HopfSpec.twoStep_IVP_example
#print axioms HopfSpec.stepCheck_edge_examples
#check HopfSpec.profile_end_equilibria
#check HopfSpec.burntJacobian_derivative
#check HopfSpec.burnt_spatial_roots
#check HopfSpec.fresh_stable_set_iff
#check HopfSpec.fresh_stable_tail
#print axioms HopfSpec.burnt_spatial_roots
#print axioms HopfSpec.fresh_stable_set_iff
#print axioms HopfSpec.fresh_physical_tail
#check HopfSpec.perronScalar_unique
#check HopfSpec.SaddleBlocks.conjugacy
#check HopfSpec.burnt_tail_chart
#print axioms HopfSpec.modal_negative_tail
#print axioms HopfSpec.modal_tail_comparison
#print axioms HopfSpec.burnt_tail_chart
#print axioms HopfSpec.burnt_trapped_eq_of_projection
#check HopfSpec.burnt_tail_graph
#print axioms HopfSpec.burnt_tail_graph
#print axioms HopfSpec.calibrated_rate_bounds
#print axioms HopfSpec.burnt_remainder_lipschitz
#print axioms HopfSpec.burnt_residual_certificate
#check HopfSpec.burnt_uniform_graph
#check HopfSpec.burnt_uniform_cutoff
#print axioms HopfSpec.burnt_uniform_cutoff
#check HopfSpec.burnt_trace_derivative_ae
#print axioms HopfSpec.burnt_trace_derivative_ae
#check HopfSpec.burnt_residual_derivatives
#print axioms HopfSpec.burnt_residual_derivatives
#check HopfSpec.four_point_estimate
#print axioms HopfSpec.perron_defect_bound
#print axioms HopfSpec.trace_regularity_of_increments
#check HopfSpec.burnt_trace_increments
#print axioms HopfSpec.burnt_trace_increments
#check HopfSpec.burnt_trace_tangent
#print axioms HopfSpec.burnt_trace_tangent
#check HopfSpec.phase_box_field
#print axioms HopfSpec.phase_box_field
#check HopfSpec.phase_entry_crossing
#print axioms HopfSpec.phase_entry_crossing
#check HopfSpec.base_entry_exact_crossing
#print axioms HopfSpec.base_entry_exact_crossing
#check HopfSpec.base_entry_physical_crossing
#print axioms HopfSpec.base_entry_physical_crossing
#check HopfSpec.finite_phase_matching_iff
#print axioms HopfSpec.finite_phase_matching_iff
#check HopfSpec.shooting_certificate
#print axioms HopfSpec.shooting_certificate
#check HopfSpec.shooting_transverse_split
#print axioms HopfSpec.shooting_transverse_split
#check HopfSpec.base_phase_match
#print axioms HopfSpec.base_phase_match
#check HopfSpec.base_wave_of_shooting_bounds
#print axioms HopfSpec.base_wave_of_shooting_bounds
#check HopfSpec.burnt_path_increments
#print axioms HopfSpec.burnt_path_increments
#check HopfSpec.linearTail_deriv
#print axioms HopfSpec.linearTail_deriv
#print axioms HopfSpec.linearTail_bounded
#print axioms HopfSpec.tail_nonlinear_lip
#print axioms HopfSpec.tail_pair_linear_error
#check HopfSpec.tail_linearization
#print axioms HopfSpec.tail_linearization
#check HopfSpec.base_tail_block
#print axioms HopfSpec.roundedBlockProjection_mem
#print axioms HopfSpec.base_tail_block
#check HopfSpec.base_cutoff_species
#print axioms HopfSpec.base_cutoff_species
#check HopfSpec.block_matching_iff
#print axioms HopfSpec.block_matching_iff
#print axioms HopfSpec.unit_flow
#print axioms HopfSpec.unit_linear_flow
#print axioms HopfSpec.unit_flow_differential
#print axioms HopfSpec.base_rate_upper
#print axioms HopfSpec.baseMatrix_bound
#print axioms HopfSpec.firstBlock_remainder
#print axioms HopfSpec.firstBlockReference_deriv
#check HopfSpec.base_first_forward_block
#print axioms HopfSpec.base_first_forward_block
#print axioms HopfSpec.firstBlock_species
#check HopfSpec.base_first_block_spread
#print axioms HopfSpec.base_first_block_spread

#check HopfSpec.node_center_rounding
#print axioms HopfSpec.node_center_rounding
#check HopfSpec.baseField_derivatives_on
#print axioms HopfSpec.baseField_derivatives_on
#check HopfSpec.hot_block_species
#print axioms HopfSpec.hot_block_species
#check HopfSpec.signed_node_flows
#print axioms HopfSpec.signed_node_flows
#check HopfSpec.node_back_separation
#print axioms HopfSpec.node_back_separation
#check HopfSpec.node_back_jacobian_lower
#print axioms HopfSpec.node_back_jacobian_lower
#check HopfSpec.node_round_trip
#print axioms HopfSpec.node_round_trip
#check HopfSpec.base_first_join_data
#print axioms HopfSpec.base_first_join_data
#check HopfSpec.first_join_derivative
#print axioms HopfSpec.first_join_derivative
#check HopfSpec.first_join_right_inverse
#print axioms HopfSpec.first_join_right_inverse
#check HopfSpec.first_join_root_spec
#print axioms HopfSpec.first_join_root_spec
#check HopfSpec.first_join_unique
#print axioms HopfSpec.first_join_unique
#check HopfSpec.first_join_root_derivative
#print axioms HopfSpec.first_join_root_derivative
#check HopfSpec.first_join_gluing
#print axioms HopfSpec.first_join_gluing
#check HopfSpec.first_join_tangent
#print axioms HopfSpec.first_join_tangent
#check HopfSpec.first_join_species
#print axioms HopfSpec.first_join_species

#check HopfSpec.archived_arc_right_rounding
#print axioms HopfSpec.archived_arc_right_rounding
#check HopfSpec.archived_arc_covers
#print axioms HopfSpec.archived_arc_covers
#check HopfSpec.archived_arc_chord_error
#print axioms HopfSpec.archived_arc_chord_error
#check HopfSpec.arc_chord_constants
#print axioms HopfSpec.arc_chord_constants
#check HopfSpec.shifted_matrix_bound
#print axioms HopfSpec.shifted_matrix_bound
#check HopfSpec.node_forward_comparison
#print axioms HopfSpec.node_forward_comparison
#check HopfSpec.arc_gain
#print axioms HopfSpec.arc_gain
#check HopfSpec.arc_forward_lip
#print axioms HopfSpec.arc_forward_lip
#check HopfSpec.arc_backward_separation
#print axioms HopfSpec.arc_backward_separation
#check HopfSpec.matched_nodes_size
#print axioms HopfSpec.matched_nodes_size
#check HopfSpec.multi_join_eliminate
#print axioms HopfSpec.multi_join_eliminate
#check HopfSpec.multi_join_unique
#print axioms HopfSpec.multi_join_unique
#check HopfSpec.multi_join_error
#print axioms HopfSpec.multi_join_error
#check HopfSpec.multi_join_tangent
#print axioms HopfSpec.multi_join_tangent
#check HopfSpec.multi_join_candidate_error
#print axioms HopfSpec.multi_join_candidate_error
#check HopfSpec.multi_join_gluing
#print axioms HopfSpec.multi_join_gluing
#check HopfSpec.multi_join_jacobian
#print axioms HopfSpec.multi_join_jacobian
#check HopfSpec.multi_join_block_solve
#print axioms HopfSpec.multi_join_block_solve
#check HopfSpec.multi_join_center_defect
#print axioms HopfSpec.multi_join_center_defect
#check HopfSpec.multi_join_species
#print axioms HopfSpec.multi_join_species

#check HopfSpec.base_first_forward_block_with_cutoff
#print axioms HopfSpec.base_first_forward_block_with_cutoff
#check HopfSpec.base_mode_separation
#print axioms HopfSpec.base_mode_separation
#check HopfSpec.fast_coefficients
#print axioms HopfSpec.fast_coefficients
#check HopfSpec.fast_amplitude_linear
#print axioms HopfSpec.fast_amplitude_linear
#check HopfSpec.fast_cutoff_error
#print axioms HopfSpec.fast_cutoff_error
#check HopfSpec.modal_predictor_ode
#print axioms HopfSpec.modal_predictor_ode
#check HopfSpec.modal_predictor_bound
#print axioms HopfSpec.modal_predictor_bound
#check HopfSpec.fast_physical_linear
#print axioms HopfSpec.fast_physical_linear
#check HopfSpec.fast_physical_bound
#print axioms HopfSpec.fast_physical_bound
#check HopfSpec.field_quadratic_at
#print axioms HopfSpec.field_quadratic_at
#check HopfSpec.node_backward_growth
#print axioms HopfSpec.node_backward_growth
#check HopfSpec.base_upstream_data
#print axioms HopfSpec.base_upstream_data
#check HopfSpec.upstream_predictor_error
#print axioms HopfSpec.upstream_predictor_error
#check HopfSpec.upstream_residual_bound
#print axioms HopfSpec.upstream_residual_bound
#check HopfSpec.upstream_reentry
#print axioms HopfSpec.upstream_reentry
#check HopfSpec.fast_step_error
#print axioms HopfSpec.fast_step_error
#check HopfSpec.actual_fast_nodes
#print axioms HopfSpec.actual_fast_nodes
#check HopfSpec.upstream_continuation
#print axioms HopfSpec.upstream_continuation
#check HopfSpec.continued_species
#print axioms HopfSpec.continued_species
#check HopfSpec.base_upstream_certificate
#print axioms HopfSpec.base_upstream_certificate
#check HopfSpec.fast_rate_lower
#print axioms HopfSpec.fast_rate_lower
#check HopfSpec.weighted_gas_bound
#print axioms HopfSpec.weighted_gas_bound
#check HopfSpec.fast_tube_jacobian
#print axioms HopfSpec.fast_tube_jacobian
#check HopfSpec.fast_tube_shift
#print axioms HopfSpec.fast_tube_shift
#check HopfSpec.fast_tangent_step
#print axioms HopfSpec.fast_tangent_step
#check HopfSpec.fast_fiber_box
#print axioms HopfSpec.fast_fiber_box
#check HopfSpec.fast_gain_lower
#print axioms HopfSpec.fast_gain_lower
#check HopfSpec.fast_section_derivative
#print axioms HopfSpec.fast_section_derivative
#check HopfSpec.fast_section_chord
#print axioms HopfSpec.fast_section_chord
#check HopfSpec.fast_section_range
#print axioms HopfSpec.fast_section_range
#check HopfSpec.fast_section_half_width
#print axioms HopfSpec.fast_section_half_width
#check HopfSpec.fast_target_preimage
#print axioms HopfSpec.fast_target_preimage
#check HopfSpec.base_fast_section_certificate
#print axioms HopfSpec.base_fast_section_certificate
#check HopfSpec.weighted_fast_linear
#print axioms HopfSpec.weighted_fast_linear
#check HopfSpec.base_fast_rate_entry
#print axioms HopfSpec.base_fast_rate_entry
#check HopfSpec.fast_slow_coefficient
#print axioms HopfSpec.fast_slow_coefficient
#check HopfSpec.weighted_cutoff_size
#print axioms HopfSpec.weighted_cutoff_size
#check HopfSpec.four_unit_weighted_growth
#print axioms HopfSpec.four_unit_weighted_growth
#check HopfSpec.four_unit_fast_drift
#print axioms HopfSpec.four_unit_fast_drift
#check HopfSpec.section_fast_input_error
#print axioms HopfSpec.section_fast_input_error
#check HopfSpec.normalized_section_center
#print axioms HopfSpec.normalized_section_center
#check HopfSpec.section_center_enclosure
#print axioms HopfSpec.section_center_enclosure
#check HopfSpec.normalized_center_oscillation
#print axioms HopfSpec.normalized_center_oscillation
#check HopfSpec.common_fast_targets
#print axioms HopfSpec.common_fast_targets
#check HopfSpec.section_archive_data
#print axioms HopfSpec.section_archive_data
#check HopfSpec.section_archive_size
#print axioms HopfSpec.section_archive_size
#check HopfSpec.common_downstream_projection
#print axioms HopfSpec.common_downstream_projection
#check HopfSpec.common_archived_projection
#print axioms HopfSpec.common_archived_projection
#check HopfSpec.base_common_section_realization
#print axioms HopfSpec.base_common_section_realization
#check HopfSpec.base_fuel_vector_bound
#print axioms HopfSpec.base_fuel_vector_bound
#check HopfSpec.section_state_tangent
#print axioms HopfSpec.section_state_tangent
#check HopfSpec.first_reference_eq_predictor
#print axioms HopfSpec.first_reference_eq_predictor
#check HopfSpec.slow_section_derivative
#print axioms HopfSpec.slow_section_derivative
#check HopfSpec.slow_section_chord
#print axioms HopfSpec.slow_section_chord
#check HopfSpec.selected_fast_spec
#print axioms HopfSpec.selected_fast_spec
#check HopfSpec.selected_fast_eq_iff
#print axioms HopfSpec.selected_fast_eq_iff
#check HopfSpec.selected_fast_stability
#print axioms HopfSpec.selected_fast_stability
#check HopfSpec.selected_fast_lipschitz
#print axioms HopfSpec.selected_fast_lipschitz
#check HopfSpec.selected_fast_target_chord
#print axioms HopfSpec.selected_fast_target_chord
#check HopfSpec.section_coordinates_eq_iff
#print axioms HopfSpec.section_coordinates_eq_iff
#check HopfSpec.selected_state_continuous
#print axioms HopfSpec.selected_state_continuous
#check HopfSpec.selected_transverse_continuous
#print axioms HopfSpec.selected_transverse_continuous
#check HopfSpec.reduced_section_match_iff
#print axioms HopfSpec.reduced_section_match_iff
#check HopfSpec.full_section_match_exists_iff
#print axioms HopfSpec.full_section_match_exists_iff
#check HopfSpec.selected_state_realization
#print axioms HopfSpec.selected_state_realization
#check HopfSpec.inverse_entry_linear_apply
#print axioms HopfSpec.inverse_entry_linear_apply
#check HopfSpec.selected_partial_bounds
#print axioms HopfSpec.selected_partial_bounds
#check HopfSpec.selected_entry_derivative
#print axioms HopfSpec.selected_entry_derivative
#check HopfSpec.selected_state_derivative
#print axioms HopfSpec.selected_state_derivative
#check HopfSpec.selected_tangent_projection
#print axioms HopfSpec.selected_tangent_projection
#check HopfSpec.cold_slice_eq_iff
#print axioms HopfSpec.cold_slice_eq_iff
#check HopfSpec.cold_slice_unique_labels
#print axioms HopfSpec.cold_slice_unique_labels
#check HopfSpec.cold_slice_flux_rate
#print axioms HopfSpec.cold_slice_flux_rate
#check HopfSpec.cold_slice_flux_decay
#print axioms HopfSpec.cold_slice_flux_decay
#check HopfSpec.cold_slice_return
#print axioms HopfSpec.cold_slice_return
#check HopfSpec.cold_slice_realization
#print axioms HopfSpec.cold_slice_realization
#check HopfSpec.cold_slice_disk_tails
#print axioms HopfSpec.cold_slice_disk_tails
#check HopfSpec.downstream_phase_unique
#print axioms HopfSpec.downstream_phase_unique
#check HopfSpec.downstream_phase_spec
#print axioms HopfSpec.downstream_phase_spec
#check HopfSpec.phase_orbit_solves
#print axioms HopfSpec.phase_orbit_solves
#check HopfSpec.cold_interval_balance
#print axioms HopfSpec.cold_interval_balance
#check HopfSpec.phase_orbit_cold_plane
#print axioms HopfSpec.phase_orbit_cold_plane
#check HopfSpec.downstream_phase_error
#print axioms HopfSpec.downstream_phase_error
#check HopfSpec.downstream_arc_unique
#print axioms HopfSpec.downstream_arc_unique
#check HopfSpec.downstream_residual_zero_iff
#print axioms HopfSpec.downstream_residual_zero_iff
#check HopfSpec.fixed_clock_matching_iff
#print axioms HopfSpec.fixed_clock_matching_iff
#check HopfSpec.downstream_trace_time
#print axioms HopfSpec.downstream_trace_time
#check HopfSpec.downstream_family_zero_iff
#print axioms HopfSpec.downstream_family_zero_iff
#check HopfSpec.family_residual_continuous
#print axioms HopfSpec.family_residual_continuous
#print HopfSpec.reverseColdCenter
#print HopfSpec.reverseColdWidth
#print HopfSpec.reverseColdFlux
#print HopfSpec.reverseColdTime
#print HopfSpec.ReverseEndBox
#print HopfSpec.ReverseColdCertificate
#check HopfSpec.reverse_box_interior
#print axioms HopfSpec.reverse_box_interior
#check HopfSpec.reverse_box_bounds
#print axioms HopfSpec.reverse_box_bounds
#check HopfSpec.reverse_input_small
#print axioms HopfSpec.reverse_input_small
#check HopfSpec.reverse_linear_apply
#print axioms HopfSpec.reverse_linear_apply
#check HopfSpec.reverse_linear_bound
#print axioms HopfSpec.reverse_linear_bound
#check HopfSpec.reverse_field_split
#print axioms HopfSpec.reverse_field_split
#check HopfSpec.reverse_remainder_bound
#print axioms HopfSpec.reverse_remainder_bound
#check HopfSpec.reverse_cold_run
#print axioms HopfSpec.reverse_cold_run
#check HopfSpec.reverse_coefficient_bound
#print axioms HopfSpec.reverse_coefficient_bound
#check HopfSpec.reverse_polynomial_deriv
#print axioms HopfSpec.reverse_polynomial_deriv
#check HopfSpec.reverse_taylor_enclosure
#print axioms HopfSpec.reverse_taylor_enclosure
#check HopfSpec.reverse_polynomial_mono
#print axioms HopfSpec.reverse_polynomial_mono
#check HopfSpec.reverse_endpoint_box
#print axioms HopfSpec.reverse_endpoint_box
#check HopfSpec.reverse_chart_dist_le
#print axioms HopfSpec.reverse_chart_dist_le
#check HopfSpec.reverse_cold_certificate
#print axioms HopfSpec.reverse_cold_certificate
#check HopfSpec.cold_first_reverse_family
#print axioms HopfSpec.cold_first_reverse_family
#check HopfSpec.reverse_flux_crossing
#print axioms HopfSpec.reverse_flux_crossing

#print HopfSpec.ColdMeshExtension
#print HopfSpec.coldMeshRadius
#check HopfSpec.reverse_cold_lipschitz
#print axioms HopfSpec.reverse_cold_lipschitz
#check HopfSpec.reverse_polynomial_move
#print axioms HopfSpec.reverse_polynomial_move
#check HopfSpec.reverse_degree_six_defect
#print axioms HopfSpec.reverse_degree_six_defect
#check HopfSpec.cold_mesh_step_data
#print axioms HopfSpec.cold_mesh_step_data
#check HopfSpec.cold_mesh_radius_bound
#print axioms HopfSpec.cold_mesh_radius_bound
#check HopfSpec.cold_mesh_batch
#print axioms HopfSpec.cold_mesh_batch
#check HopfSpec.cold_mesh_predictor_bound
#print axioms HopfSpec.cold_mesh_predictor_bound
#check HopfSpec.cold_mesh_cover
#print axioms HopfSpec.cold_mesh_cover
#check HopfSpec.cold_mesh_extend_profile
#print axioms HopfSpec.cold_mesh_extend_profile
#check HopfSpec.cold_mesh_extended_family
#print axioms HopfSpec.cold_mesh_extended_family
#check HopfSpec.cold_mesh_endpoint_box
#print axioms HopfSpec.cold_mesh_endpoint_box
#check HopfSpec.ig_scale_deriv
#print axioms HopfSpec.ig_scale_deriv
#check HopfSpec.ig_unscale
#print axioms HopfSpec.ig_unscale
#check HopfSpec.ig_slope_sound
#print axioms HopfSpec.ig_slope_sound
#check HopfSpec.ig_step
#print axioms HopfSpec.ig_step
#check HopfSpec.ig_auxiliary_path
#print axioms HopfSpec.ig_auxiliary_path
#check HopfSpec.ig_initial_mem
#print axioms HopfSpec.ig_initial_mem
#check HopfSpec.ignition_all_smooth
#print axioms HopfSpec.ignition_all_smooth
#check HopfSpec.ig_profile_smooth
#print axioms HopfSpec.ig_profile_smooth
#check HopfSpec.ig_hot_departure
#print axioms HopfSpec.ig_hot_departure
#check HopfSpec.ig_passage_from_endpoint
#print axioms HopfSpec.ig_passage_from_endpoint
#check HopfSpec.ig_physical_extension
#print axioms HopfSpec.ig_physical_extension
#check HopfSpec.ig_cutoff_window
#print axioms HopfSpec.ig_cutoff_window
#check HopfSpec.ig_label_passage
#print axioms HopfSpec.ig_label_passage

#check HopfSpec.PhaseTube.val_deriv
#print axioms HopfSpec.PhaseTube.val_deriv
#check HopfSpec.PhaseTube.path_deriv
#print axioms HopfSpec.PhaseTube.path_deriv
#check HopfSpec.PhaseTube.residual_identity
#print axioms HopfSpec.PhaseTube.residual_identity
#check HopfSpec.PhaseTube.chart_deriv
#print axioms HopfSpec.PhaseTube.chart_deriv
#check HopfSpec.PhaseTube.core_difference
#print axioms HopfSpec.PhaseTube.core_difference
#check HopfSpec.PhaseTube.defect_bound
#print axioms HopfSpec.PhaseTube.defect_bound
#check HopfSpec.PhaseTube.budget_field
#print axioms HopfSpec.PhaseTube.budget_field
#check HopfSpec.PhaseTube.exact_step
#print axioms HopfSpec.PhaseTube.exact_step
#check HopfSpec.PhaseTube.table_checked
#print axioms HopfSpec.PhaseTube.table_checked
#check HopfSpec.PhaseTube.mesh_run
#print axioms HopfSpec.PhaseTube.mesh_run
#check HopfSpec.PhaseTube.selected_interior
#print axioms HopfSpec.PhaseTube.selected_interior
#check HopfSpec.PhaseTube.selected_subset
#print axioms HopfSpec.PhaseTube.selected_subset
#check HopfSpec.PhaseTube.mesh_from_label
#print axioms HopfSpec.PhaseTube.mesh_from_label
#check HopfSpec.PhaseTube.physical_segment
#print axioms HopfSpec.PhaseTube.physical_segment
#check HopfSpec.PhaseTube.phase_extension
#print axioms HopfSpec.PhaseTube.phase_extension
#check HopfSpec.PhaseTube.label_phase
#print axioms HopfSpec.PhaseTube.label_phase
#check HopfSpec.unit_linear_flow_bound
#print axioms HopfSpec.unit_linear_flow_bound
#check HopfSpec.quadratic_remainder_on
#print axioms HopfSpec.quadratic_remainder_on
#check HopfSpec.PhaseTube.bounded_physical_segment
#print axioms HopfSpec.PhaseTube.bounded_physical_segment
#check HopfSpec.PhaseTube.departure_box
#print axioms HopfSpec.PhaseTube.departure_box
#check HopfSpec.PhaseTube.continued_segment
#print axioms HopfSpec.PhaseTube.continued_segment
#check HopfSpec.PhaseTube.orbit_spec
#print axioms HopfSpec.PhaseTube.orbit_spec
#check HopfSpec.PhaseTube.inlet_sub
#print axioms HopfSpec.PhaseTube.inlet_sub
#check HopfSpec.PhaseTube.inlet_bound
#print axioms HopfSpec.PhaseTube.inlet_bound
#check HopfSpec.PhaseTube.run_spec
#print axioms HopfSpec.PhaseTube.run_spec
#check HopfSpec.PhaseTube.uniform_constants
#print axioms HopfSpec.PhaseTube.uniform_constants
#check HopfSpec.PhaseTube.compare_labels
#print axioms HopfSpec.PhaseTube.compare_labels
#check HopfSpec.PhaseTube.derivative_of_quadratic
#print axioms HopfSpec.PhaseTube.derivative_of_quadratic
#check HopfSpec.PhaseTube.orbit_variations
#print axioms HopfSpec.PhaseTube.orbit_variations
#check HopfSpec.PhaseTube.phase_spec
#print axioms HopfSpec.PhaseTube.phase_spec
#check HopfSpec.PhaseTube.phase_lipschitz_bound
#print axioms HopfSpec.PhaseTube.phase_lipschitz_bound
#check HopfSpec.PhaseTube.projection_bounds
#print axioms HopfSpec.PhaseTube.projection_bounds
#check HopfSpec.PhaseTube.first_trace_box
#print axioms HopfSpec.PhaseTube.first_trace_box
#check HopfSpec.PhaseTube.marker_unique
#print axioms HopfSpec.PhaseTube.marker_unique
#check HopfSpec.PhaseTube.agrees_with_prior_segment
#print axioms HopfSpec.PhaseTube.agrees_with_prior_segment
#check HopfSpec.PhaseTube.hit_injective
#print axioms HopfSpec.PhaseTube.hit_injective
#check HopfSpec.PhaseTube.label_phase_differential
#print axioms HopfSpec.PhaseTube.label_phase_differential
#check HopfSpec.PhaseTube.entry_trace_mem
#print axioms HopfSpec.PhaseTube.entry_trace_mem
#check HopfSpec.PhaseTube.step_flow_differential
#print axioms HopfSpec.PhaseTube.step_flow_differential
#check HopfSpec.PhaseTube.step_state_enclosure
#print axioms HopfSpec.PhaseTube.step_state_enclosure
#check HopfSpec.PhaseTube.entry_trace_differential
#print axioms HopfSpec.PhaseTube.entry_trace_differential
#check HopfSpec.PhaseTube.step_node_box
#print axioms HopfSpec.PhaseTube.step_node_box
#check HopfSpec.PhaseTube.step_nodes_enclosed
#print axioms HopfSpec.PhaseTube.step_nodes_enclosed
#check HopfSpec.PhaseTube.step_nodes_orbit
#print axioms HopfSpec.PhaseTube.step_nodes_orbit
#check HopfSpec.PhaseTube.step_nodes_differential
#print axioms HopfSpec.PhaseTube.step_nodes_differential
#check HopfSpec.PhaseTube.three_step_physical_extension
#print axioms HopfSpec.PhaseTube.three_step_physical_extension
#check HopfSpec.PhaseTube.three_step_endpoint_columns
#print axioms HopfSpec.PhaseTube.three_step_endpoint_columns
#check HopfSpec.PhaseTube.ignition_lip_base
#print axioms HopfSpec.PhaseTube.ignition_lip_base
#check HopfSpec.PhaseTube.field_tube_bounds
#print axioms HopfSpec.PhaseTube.field_tube_bounds

open Lean in
run_cmd do
  let env ← getEnv
  let mut state : CollectAxioms.State := {}
  let mut count := 0
  for mod in env.header.moduleNames, data in env.header.moduleData do
    if mod.toString.startsWith "HopfSpec." then
      for item in data.constants do
        -- Include the public mathematical declarations and the input structures'
        -- projections. The transitive closure itself has no name filter.
        if #[`HopfSpec, `HopfSpec.SpectralData, `HopfSpec.Branch,
             `HopfSpec.StepBudget, `HopfSpec.StepData, `HopfSpec.SaddleBlocks,
             `HopfSpec.BurntBlockBounds, `HopfSpec.NodeFlow,
             `HopfSpec.FirstJoinData, `HopfSpec.ArcCubic,
             `HopfSpec.ColdPhaseArc, `HopfSpec.PhaseTube, `HopfSpec.PhaseTube.Row].contains item.name.getPrefix then
          count := count + 1
          state := (((CollectAxioms.collect item.name).run env).run state).2
  unless count > 0 do throwError "No project declarations found"
  let allowed := #[`propext, `Classical.choice, `Quot.sound]
  for ax in state.axioms do
    unless allowed.contains ax do throwError "Unexpected transitive axiom: {ax}"
  match env.find? `HopfSpec.FinalStatement with
  | some (.defnInfo _) => pure ()
  | _ => throwError "Expected a defined proposition"
  logInfo m!"Checked {count} named project declarations. Transitive axioms: {state.axioms}."
