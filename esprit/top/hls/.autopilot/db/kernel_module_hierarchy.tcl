set ModuleHierarchy {[{
"Name" : "top","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "welford_covariance_U0","ID" : "1","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_welford_covariance_Pipeline_1_fu_220","ID" : "2","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "3","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_Pipeline_2_fu_226","ID" : "4","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "5","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_Pipeline_4_fu_239","ID" : "6","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "7","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_Pipeline_5_fu_245","ID" : "8","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "9","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_Pipeline_output_row_output_col_fu_259","ID" : "10","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "output_row_output_col","ID" : "11","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "Loop 1","ID" : "12","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_welford_covariance_Pipeline_3_fu_232","ID" : "13","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "Loop 1","ID" : "14","Type" : "pipeline"},]},]},
		{"Name" : "accumulate_variance","ID" : "15","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_welford_covariance_Pipeline_read_data_vector_fu_251","ID" : "16","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "read_data_vector","ID" : "17","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_Pipeline_calc_mean_next_fu_267","ID" : "18","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "calc_mean_next","ID" : "19","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_Pipeline_update_variance_row_update_variance_col_fu_278","ID" : "20","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "update_variance_row_update_variance_col","ID" : "21","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_Pipeline_update_mean_fu_290","ID" : "22","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "update_mean","ID" : "23","Type" : "pipeline"},]},]},]},
	{"Name" : "qr_iteration_U0","ID" : "24","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_qr_iteration_Pipeline_VITIS_LOOP_71_1_VITIS_LOOP_72_2_fu_72","ID" : "25","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_71_1_VITIS_LOOP_72_2","ID" : "26","Type" : "pipeline"},]},
		{"Name" : "grp_qr_iteration_Pipeline_VITIS_LOOP_89_5_VITIS_LOOP_90_6_fu_93","ID" : "27","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_89_5_VITIS_LOOP_90_6","ID" : "28","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "iteration_loop","ID" : "29","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_qr_single_iteration_fu_79","ID" : "30","Type" : "dataflow",
				"SubInsts" : [
				{"Name" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_U0","ID" : "31","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_float_x_complex_float_s_fu_26","ID" : "32","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "row_copy","ID" : "33","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232","ID" : "34","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_copy_q_i","ID" : "35","Type" : "pipeline"},]},]},
						{"Name" : "px","ID" : "36","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245","ID" : "37","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "calc_rotations","ID" : "38","Type" : "pipeline"},]},],
						"SubLoops" : [
						{"Name" : "rotate","ID" : "39","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268","ID" : "40","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "update_r","ID" : "41","Type" : "pipeline"},]},]},]},
						{"Name" : "row_assign_loop","ID" : "42","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_Pipeline_col_assign_loop_fu_290","ID" : "43","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_assign_loop","ID" : "44","Type" : "pipeline"},]},]},]},]},
				{"Name" : "matrixMultiply_U0","ID" : "45","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100","ID" : "46","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "47","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122","ID" : "48","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "49","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiplyAddTree_fu_136","ID" : "50","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "a_row_loop_b_col_loop","ID" : "51","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158","ID" : "52","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "53","Type" : "pipeline"},]},]},]},
		{"Name" : "grp_qr_iteration_Pipeline_VITIS_LOOP_81_3_VITIS_LOOP_82_4_fu_100","ID" : "54","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_81_3_VITIS_LOOP_82_4","ID" : "55","Type" : "pipeline"},]},]},]},]
}]}