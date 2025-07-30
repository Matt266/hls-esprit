
set TopModule "top"
set ClockPeriod 10
set ClockList ap_clk
set HasVivadoClockPeriod 0
set CombLogicFlag 0
set PipelineFlag 1
set DataflowTaskPipelineFlag 1
set TrivialPipelineFlag 0
set noPortSwitchingFlag 0
set FloatingPointFlag 1
set FftOrFirFlag 0
set NbRWValue 0
set intNbAccess 0
set NewDSPMapping 1
set HasDSPModule 1
set ResetLevelFlag 0
set ResetStyle state
set ResetSyncFlag 1
set ResetRegisterFlag 0
set ResetVariableFlag 0
set ResetRegisterNum 0
set FsmEncStyle onehot
set MaxFanout 0
set RtlPrefix {}
set RtlSubPrefix top_
set ExtraCCFlags {}
set ExtraCLdFlags {}
set SynCheckOptions {}
set PresynOptions {}
set PreprocOptions {}
set SchedOptions {}
set BindOptions {}
set RtlGenOptions {}
set RtlWriterOptions {}
set CbcGenFlag {}
set CasGenFlag {}
set CasMonitorFlag {}
set AutoSimOptions {}
set ExportMCPathFlag 0
set SCTraceFileName mytrace
set SCTraceFileFormat vcd
set SCTraceOption all
set TargetInfo xczu48dr:-ffvg1517:-2-e
set SourceFiles {sc {} c ../../top.cpp}
set SourceFlags {sc {} c -IC:/Users/matt/OneDrive/Dokumente/__Master/Vitis_HLS/hls-esprit/esprit/solver_L1_include_hw}
set DirectiveFile {}
set TBFiles {verilog {../../test_measured.cpp ../../test_measured.hpp ../../test_measured_data.hpp ../../test_ewma_covariance.hpp ../../test_ewma_covariance.cpp ../../test_welford_covariance.hpp ../../test_welford_covariance.cpp ../../test_welford_covariance_data.hpp ../../test_ewma_covariance_data.hpp ../../test_top.cpp ../../test_top.hpp ../../test_top_data.hpp ../../test_esprit.cpp ../../test_esprit.hpp ../../test_esprit_data.hpp ../../test_mdl.cpp ../../test_mdl.hpp ../../test_mdl_data.hpp ../../test_doa_retrieval.cpp ../../test_doa_retrieval.hpp ../../test_doa_retrieval_data.hpp ../../test_ls.cpp ../../test_ls.hpp ../../test_ls_data.hpp ../../test_evd.cpp ../../test_evd.hpp ../../main.cpp ../../test_evd_data.hpp} bc {../../test_measured.cpp ../../test_measured.hpp ../../test_measured_data.hpp ../../test_ewma_covariance.hpp ../../test_ewma_covariance.cpp ../../test_welford_covariance.hpp ../../test_welford_covariance.cpp ../../test_welford_covariance_data.hpp ../../test_ewma_covariance_data.hpp ../../test_top.cpp ../../test_top.hpp ../../test_top_data.hpp ../../test_esprit.cpp ../../test_esprit.hpp ../../test_esprit_data.hpp ../../test_mdl.cpp ../../test_mdl.hpp ../../test_mdl_data.hpp ../../test_doa_retrieval.cpp ../../test_doa_retrieval.hpp ../../test_doa_retrieval_data.hpp ../../test_ls.cpp ../../test_ls.hpp ../../test_ls_data.hpp ../../test_evd.cpp ../../test_evd.hpp ../../main.cpp ../../test_evd_data.hpp} sc {../../test_measured.cpp ../../test_measured.hpp ../../test_measured_data.hpp ../../test_ewma_covariance.hpp ../../test_ewma_covariance.cpp ../../test_welford_covariance.hpp ../../test_welford_covariance.cpp ../../test_welford_covariance_data.hpp ../../test_ewma_covariance_data.hpp ../../test_top.cpp ../../test_top.hpp ../../test_top_data.hpp ../../test_esprit.cpp ../../test_esprit.hpp ../../test_esprit_data.hpp ../../test_mdl.cpp ../../test_mdl.hpp ../../test_mdl_data.hpp ../../test_doa_retrieval.cpp ../../test_doa_retrieval.hpp ../../test_doa_retrieval_data.hpp ../../test_ls.cpp ../../test_ls.hpp ../../test_ls_data.hpp ../../test_evd.cpp ../../test_evd.hpp ../../main.cpp ../../test_evd_data.hpp} vhdl {../../test_measured.cpp ../../test_measured.hpp ../../test_measured_data.hpp ../../test_ewma_covariance.hpp ../../test_ewma_covariance.cpp ../../test_welford_covariance.hpp ../../test_welford_covariance.cpp ../../test_welford_covariance_data.hpp ../../test_ewma_covariance_data.hpp ../../test_top.cpp ../../test_top.hpp ../../test_top_data.hpp ../../test_esprit.cpp ../../test_esprit.hpp ../../test_esprit_data.hpp ../../test_mdl.cpp ../../test_mdl.hpp ../../test_mdl_data.hpp ../../test_doa_retrieval.cpp ../../test_doa_retrieval.hpp ../../test_doa_retrieval_data.hpp ../../test_ls.cpp ../../test_ls.hpp ../../test_ls_data.hpp ../../test_evd.cpp ../../test_evd.hpp ../../main.cpp ../../test_evd_data.hpp} c {} cas {../../test_measured.cpp ../../test_measured.hpp ../../test_measured_data.hpp ../../test_ewma_covariance.hpp ../../test_ewma_covariance.cpp ../../test_welford_covariance.hpp ../../test_welford_covariance.cpp ../../test_welford_covariance_data.hpp ../../test_ewma_covariance_data.hpp ../../test_top.cpp ../../test_top.hpp ../../test_top_data.hpp ../../test_esprit.cpp ../../test_esprit.hpp ../../test_esprit_data.hpp ../../test_mdl.cpp ../../test_mdl.hpp ../../test_mdl_data.hpp ../../test_doa_retrieval.cpp ../../test_doa_retrieval.hpp ../../test_doa_retrieval_data.hpp ../../test_ls.cpp ../../test_ls.hpp ../../test_ls_data.hpp ../../test_evd.cpp ../../test_evd.hpp ../../main.cpp ../../test_evd_data.hpp}}
set SpecLanguage C
set TVInFiles {bc {} c {} sc {} cas {} vhdl {} verilog {}}
set TVOutFiles {bc {} c {} sc {} cas {} vhdl {} verilog {}}
set TBTops {verilog {} bc {} sc {} vhdl {} c {} cas {}}
set TBInstNames {verilog {} bc {} sc {} vhdl {} c {} cas {}}
set XDCFiles {}
set ExtraGlobalOptions {"area_timing" 1 "clock_gate" 1 "impl_flow" map "power_gate" 0}
set TBTVFileNotFound {}
set AppFile {}
set ApsFile hls.aps
set AvePath ../../.
set DefaultPlatform DefaultPlatform
set multiClockList {}
set SCPortClockMap {}
set intNbAccess 0
set PlatformFiles {{DefaultPlatform {xilinx/zynquplus/zynquplus}}}
set HPFPO 0
