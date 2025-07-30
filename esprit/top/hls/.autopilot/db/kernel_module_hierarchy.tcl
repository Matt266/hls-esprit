set ModuleHierarchy {[{
"Name" : "top","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "Block_entry_split_proc_U0","ID" : "1","Type" : "sequential"},
	{"Name" : "receive_input_U0","ID" : "2","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_73_1","ID" : "3","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_receive_input_Pipeline_VITIS_LOOP_84_2_fu_396","ID" : "4","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_84_2","ID" : "5","Type" : "pipeline"},]},]},]},
	{"Name" : "esprit_4_U0","ID" : "6","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "entry_proc_U0","ID" : "7","Type" : "sequential"},
		{"Name" : "welford_covariance_4_U0","ID" : "8","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503","ID" : "9","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "output_row_output_col","ID" : "10","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "accumulate_variance","ID" : "11","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_364","ID" : "12","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "read_data_vector","ID" : "13","Type" : "pipeline"},]},
			{"Name" : "grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386","ID" : "14","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "calc_mean_next","ID" : "15","Type" : "pipeline"},]},
			{"Name" : "grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423","ID" : "16","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "update_variance_row_update_variance_col","ID" : "17","Type" : "pipeline"},]},
			{"Name" : "grp_welford_covariance_4_Pipeline_update_mean_fu_483","ID" : "18","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "update_mean","ID" : "19","Type" : "pipeline"},]},]},]},
		{"Name" : "qr_iteration_4_U0","ID" : "20","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_94","ID" : "21","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_173_1_VITIS_LOOP_174_2","ID" : "22","Type" : "pipeline"},]},
			{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99","ID" : "23","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_184_3_VITIS_LOOP_185_4","ID" : "24","Type" : "pipeline"},]},
			{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122","ID" : "25","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_204_7_VITIS_LOOP_205_8","ID" : "26","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "iteration_loop","ID" : "27","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_qr_single_iteration_4_s_fu_106","ID" : "28","Type" : "dataflow",
					"SubInsts" : [
					{"Name" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0","ID" : "29","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26","ID" : "30","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "row_copy","ID" : "31","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232","ID" : "32","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_copy_q_i","ID" : "33","Type" : "pipeline"},]},]},
							{"Name" : "px","ID" : "34","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245","ID" : "35","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "calc_rotations","ID" : "36","Type" : "pipeline"},]},],
							"SubLoops" : [
							{"Name" : "rotate","ID" : "37","Type" : "no",
								"SubInsts" : [
								{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268","ID" : "38","Type" : "sequential",
										"SubLoops" : [
										{"Name" : "update_r","ID" : "39","Type" : "pipeline"},]},]},]},
							{"Name" : "row_assign_loop","ID" : "40","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290","ID" : "41","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_assign_loop","ID" : "42","Type" : "pipeline"},]},]},]},]},
					{"Name" : "copy_matrxStrm_4_U0","ID" : "43","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_109_1_VITIS_LOOP_110_2","ID" : "44","Type" : "pipeline"},]},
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
							{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "53","Type" : "pipeline"},]},]},
					{"Name" : "matrixMultiply_1_U0","ID" : "54","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100","ID" : "55","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "56","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122","ID" : "57","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "58","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiplyAddTree_fu_136","ID" : "59","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "a_row_loop_b_col_loop","ID" : "60","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158","ID" : "61","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "62","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6_fu_132","ID" : "63","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_195_5_VITIS_LOOP_196_6","ID" : "64","Type" : "pipeline"},]},]},]},
		{"Name" : "mdl_4_U0","ID" : "65","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_mdl_4_Pipeline_VITIS_LOOP_88_1_fu_94","ID" : "66","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_88_1","ID" : "67","Type" : "pipeline"},]},
			{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_104","ID" : "68","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126","ID" : "69","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_11_1","ID" : "70","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1_fu_139","ID" : "71","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_21_1","ID" : "72","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16_fu_152","ID" : "73","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_11_1","ID" : "74","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17_fu_163","ID" : "75","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_21_1","ID" : "76","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18_fu_174","ID" : "77","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_11_1","ID" : "78","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19_fu_183","ID" : "79","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_21_1","ID" : "80","Type" : "pipeline"},]},
				{"Name" : "grp_pow_generic_float_s_fu_192","ID" : "81","Type" : "pipeline"},
				{"Name" : "grp_pow_generic_float_s_fu_215","ID" : "82","Type" : "pipeline"},
				{"Name" : "grp_pow_generic_float_s_fu_236","ID" : "83","Type" : "pipeline"},]},]},
		{"Name" : "partition_least_squares_4_U0","ID" : "84","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60","ID" : "85","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_34_1_VITIS_LOOP_35_2","ID" : "86","Type" : "pipeline"},]},
			{"Name" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68","ID" : "87","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_41_3_VITIS_LOOP_42_4","ID" : "88","Type" : "pipeline"},]},
			{"Name" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79","ID" : "89","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_61_5_VITIS_LOOP_62_6","ID" : "90","Type" : "pipeline"},]},]},
		{"Name" : "output_number_sources_U0","ID" : "91","Type" : "sequential"},
		{"Name" : "diagonal_loading_3_U0","ID" : "92","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_10_1_VITIS_LOOP_11_2","ID" : "93","Type" : "pipeline"},]},
		{"Name" : "least_squares_3_U0","ID" : "94","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0","ID" : "95","Type" : "dataflow",
				"SubInsts" : [
				{"Name" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0","ID" : "96","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26","ID" : "97","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "row_copy","ID" : "98","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236","ID" : "99","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_copy_q_i","ID" : "100","Type" : "pipeline"},]},]},
						{"Name" : "px","ID" : "101","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249","ID" : "102","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "calc_rotations","ID" : "103","Type" : "pipeline"},]},],
						"SubLoops" : [
						{"Name" : "rotate","ID" : "104","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273","ID" : "105","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "update_r","ID" : "106","Type" : "pipeline"},]},]},]},
						{"Name" : "row_assign_loop","ID" : "107","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295","ID" : "108","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_assign_loop","ID" : "109","Type" : "pipeline"},]},]},]},]},
				{"Name" : "backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0","ID" : "110","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40","ID" : "111","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_381_1_VITIS_LOOP_382_2","ID" : "112","Type" : "pipeline"},]},
					{"Name" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50","ID" : "113","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110","ID" : "114","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "diag_loop","ID" : "115","Type" : "pipeline"},]},],
						"SubLoops" : [
						{"Name" : "a_col_b_row_loop","ID" : "116","Type" : "no",
						"SubLoops" : [
						{"Name" : "a_row_loop","ID" : "117","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120","ID" : "118","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "b_col_loop","ID" : "119","Type" : "pipeline"},]},]},]},]},
					{"Name" : "grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58","ID" : "120","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_390_3_VITIS_LOOP_391_4","ID" : "121","Type" : "pipeline"},]},]},
				{"Name" : "matrixMultiply_2_U0","ID" : "122","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52","ID" : "123","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "124","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62","ID" : "125","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "126","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiplyAlt2_fu_70","ID" : "127","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "a_col_loop_a_row_loop_b_col_loop","ID" : "128","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80","ID" : "129","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "130","Type" : "pipeline"},]},]},]},
			{"Name" : "matrixMultiply_4_U0","ID" : "131","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84","ID" : "132","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "133","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102","ID" : "134","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "135","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiplyAddTree_2_fu_114","ID" : "136","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "a_row_loop_b_col_loop","ID" : "137","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132","ID" : "138","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "139","Type" : "pipeline"},]},]},]},
		{"Name" : "qr_iteration_3_U0","ID" : "140","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80","ID" : "141","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_77_1_VITIS_LOOP_78_2","ID" : "142","Type" : "pipeline"},]},
			{"Name" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101","ID" : "143","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_95_5_VITIS_LOOP_96_6","ID" : "144","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "iteration_loop","ID" : "145","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_qr_single_iteration_3_s_fu_87","ID" : "146","Type" : "dataflow",
					"SubInsts" : [
					{"Name" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0","ID" : "147","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26","ID" : "148","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "row_copy","ID" : "149","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236","ID" : "150","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_copy_q_i","ID" : "151","Type" : "pipeline"},]},]},
							{"Name" : "px","ID" : "152","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249","ID" : "153","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "calc_rotations","ID" : "154","Type" : "pipeline"},]},],
							"SubLoops" : [
							{"Name" : "rotate","ID" : "155","Type" : "no",
								"SubInsts" : [
								{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273","ID" : "156","Type" : "sequential",
										"SubLoops" : [
										{"Name" : "update_r","ID" : "157","Type" : "pipeline"},]},]},]},
							{"Name" : "row_assign_loop","ID" : "158","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295","ID" : "159","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_assign_loop","ID" : "160","Type" : "pipeline"},]},]},]},]},
					{"Name" : "matrixMultiply_3_U0","ID" : "161","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84","ID" : "162","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "163","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102","ID" : "164","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "165","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiplyAddTree_1_fu_114","ID" : "166","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "a_row_loop_b_col_loop","ID" : "167","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132","ID" : "168","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "169","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_108","ID" : "170","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_87_3_VITIS_LOOP_88_4","ID" : "171","Type" : "pipeline"},]},]},]},
		{"Name" : "clip_to_zero_3_U0","ID" : "172","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_72_1","ID" : "173","Type" : "pipeline"},]},
		{"Name" : "retrieve_doas_3_U0","ID" : "174","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_199","ID" : "175","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_18_1","ID" : "176","Type" : "pipeline"},]},
			{"Name" : "grp_atan2_cordic_float_s_fu_207","ID" : "177","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_atan2_generic_float_s_fu_158","ID" : "178","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_atan2_generic_float_Pipeline_1_fu_120","ID" : "179","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "Loop 1","ID" : "180","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_atan2_cordic_float_s_fu_217","ID" : "181","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_atan2_generic_float_s_fu_158","ID" : "182","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_atan2_generic_float_Pipeline_1_fu_120","ID" : "183","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "Loop 1","ID" : "184","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_generic_asin_float_s_fu_229","ID" : "185","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_generic_asin_float_Pipeline_1_fu_169","ID" : "186","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "Loop 1","ID" : "187","Type" : "pipeline"},]},]},
			{"Name" : "grp_generic_asin_float_s_fu_236","ID" : "188","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_generic_asin_float_Pipeline_1_fu_169","ID" : "189","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "Loop 1","ID" : "190","Type" : "pipeline"},]},]},
			{"Name" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_37_3_fu_243","ID" : "191","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_37_3","ID" : "192","Type" : "pipeline"},]},]},]},
	{"Name" : "entry_proc20_U0","ID" : "193","Type" : "sequential"},
	{"Name" : "package_output_4_U0","ID" : "194","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_122","ID" : "195","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_25_1","ID" : "196","Type" : "pipeline"},]},
		{"Name" : "grp_package_output_4_Pipeline_VITIS_LOOP_52_2_fu_130","ID" : "197","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_52_2","ID" : "198","Type" : "pipeline"},]},]},]
}]}