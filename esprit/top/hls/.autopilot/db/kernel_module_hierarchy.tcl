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
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_24_1_VITIS_LOOP_25_2","ID" : "25","Type" : "pipeline",
		"SubInsts" : [
		{"Name" : "grp_GetMatrixElement_NoTranspose_4_4_x_complex_float_s_fu_3395","ID" : "26","Type" : "pipeline"},
		{"Name" : "grp_operator_mul_fu_3411","ID" : "27","Type" : "pipeline"},
		{"Name" : "grp_operator_mul_fu_3419","ID" : "28","Type" : "pipeline"},
		{"Name" : "grp_operator_add_fu_3427","ID" : "29","Type" : "pipeline"},
		{"Name" : "grp_operator_add_fu_3435","ID" : "30","Type" : "pipeline"},]},]},]
}]}