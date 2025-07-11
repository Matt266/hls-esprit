set ModuleHierarchy {[{
"Name" : "top","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "Block_entry_split_proc_U0","ID" : "1","Type" : "sequential"},
	{"Name" : "receive_input_U0","ID" : "2","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_receive_input_Pipeline_VITIS_LOOP_76_1_fu_376","ID" : "3","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_76_1","ID" : "4","Type" : "pipeline"},]},]},
	{"Name" : "esprit_4_U0","ID" : "5","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "entry_proc_U0","ID" : "6","Type" : "sequential"},
		{"Name" : "welford_covariance_4_U0","ID" : "7","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_503","ID" : "8","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "output_row_output_col","ID" : "9","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "accumulate_variance","ID" : "10","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_364","ID" : "11","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "read_data_vector","ID" : "12","Type" : "pipeline"},]},
			{"Name" : "grp_welford_covariance_4_Pipeline_calc_mean_next_fu_386","ID" : "13","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "calc_mean_next","ID" : "14","Type" : "pipeline"},]},
			{"Name" : "grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_423","ID" : "15","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "update_variance_row_update_variance_col","ID" : "16","Type" : "pipeline"},]},
			{"Name" : "grp_welford_covariance_4_Pipeline_update_mean_fu_483","ID" : "17","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "update_mean","ID" : "18","Type" : "pipeline"},]},]},]},
		{"Name" : "qr_iteration_4_U0","ID" : "19","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_94","ID" : "20","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_173_1_VITIS_LOOP_174_2","ID" : "21","Type" : "pipeline"},]},
			{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_99","ID" : "22","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_184_3_VITIS_LOOP_185_4","ID" : "23","Type" : "pipeline"},]},
			{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_204_7_VITIS_LOOP_205_8_fu_122","ID" : "24","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_204_7_VITIS_LOOP_205_8","ID" : "25","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "iteration_loop","ID" : "26","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_qr_single_iteration_4_s_fu_106","ID" : "27","Type" : "dataflow",
					"SubInsts" : [
					{"Name" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0","ID" : "28","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26","ID" : "29","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "row_copy","ID" : "30","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232","ID" : "31","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_copy_q_i","ID" : "32","Type" : "pipeline"},]},]},
							{"Name" : "px","ID" : "33","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245","ID" : "34","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "calc_rotations","ID" : "35","Type" : "pipeline"},]},],
							"SubLoops" : [
							{"Name" : "rotate","ID" : "36","Type" : "no",
								"SubInsts" : [
								{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268","ID" : "37","Type" : "sequential",
										"SubLoops" : [
										{"Name" : "update_r","ID" : "38","Type" : "pipeline"},]},]},]},
							{"Name" : "row_assign_loop","ID" : "39","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290","ID" : "40","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_assign_loop","ID" : "41","Type" : "pipeline"},]},]},]},]},
					{"Name" : "copy_matrxStrm_4_U0","ID" : "42","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_109_1_VITIS_LOOP_110_2","ID" : "43","Type" : "pipeline"},]},
					{"Name" : "matrixMultiply_U0","ID" : "44","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100","ID" : "45","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "46","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122","ID" : "47","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "48","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiplyAddTree_fu_136","ID" : "49","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "a_row_loop_b_col_loop","ID" : "50","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158","ID" : "51","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "52","Type" : "pipeline"},]},]},
					{"Name" : "matrixMultiply_1_U0","ID" : "53","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100","ID" : "54","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "55","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122","ID" : "56","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "57","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiplyAddTree_fu_136","ID" : "58","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "a_row_loop_b_col_loop","ID" : "59","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158","ID" : "60","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "61","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_qr_iteration_4_Pipeline_VITIS_LOOP_195_5_VITIS_LOOP_196_6_fu_132","ID" : "62","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_195_5_VITIS_LOOP_196_6","ID" : "63","Type" : "pipeline"},]},]},]},
		{"Name" : "mdl_4_U0","ID" : "64","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_mdl_4_Pipeline_VITIS_LOOP_87_1_fu_78","ID" : "65","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_87_1","ID" : "66","Type" : "pipeline"},]},
			{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_s_fu_88","ID" : "67","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_1_fu_126","ID" : "68","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_11_1","ID" : "69","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_1_fu_139","ID" : "70","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_21_1","ID" : "71","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_16_fu_152","ID" : "72","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_11_1","ID" : "73","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_17_fu_163","ID" : "74","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_21_1","ID" : "75","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_11_18_fu_174","ID" : "76","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_11_1","ID" : "77","Type" : "pipeline"},]},
				{"Name" : "grp_unrolled_mdl_cost_impl_4_0_1_2_3_Pipeline_VITIS_LOOP_21_19_fu_183","ID" : "78","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_21_1","ID" : "79","Type" : "pipeline"},]},
				{"Name" : "grp_pow_generic_float_s_fu_192","ID" : "80","Type" : "pipeline"},
				{"Name" : "grp_pow_generic_float_s_fu_215","ID" : "81","Type" : "pipeline"},
				{"Name" : "grp_pow_generic_float_s_fu_236","ID" : "82","Type" : "pipeline"},]},
			{"Name" : "grp_mdl_4_Pipeline_VITIS_LOOP_30_1_fu_111","ID" : "83","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_30_1","ID" : "84","Type" : "pipeline"},]},]},
		{"Name" : "partition_least_squares_4_U0","ID" : "85","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60","ID" : "86","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_34_1_VITIS_LOOP_35_2","ID" : "87","Type" : "pipeline"},]},
			{"Name" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68","ID" : "88","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_41_3_VITIS_LOOP_42_4","ID" : "89","Type" : "pipeline"},]},
			{"Name" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79","ID" : "90","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_61_5_VITIS_LOOP_62_6","ID" : "91","Type" : "pipeline"},]},]},
		{"Name" : "output_number_sources_U0","ID" : "92","Type" : "sequential"},
		{"Name" : "diagonal_loading_3_U0","ID" : "93","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_10_1_VITIS_LOOP_11_2","ID" : "94","Type" : "pipeline"},]},
		{"Name" : "least_squares_3_U0","ID" : "95","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0","ID" : "96","Type" : "dataflow",
				"SubInsts" : [
				{"Name" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0","ID" : "97","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26","ID" : "98","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "row_copy","ID" : "99","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236","ID" : "100","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_copy_q_i","ID" : "101","Type" : "pipeline"},]},]},
						{"Name" : "px","ID" : "102","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249","ID" : "103","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "calc_rotations","ID" : "104","Type" : "pipeline"},]},],
						"SubLoops" : [
						{"Name" : "rotate","ID" : "105","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273","ID" : "106","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "update_r","ID" : "107","Type" : "pipeline"},]},]},]},
						{"Name" : "row_assign_loop","ID" : "108","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295","ID" : "109","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_assign_loop","ID" : "110","Type" : "pipeline"},]},]},]},]},
				{"Name" : "backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0","ID" : "111","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40","ID" : "112","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_381_1_VITIS_LOOP_382_2","ID" : "113","Type" : "pipeline"},]},
					{"Name" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50","ID" : "114","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110","ID" : "115","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "diag_loop","ID" : "116","Type" : "pipeline"},]},],
						"SubLoops" : [
						{"Name" : "a_col_b_row_loop","ID" : "117","Type" : "no",
						"SubLoops" : [
						{"Name" : "a_row_loop","ID" : "118","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120","ID" : "119","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "b_col_loop","ID" : "120","Type" : "pipeline"},]},]},]},]},
					{"Name" : "grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58","ID" : "121","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_390_3_VITIS_LOOP_391_4","ID" : "122","Type" : "pipeline"},]},]},
				{"Name" : "matrixMultiply_2_U0","ID" : "123","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52","ID" : "124","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "125","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62","ID" : "126","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "127","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiplyAlt2_fu_70","ID" : "128","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "a_col_loop_a_row_loop_b_col_loop","ID" : "129","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80","ID" : "130","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "131","Type" : "pipeline"},]},]},]},
			{"Name" : "matrixMultiply_4_U0","ID" : "132","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84","ID" : "133","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "134","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102","ID" : "135","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "136","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiplyAddTree_2_fu_114","ID" : "137","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "a_row_loop_b_col_loop","ID" : "138","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132","ID" : "139","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "140","Type" : "pipeline"},]},]},]},
		{"Name" : "qr_iteration_3_U0","ID" : "141","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_80","ID" : "142","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_77_1_VITIS_LOOP_78_2","ID" : "143","Type" : "pipeline"},]},
			{"Name" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_101","ID" : "144","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_95_5_VITIS_LOOP_96_6","ID" : "145","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "iteration_loop","ID" : "146","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_qr_single_iteration_3_s_fu_87","ID" : "147","Type" : "dataflow",
					"SubInsts" : [
					{"Name" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0","ID" : "148","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26","ID" : "149","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "row_copy","ID" : "150","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236","ID" : "151","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_copy_q_i","ID" : "152","Type" : "pipeline"},]},]},
							{"Name" : "px","ID" : "153","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249","ID" : "154","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "calc_rotations","ID" : "155","Type" : "pipeline"},]},],
							"SubLoops" : [
							{"Name" : "rotate","ID" : "156","Type" : "no",
								"SubInsts" : [
								{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273","ID" : "157","Type" : "sequential",
										"SubLoops" : [
										{"Name" : "update_r","ID" : "158","Type" : "pipeline"},]},]},]},
							{"Name" : "row_assign_loop","ID" : "159","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295","ID" : "160","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_assign_loop","ID" : "161","Type" : "pipeline"},]},]},]},]},
					{"Name" : "matrixMultiply_3_U0","ID" : "162","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84","ID" : "163","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "164","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102","ID" : "165","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "166","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiplyAddTree_1_fu_114","ID" : "167","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "a_row_loop_b_col_loop","ID" : "168","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132","ID" : "169","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "170","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_qr_iteration_3_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_108","ID" : "171","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_87_3_VITIS_LOOP_88_4","ID" : "172","Type" : "pipeline"},]},]},]},
		{"Name" : "clip_to_zero_3_U0","ID" : "173","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_72_1","ID" : "174","Type" : "pipeline"},]},
		{"Name" : "retrieve_doas_3_U0","ID" : "175","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185","ID" : "176","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_18_1","ID" : "177","Type" : "pipeline"},]},
			{"Name" : "grp_atan2_cordic_float_s_fu_193","ID" : "178","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_atan2_generic_float_s_fu_158","ID" : "179","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_atan2_generic_float_Pipeline_1_fu_120","ID" : "180","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "Loop 1","ID" : "181","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_atan2_cordic_float_s_fu_203","ID" : "182","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_atan2_generic_float_s_fu_158","ID" : "183","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_atan2_generic_float_Pipeline_1_fu_120","ID" : "184","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "Loop 1","ID" : "185","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_generic_asin_float_s_fu_215","ID" : "186","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_generic_asin_float_Pipeline_1_fu_169","ID" : "187","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "Loop 1","ID" : "188","Type" : "pipeline"},]},]},
			{"Name" : "grp_generic_asin_float_s_fu_222","ID" : "189","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_generic_asin_float_Pipeline_1_fu_169","ID" : "190","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "Loop 1","ID" : "191","Type" : "pipeline"},]},]},
			{"Name" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229","ID" : "192","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_31_3","ID" : "193","Type" : "pipeline"},]},]},]},
	{"Name" : "entry_proc20_U0","ID" : "194","Type" : "sequential"},
	{"Name" : "package_output_4_U0","ID" : "195","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_package_output_4_Pipeline_VITIS_LOOP_25_1_fu_123","ID" : "196","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_25_1","ID" : "197","Type" : "pipeline"},]},
		{"Name" : "grp_package_output_4_Pipeline_VITIS_LOOP_47_2_fu_131","ID" : "198","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_47_2","ID" : "199","Type" : "pipeline"},]},]},]
}]}