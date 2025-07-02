set ModuleHierarchy {[{
"Name" : "top","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "welford_covariance_4_U0","ID" : "1","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360","ID" : "2","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "output_row_output_col","ID" : "3","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "accumulate_variance","ID" : "4","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_338","ID" : "5","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "read_data_vector","ID" : "6","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398","ID" : "7","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "calc_mean_next","ID" : "8","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435","ID" : "9","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "update_variance_row_update_variance_col","ID" : "10","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_update_mean_fu_495","ID" : "11","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "update_mean","ID" : "12","Type" : "pipeline"},]},]},]},
	{"Name" : "qr_iteration_4_U0","ID" : "13","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_88","ID" : "14","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_173_1_VITIS_LOOP_174_2","ID" : "15","Type" : "pipeline"},]},
		{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_93","ID" : "16","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_184_3_VITIS_LOOP_185_4","ID" : "17","Type" : "pipeline"},]},
		{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_203_7_VITIS_LOOP_204_8_fu_116","ID" : "18","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_203_7_VITIS_LOOP_204_8","ID" : "19","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "iteration_loop","ID" : "20","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_qr_single_iteration_4_s_fu_100","ID" : "21","Type" : "dataflow",
				"SubInsts" : [
				{"Name" : "qrf_false_4_4_x_complex_float_x_complex_float_my_qrf_traits_4_U0","ID" : "22","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_qrf_alt_false_4_4_my_qrf_traits_4_x_complex_float_x_complex_float_s_fu_26","ID" : "23","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "row_copy","ID" : "24","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232","ID" : "25","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_copy_q_i","ID" : "26","Type" : "pipeline"},]},]},
						{"Name" : "px","ID" : "27","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_Pipeline_calc_rotations_fu_245","ID" : "28","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "calc_rotations","ID" : "29","Type" : "pipeline"},]},],
						"SubLoops" : [
						{"Name" : "rotate","ID" : "30","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qrf_traits_x_complex_x_complex_Pipeline_update_q_fu_268","ID" : "31","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "update_r","ID" : "32","Type" : "pipeline"},]},]},]},
						{"Name" : "row_assign_loop","ID" : "33","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_Pipeline_col_assign_loop_fu_290","ID" : "34","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_assign_loop","ID" : "35","Type" : "pipeline"},]},]},]},]},
				{"Name" : "copy_matrxStrm_4_U0","ID" : "36","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_109_1_VITIS_LOOP_110_2","ID" : "37","Type" : "pipeline"},]},
				{"Name" : "matrixMultiply_U0","ID" : "38","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100","ID" : "39","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "40","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122","ID" : "41","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "42","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiplyAddTree_fu_136","ID" : "43","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "a_row_loop_b_col_loop","ID" : "44","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158","ID" : "45","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "46","Type" : "pipeline"},]},]},
				{"Name" : "matrixMultiply_1_U0","ID" : "47","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100","ID" : "48","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "49","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122","ID" : "50","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "51","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiplyAddTree_fu_136","ID" : "52","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "a_row_loop_b_col_loop","ID" : "53","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158","ID" : "54","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "55","Type" : "pipeline"},]},]},]},
		{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_194_5_VITIS_LOOP_195_6_fu_126","ID" : "56","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_194_5_VITIS_LOOP_195_6","ID" : "57","Type" : "pipeline"},]},]},]},]
}]}