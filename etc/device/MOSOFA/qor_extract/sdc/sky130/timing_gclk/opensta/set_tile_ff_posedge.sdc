# Enable all the MMFF clocks and set them to be positive edge triggered. Set to 0 if you want negative edge triggered
set_case_analysis 1 fpga_core*/*/*/*logical_tile_io_po_mode*/feedthrough_mem_in[3]
set_case_analysis 1 fpga_core*/*/*/*logical_tile_io_po_mode*/feedthrough_mem_in[4]
set_case_analysis 1 fpga_core*/*/*/*fle*/*default__ff_*/feedthrough_mem_in[3]
# mmff ff_per feedthrough mode
set_case_analysis 1 [get_pins fpga_core_inst/tile*/*/*logical_tile_io_p*_mode_io_p*/*logical_tile_io_p*default__ff*/feedthrough_mem_in[2]]
