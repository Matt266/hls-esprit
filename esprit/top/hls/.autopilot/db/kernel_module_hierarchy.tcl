set ModuleHierarchy {[{
"Name" : "top","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "least_squares_4_U0","ID" : "1","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "qrInverse_4_x_complex_x_complex_qrInverseTraits_4_x_complex_x_complex_U0","ID" : "2","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "qrf_true_4_4_x_complex_float_x_complex_float_qrfTraits_U0","ID" : "3","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_float_x_complex_float_s_fu_26","ID" : "4","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "row_copy","ID" : "5","Type" : "no",
					"SubInsts" : [
					{"Name" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_232","ID" : "6","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "col_copy_q_i","ID" : "7","Type" : "pipeline"},]},]},
					{"Name" : "px","ID" : "8","Type" : "no",
					"SubInsts" : [
					{"Name" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_245","ID" : "9","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "calc_rotations","ID" : "10","Type" : "pipeline"},]},],
					"SubLoops" : [
					{"Name" : "rotate","ID" : "11","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_268","ID" : "12","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "update_r","ID" : "13","Type" : "pipeline"},]},]},]},
					{"Name" : "row_assign_loop","ID" : "14","Type" : "no",
					"SubInsts" : [
					{"Name" : "grp_qrf_alt_true_4_4_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_290","ID" : "15","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "col_assign_loop","ID" : "16","Type" : "pipeline"},]},]},]},]},
			{"Name" : "backSubstitute_4_x_complex_x_complex_backSubstituteTraits_U0","ID" : "17","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40","ID" : "18","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_381_1_VITIS_LOOP_382_2","ID" : "19","Type" : "pipeline"},]},
				{"Name" : "grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50","ID" : "20","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_111","ID" : "21","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "diag_loop","ID" : "22","Type" : "pipeline"},]},],
					"SubLoops" : [
					{"Name" : "a_col_b_row_loop","ID" : "23","Type" : "no",
					"SubLoops" : [
					{"Name" : "a_row_loop","ID" : "24","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_backSubstituteAlt_4_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_121","ID" : "25","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "b_col_loop","ID" : "26","Type" : "pipeline"},]},]},]},]},
				{"Name" : "grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58","ID" : "27","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_390_3_VITIS_LOOP_391_4","ID" : "28","Type" : "pipeline"},]},]},
			{"Name" : "matrixMultiply_U0","ID" : "29","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52","ID" : "30","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "31","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62","ID" : "32","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "33","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiplyAlt2_fu_70","ID" : "34","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "a_col_loop_a_row_loop_b_col_loop","ID" : "35","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80","ID" : "36","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "37","Type" : "pipeline"},]},]},]},
		{"Name" : "matrixMultiply_1_U0","ID" : "38","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100","ID" : "39","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "40","Type" : "pipeline"},]},
			{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122","ID" : "41","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "42","Type" : "pipeline"},]},
			{"Name" : "grp_matrixMultiplyAddTree_fu_136","ID" : "43","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "a_row_loop_b_col_loop","ID" : "44","Type" : "pipeline"},]},
			{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158","ID" : "45","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "46","Type" : "pipeline"},]},]},]},]
}]}