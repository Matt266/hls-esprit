set ModuleHierarchy {[{
"Name" : "top","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "Block_entry_split_proc_U0","ID" : "1","Type" : "sequential"},
	{"Name" : "retrieve_doas_4_U0","ID" : "2","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_retrieve_doas_4_Pipeline_VITIS_LOOP_17_1_fu_201","ID" : "3","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_17_1","ID" : "4","Type" : "pipeline"},]},
		{"Name" : "grp_atan2_cordic_float_s_fu_209","ID" : "5","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_atan2_generic_float_s_fu_158","ID" : "6","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_atan2_generic_float_Pipeline_1_fu_120","ID" : "7","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "Loop 1","ID" : "8","Type" : "pipeline"},]},]},]},
		{"Name" : "grp_atan2_cordic_float_s_fu_219","ID" : "9","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_atan2_generic_float_s_fu_158","ID" : "10","Type" : "sequential",
				"SubInsts" : [
				{"Name" : "grp_atan2_generic_float_Pipeline_1_fu_120","ID" : "11","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "Loop 1","ID" : "12","Type" : "pipeline"},]},]},]},
		{"Name" : "grp_generic_asin_float_s_fu_229","ID" : "13","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_generic_asin_float_Pipeline_1_fu_169","ID" : "14","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "Loop 1","ID" : "15","Type" : "pipeline"},]},]},
		{"Name" : "grp_generic_asin_float_s_fu_236","ID" : "16","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_generic_asin_float_Pipeline_1_fu_169","ID" : "17","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "Loop 1","ID" : "18","Type" : "pipeline"},]},]},
		{"Name" : "grp_retrieve_doas_4_Pipeline_VITIS_LOOP_30_3_fu_243","ID" : "19","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_30_3","ID" : "20","Type" : "pipeline"},]},]},]
}]}