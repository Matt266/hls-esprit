set ModuleHierarchy {[{
"Name" : "top","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "Block_entry_split_proc_U0","ID" : "1","Type" : "sequential"},
	{"Name" : "esprit_4_10_180_U0","ID" : "2","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "welford_covariance_4_U0","ID" : "3","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_360","ID" : "4","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "output_row_output_col","ID" : "5","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "accumulate_variance","ID" : "6","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_338","ID" : "7","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "read_data_vector","ID" : "8","Type" : "pipeline"},]},
			{"Name" : "grp_welford_covariance_4_Pipeline_calc_mean_next_fu_398","ID" : "9","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "calc_mean_next","ID" : "10","Type" : "pipeline"},]},
			{"Name" : "grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_435","ID" : "11","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "update_variance_row_update_variance_col","ID" : "12","Type" : "pipeline"},]},
			{"Name" : "grp_welford_covariance_4_Pipeline_update_mean_fu_495","ID" : "13","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "update_mean","ID" : "14","Type" : "pipeline"},]},]},]},
		{"Name" : "qr_iteration_4_10_U0","ID" : "15","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_qr_iteration_4_10_Pipeline_VITIS_LOOP_173_1_VITIS_LOOP_174_2_fu_88","ID" : "16","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_173_1_VITIS_LOOP_174_2","ID" : "17","Type" : "pipeline"},]},
			{"Name" : "grp_qr_iteration_4_10_Pipeline_VITIS_LOOP_184_3_VITIS_LOOP_185_4_fu_93","ID" : "18","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_184_3_VITIS_LOOP_185_4","ID" : "19","Type" : "pipeline"},]},
			{"Name" : "grp_qr_iteration_4_10_Pipeline_VITIS_LOOP_203_7_VITIS_LOOP_204_8_fu_116","ID" : "20","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_203_7_VITIS_LOOP_204_8","ID" : "21","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "iteration_loop","ID" : "22","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_qr_single_iteration_4_s_fu_100","ID" : "23","Type" : "dataflow",
					"SubInsts" : [
					{"Name" : "qrf_false_4_4_x_complex_x_complex_float_my_qr_iteration_qrf_traits_4_U0","ID" : "24","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26","ID" : "25","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "row_copy","ID" : "26","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_232","ID" : "27","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_copy_q_i","ID" : "28","Type" : "pipeline"},]},]},
							{"Name" : "px","ID" : "29","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_245","ID" : "30","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "calc_rotations","ID" : "31","Type" : "pipeline"},]},],
							"SubLoops" : [
							{"Name" : "rotate","ID" : "32","Type" : "no",
								"SubInsts" : [
								{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_268","ID" : "33","Type" : "sequential",
										"SubLoops" : [
										{"Name" : "update_r","ID" : "34","Type" : "pipeline"},]},]},]},
							{"Name" : "row_assign_loop","ID" : "35","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_4_4_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_290","ID" : "36","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_assign_loop","ID" : "37","Type" : "pipeline"},]},]},]},]},
					{"Name" : "copy_matrxStrm_4_U0","ID" : "38","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_109_1_VITIS_LOOP_110_2","ID" : "39","Type" : "pipeline"},]},
					{"Name" : "matrixMultiply_U0","ID" : "40","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100","ID" : "41","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "42","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122","ID" : "43","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "44","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiplyAddTree_fu_136","ID" : "45","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "a_row_loop_b_col_loop","ID" : "46","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158","ID" : "47","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "48","Type" : "pipeline"},]},]},
					{"Name" : "matrixMultiply_1_U0","ID" : "49","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_100","ID" : "50","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "51","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_122","ID" : "52","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "53","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiplyAddTree_fu_136","ID" : "54","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "a_row_loop_b_col_loop","ID" : "55","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_1_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_158","ID" : "56","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "57","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_qr_iteration_4_10_Pipeline_VITIS_LOOP_194_5_VITIS_LOOP_195_6_fu_126","ID" : "58","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_194_5_VITIS_LOOP_195_6","ID" : "59","Type" : "pipeline"},]},]},]},
		{"Name" : "number_sources_U","ID" : "60","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_47_1_fu_319","ID" : "61","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_47_1","ID" : "62","Type" : "pipeline"},]},
			{"Name" : "grp_pow_generic_float_s_fu_327","ID" : "63","Type" : "pipeline"},
			{"Name" : "grp_pow_generic_float_s_fu_350","ID" : "64","Type" : "pipeline"},
			{"Name" : "grp_pow_generic_float_s_fu_371","ID" : "65","Type" : "pipeline"},
			{"Name" : "grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_1_fu_392","ID" : "66","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_10_1","ID" : "67","Type" : "pipeline"},]},
			{"Name" : "grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_16_fu_398","ID" : "68","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_10_1","ID" : "69","Type" : "pipeline"},]},
			{"Name" : "grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_10_18_fu_404","ID" : "70","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_10_1","ID" : "71","Type" : "pipeline"},]},
			{"Name" : "grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_1_fu_410","ID" : "72","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_19_1","ID" : "73","Type" : "pipeline"},]},
			{"Name" : "grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_17_fu_416","ID" : "74","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_19_1","ID" : "75","Type" : "pipeline"},]},
			{"Name" : "grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_19_19_fu_422","ID" : "76","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_19_1","ID" : "77","Type" : "pipeline"},]},
			{"Name" : "grp_mdl_4_default_mdl_traits_Pipeline_VITIS_LOOP_28_1_fu_428","ID" : "78","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_28_1","ID" : "79","Type" : "pipeline"},]},]},
		{"Name" : "esprit_4_10_180_Block_entry_split_split_split_split_split_proc_U0","ID" : "80","Type" : "sequential"},
		{"Name" : "partition_least_squares_4_U0","ID" : "81","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_34_1_VITIS_LOOP_35_2_fu_60","ID" : "82","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_34_1_VITIS_LOOP_35_2","ID" : "83","Type" : "pipeline"},]},
			{"Name" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_41_3_VITIS_LOOP_42_4_fu_68","ID" : "84","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_41_3_VITIS_LOOP_42_4","ID" : "85","Type" : "pipeline"},]},
			{"Name" : "grp_partition_least_squares_4_Pipeline_VITIS_LOOP_61_5_VITIS_LOOP_62_6_fu_79","ID" : "86","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_61_5_VITIS_LOOP_62_6","ID" : "87","Type" : "pipeline"},]},]},
		{"Name" : "esprit_Block_entry_split_split_split_split_split_split_split_split_split_split_s_U0","ID" : "88","Type" : "sequential"},
		{"Name" : "diagonal_loading_3_U0","ID" : "89","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_10_1_VITIS_LOOP_11_2","ID" : "90","Type" : "pipeline"},]},
		{"Name" : "least_squares_3_U0","ID" : "91","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "qrInverse_3_x_complex_x_complex_qrInverseTraits_3_x_complex_x_complex_U0","ID" : "92","Type" : "dataflow",
				"SubInsts" : [
				{"Name" : "qrf_true_3_3_x_complex_float_x_complex_float_qrfTraits_U0","ID" : "93","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_float_x_complex_float_s_fu_26","ID" : "94","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "row_copy","ID" : "95","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_copy_r_i_fu_236","ID" : "96","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_copy_q_i","ID" : "97","Type" : "pipeline"},]},]},
						{"Name" : "px","ID" : "98","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_calc_rotations_fu_249","ID" : "99","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "calc_rotations","ID" : "100","Type" : "pipeline"},]},],
						"SubLoops" : [
						{"Name" : "rotate","ID" : "101","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_float_Pipeline_update_q_fu_273","ID" : "102","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "update_r","ID" : "103","Type" : "pipeline"},]},]},]},
						{"Name" : "row_assign_loop","ID" : "104","Type" : "no",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_true_3_3_qrfTraits_x_complex_x_complex_Pipeline_col_assign_loop_fu_295","ID" : "105","Type" : "sequential",
								"SubLoops" : [
								{"Name" : "col_assign_loop","ID" : "106","Type" : "pipeline"},]},]},]},]},
				{"Name" : "backSubstitute_3_x_complex_x_complex_backSubstituteTraits_U0","ID" : "107","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_backSubstitute_Pipeline_VITIS_LOOP_381_1_VITIS_LOOP_382_2_fu_40","ID" : "108","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_381_1_VITIS_LOOP_382_2","ID" : "109","Type" : "pipeline"},]},
					{"Name" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_float_x_complex_float_s_fu_50","ID" : "110","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_di_fu_110","ID" : "111","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "diag_loop","ID" : "112","Type" : "pipeline"},]},],
						"SubLoops" : [
						{"Name" : "a_col_b_row_loop","ID" : "113","Type" : "no",
						"SubLoops" : [
						{"Name" : "a_row_loop","ID" : "114","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_backSubstituteAlt_3_backSubstituteTraits_x_complex_x_complex_float_Pipeline_b_s_fu_120","ID" : "115","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "b_col_loop","ID" : "116","Type" : "pipeline"},]},]},]},]},
					{"Name" : "grp_backSubstitute_Pipeline_VITIS_LOOP_390_3_VITIS_LOOP_391_4_fu_58","ID" : "117","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_390_3_VITIS_LOOP_391_4","ID" : "118","Type" : "pipeline"},]},]},
				{"Name" : "matrixMultiply_2_U0","ID" : "119","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_52","ID" : "120","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "121","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_62","ID" : "122","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "123","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiplyAlt2_fu_70","ID" : "124","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "a_col_loop_a_row_loop_b_col_loop","ID" : "125","Type" : "pipeline"},]},
					{"Name" : "grp_matrixMultiply_2_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_80","ID" : "126","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "127","Type" : "pipeline"},]},]},]},
			{"Name" : "matrixMultiply_4_U0","ID" : "128","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84","ID" : "129","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "130","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102","ID" : "131","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "132","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiplyAddTree_2_fu_114","ID" : "133","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "a_row_loop_b_col_loop","ID" : "134","Type" : "pipeline"},]},
				{"Name" : "grp_matrixMultiply_4_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132","ID" : "135","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "136","Type" : "pipeline"},]},]},]},
		{"Name" : "qr_iteration_3_180_U0","ID" : "137","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_qr_iteration_3_180_Pipeline_VITIS_LOOP_77_1_VITIS_LOOP_78_2_fu_72","ID" : "138","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_77_1_VITIS_LOOP_78_2","ID" : "139","Type" : "pipeline"},]},
			{"Name" : "grp_qr_iteration_3_180_Pipeline_VITIS_LOOP_95_5_VITIS_LOOP_96_6_fu_93","ID" : "140","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_95_5_VITIS_LOOP_96_6","ID" : "141","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "iteration_loop","ID" : "142","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_qr_single_iteration_3_s_fu_79","ID" : "143","Type" : "dataflow",
					"SubInsts" : [
					{"Name" : "qrf_false_3_3_x_complex_x_complex_float_my_qr_iteration_qrf_traits_3_U0","ID" : "144","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_s_fu_26","ID" : "145","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "row_copy","ID" : "146","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_1_fu_236","ID" : "147","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_copy_q_i","ID" : "148","Type" : "pipeline"},]},]},
							{"Name" : "px","ID" : "149","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_3_fu_249","ID" : "150","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "calc_rotations","ID" : "151","Type" : "pipeline"},]},],
							"SubLoops" : [
							{"Name" : "rotate","ID" : "152","Type" : "no",
								"SubInsts" : [
								{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_fu_273","ID" : "153","Type" : "sequential",
										"SubLoops" : [
										{"Name" : "update_r","ID" : "154","Type" : "pipeline"},]},]},]},
							{"Name" : "row_assign_loop","ID" : "155","Type" : "no",
							"SubInsts" : [
							{"Name" : "grp_qrf_alt_false_3_3_my_qr_iteration_qrf_traits_x_complex_x_complex_float_Pipelin_2_fu_295","ID" : "156","Type" : "sequential",
									"SubLoops" : [
									{"Name" : "col_assign_loop","ID" : "157","Type" : "pipeline"},]},]},]},]},
					{"Name" : "matrixMultiply_3_U0","ID" : "158","Type" : "sequential",
						"SubInsts" : [
						{"Name" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_659_1_VITIS_LOOP_660_2_fu_84","ID" : "159","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_659_1_VITIS_LOOP_660_2","ID" : "160","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_665_3_VITIS_LOOP_666_4_fu_102","ID" : "161","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_665_3_VITIS_LOOP_666_4","ID" : "162","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiplyAddTree_1_fu_114","ID" : "163","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "a_row_loop_b_col_loop","ID" : "164","Type" : "pipeline"},]},
						{"Name" : "grp_matrixMultiply_3_Pipeline_VITIS_LOOP_673_5_VITIS_LOOP_674_6_fu_132","ID" : "165","Type" : "sequential",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_673_5_VITIS_LOOP_674_6","ID" : "166","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_qr_iteration_3_180_Pipeline_VITIS_LOOP_87_3_VITIS_LOOP_88_4_fu_100","ID" : "167","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_87_3_VITIS_LOOP_88_4","ID" : "168","Type" : "pipeline"},]},]},]},
		{"Name" : "clip_to_zero_3_U0","ID" : "169","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_72_1","ID" : "170","Type" : "pipeline"},]},
		{"Name" : "entry_proc_U0","ID" : "171","Type" : "sequential"},
		{"Name" : "retrieve_doas_3_U0","ID" : "172","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_18_1_fu_185","ID" : "173","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_18_1","ID" : "174","Type" : "pipeline"},]},
			{"Name" : "grp_atan2_cordic_float_s_fu_193","ID" : "175","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_atan2_generic_float_s_fu_158","ID" : "176","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_atan2_generic_float_Pipeline_1_fu_120","ID" : "177","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "Loop 1","ID" : "178","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_atan2_cordic_float_s_fu_203","ID" : "179","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_atan2_generic_float_s_fu_158","ID" : "180","Type" : "sequential",
					"SubInsts" : [
					{"Name" : "grp_atan2_generic_float_Pipeline_1_fu_120","ID" : "181","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "Loop 1","ID" : "182","Type" : "pipeline"},]},]},]},
			{"Name" : "grp_generic_asin_float_s_fu_215","ID" : "183","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_generic_asin_float_Pipeline_1_fu_169","ID" : "184","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "Loop 1","ID" : "185","Type" : "pipeline"},]},]},
			{"Name" : "grp_generic_asin_float_s_fu_222","ID" : "186","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_generic_asin_float_Pipeline_1_fu_169","ID" : "187","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "Loop 1","ID" : "188","Type" : "pipeline"},]},]},
			{"Name" : "grp_retrieve_doas_3_Pipeline_VITIS_LOOP_31_3_fu_229","ID" : "189","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_31_3","ID" : "190","Type" : "pipeline"},]},]},]},
	{"Name" : "Block_entry_split_split_split_proc10_U0","ID" : "191","Type" : "sequential"},]
}]}