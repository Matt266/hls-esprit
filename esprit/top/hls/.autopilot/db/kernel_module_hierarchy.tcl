set ModuleHierarchy {[{
"Name" : "top","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "welford_covariance_4_U0","ID" : "1","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_welford_covariance_4_Pipeline_1_fu_226","ID" : "2","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "3","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_2_fu_232","ID" : "4","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "5","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_4_fu_245","ID" : "6","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "7","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_5_fu_251","ID" : "8","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "9","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_output_row_output_col_fu_296","ID" : "10","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "output_row_output_col","ID" : "11","Type" : "pipeline"},]},],
		"SubLoops" : [
		{"Name" : "Loop 1","ID" : "12","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_welford_covariance_4_Pipeline_3_fu_238","ID" : "13","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "Loop 1","ID" : "14","Type" : "pipeline"},]},]},
		{"Name" : "accumulate_variance","ID" : "15","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_welford_covariance_4_Pipeline_read_data_vector_fu_257","ID" : "16","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "read_data_vector","ID" : "17","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_calc_mean_next_fu_265","ID" : "18","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "calc_mean_next","ID" : "19","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_update_variance_row_update_variance_col_fu_276","ID" : "20","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "update_variance_row_update_variance_col","ID" : "21","Type" : "pipeline"},]},
		{"Name" : "grp_welford_covariance_4_Pipeline_update_mean_fu_288","ID" : "22","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "update_mean","ID" : "23","Type" : "pipeline"},]},]},]},]
}]}