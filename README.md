# Vitis HLS Project for Implementation of a LS-ESPRIT on the RFSoC4x2.
- The HLS design can be easily changed to a different number of antenna elements.
- A maximum overlapping subarray partitioning is used. Changing this requires minor adjustments to the code on various places.
- AXI-Lite is used for configuration, AXI-Stream for the DoA estimations. Automatic restart is supposed to be used for gathering multiple estimations via DMA (this is shown in the corresponding [Vivado Project](https://github.com/Matt266/rfsoc-esprit.git).
- The `measurement_00X.json.gz` files contain recorded ADC data from the shown measurement setup and are used for realistic testing in simulation.
- The `pynq_driver/` contains a PYNQ driver for configuration of the HLS ESPRIT.
- In `esprit/` the HLS code can be found.
- `esprit/GenTestData.jl` is a Julia script for generating the `**_data.hpp` files which contain the data for the testbenches.
  - The used [`beamlib`](https://github.com/Matt266/beamlib.git) is a custom Julia package with various utilities for evalution of array signal processing methods. The package and installation instructions can be found [here](https://github.com/Matt266/beamlib.git). A newer version of the package is [`ArraySignalProcessing.jl`](https://github.com/Matt266/ArraySignalProcessing.jl.git) and can be found [here](https://github.com/Matt266/ArraySignalProcessing.jl.git).
