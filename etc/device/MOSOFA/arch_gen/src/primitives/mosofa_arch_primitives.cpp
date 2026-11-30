/* Headers from system goes first */
#include <algorithm>
#include <filesystem>
#include <string>
/* Headers from vtr util library */
#include "vtr_assert.h"
#include "vtr_log.h"
#include "vtr_time.h"
/* Headers from openfpga library */
#include "command_exit_codes.h"
/* Headers from arch gen library */
#include "fracff_gen.h"
#include "mosofa_arch_primitives.h"
#include "mosofa_constants.h"
#include "vpr_arch_primitive.h"

namespace MOSOFA {  // begin namespace MOSOFA

static int add_vpr_arch_primitive_pi(arcxpress::ArchGen& arch_gen) {
  int num_err = 0;
  VTR_LOG("Adding primary input models\n");
  arcxpress::VprArchPrimitive pmtv(PI_BLIF_MODEL);
  num_err += pmtv.set_blif_model(std::string(PI_BLIF_MODEL)) ? 0 : 1;
  num_err += pmtv.set_circuit_model(std::string(PI_CIRCUIT_MODEL)) ? 0 : 1;
  num_err += pmtv.set_circuit_model_type(arcxpress::VprArchPrimitive::e_model_type::IO) ? 0 : 1;
  num_err += pmtv.set_physical_model() ? 0 : 1;
  num_err += pmtv.add_output_port("inpad", 1) ? 0 : 1;
  num_err += pmtv.set_output_port_lib_name("inpad", "fpga_in_o") ? 0 : 1;
  num_err += pmtv.add_input_circuit_port("A2F", 1, "soc_in_i") ? 0 : 1;
  num_err += pmtv.set_input_port_data_io("A2F", true) ? 0 : 1;
  arch_gen.add_arch_primitive(pmtv);
  return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
}

static int add_vpr_arch_primitive_po(arcxpress::ArchGen& arch_gen) {
  int num_err = 0;
  VTR_LOG("Adding primary output models\n");
  arcxpress::VprArchPrimitive pmtv(PO_BLIF_MODEL);
  num_err += pmtv.set_blif_model(std::string(PO_BLIF_MODEL)) ? 0 : 1;
  num_err += pmtv.set_circuit_model(std::string(PO_CIRCUIT_MODEL)) ? 0 : 1;
  num_err += pmtv.set_circuit_model_type(arcxpress::VprArchPrimitive::e_model_type::IO) ? 0 : 1;
  num_err += pmtv.set_physical_model() ? 0 : 1;
  num_err += pmtv.add_input_port("outpad", 1) ? 0 : 1;
  num_err += pmtv.set_input_port_lib_name("outpad", "fpga_out_i") ? 0 : 1;
  num_err += pmtv.add_output_circuit_port("F2A", 1, "soc_out_o") ? 0 : 1;
  num_err += pmtv.set_output_port_data_io("F2A", true) ? 0 : 1;
  arch_gen.add_arch_primitive(pmtv);
  return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
}

static int add_vpr_arch_primitive_ckbuf(arcxpress::ArchGen& arch_gen) {
  int num_err = 0;
  VTR_LOG("Adding clock buffer models\n");
  arcxpress::VprArchPrimitive pmtv(CKBUF_BLIF_MODEL);
  num_err += pmtv.set_blif_model(std::string(CKBUF_BLIF_MODEL)) ? 0 : 1;
  num_err += pmtv.set_circuit_model(std::string(CKBUF_CIRCUIT_MODEL)) ? 0 : 1;
  num_err += pmtv.add_input_port("in", 1) ? 0 : 1;
  num_err += pmtv.add_output_port("out", 1) ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("in", "out") ? 0 : 1;
  arch_gen.add_arch_primitive(pmtv);
  return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
}

static int add_vpr_arch_primitive_lut(arcxpress::ArchGen& arch_gen) {
  int num_err = 0;
  arcxpress::VprArchPrimitive pmtv(FRAC_LUT4_ARITH_BLIF_MODEL);
  num_err += pmtv.set_blif_model(std::string(FRAC_LUT4_ARITH_BLIF_MODEL)) ? 0 : 1;
  num_err += pmtv.set_circuit_model(std::string(FRAC_LUT4_ARITH_CIRCUIT_MODEL)) ? 0 : 1;
  num_err += pmtv.set_circuit_model_type(arcxpress::VprArchPrimitive::e_model_type::LUT) ? 0 : 1;
  num_err += pmtv.set_require_external_netlist(true) ? 0 : 1;
  num_err += pmtv.set_mode_bits(std::string(FRAC_LUT4_ARITH_BLIF_MODEL), "00") ? 0 : 1;
  num_err += pmtv.set_physical_model() ? 0 : 1;
  num_err += pmtv.add_input_port("in", 4) ? 0 : 1;
  num_err += pmtv.set_input_port_lut_input("in", true) ? 0 : 1;
  num_err += pmtv.add_input_port("cin", 1) ? 0 : 1;
  num_err += pmtv.add_output_port("lut3_out", 2) ? 0 : 1;
  num_err += pmtv.set_output_port_frac_level("lut3_out", 3) ? 0 : 1;
  num_err += pmtv.add_output_port("lut4_out", 1) ? 0 : 1;
  num_err += pmtv.add_output_port("cout", 1) ? 0 : 1;
  num_err += pmtv.set_output_port_frac_level("lut4_out", 4) ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("in", "lut3_out") ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("cin", "lut4_out") ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("in", "lut4_out") ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("in", "cout") ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("cin", "cout") ? 0 : 1;
  arch_gen.add_arch_primitive(pmtv);
  return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
}

static int add_vpr_arch_primitive_adder_lut4(arcxpress::ArchGen& arch_gen) {
  int num_err = 0;
  arcxpress::VprArchPrimitive pmtv(ADDER_BLIF_MODEL);
  num_err += pmtv.set_blif_model(std::string(ADDER_BLIF_MODEL)) ? 0 : 1;
  /* Must add mode bit tags as the mode-select offset with a non-default tag */
  pmtv.add_mode_bit_tag_key_pair(pmtv.pb_type_name(), pmtv.pb_type_name());
  /* Must use the pb_type as the tag and key pair, when the mode-select offset is not associated to
   * any mode bits */
  num_err += pmtv.add_non_mode_select_offset(".param LUT", 0, pmtv.pb_type_name()) ? 0 : 1;
  num_err +=
    pmtv.add_mode_select_offset(std::string(".param IN2_IS_CIN"), 0, pmtv.pb_type_name()) ? 0 : 1;
  num_err += pmtv.set_mode_bits(std::string(ADDER_BLIF_MODEL), "11") ? 0 : 1;
  num_err += pmtv.add_input_port("in", 4) ? 0 : 1;
  num_err += pmtv.add_input_port("cin", 1) ? 0 : 1;
  num_err += pmtv.add_output_port("lut4_out", 1) ? 0 : 1;
  num_err += pmtv.add_output_port("cout", 1) ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("cin", "lut4_out") ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("in", "lut4_out") ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("in", "cout") ? 0 : 1;
  num_err += pmtv.add_input_comb_sink_port("cin", "cout") ? 0 : 1;
  arch_gen.add_arch_primitive(pmtv);
  return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
}

static int add_vpr_arch_primitive_ff(arcxpress::ArchGen& arch_gen,
                                     const std::vector<std::string> ff_names,
                                     const std::string& phy_ff_name) {
  int num_err = 0;

  for (auto scff : ff_names) {
    FracffGen fff_gen(scff, phy_ff_name);
    bool incl_phy = false;
    if (std::string(scff) == phy_ff_name) {
      incl_phy = true;
    }
    for (auto pmtv : fff_gen.vpr_arch_primitives(incl_phy)) {
      if (arch_gen.is_arch_primitive_exist(pmtv.name())) {
        std::string tag = fff_gen.vpr_physical_model_name();
        num_err += arch_gen.set_arch_primitive_mode_bits(pmtv.name(), tag, pmtv.mode_bits(tag));
      } else {
        VTR_LOG("Adding FF model '%s'\n", pmtv.name().c_str());
        arch_gen.add_arch_primitive(pmtv);
      }
    }
  }

  return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
}

/********************************************************************
 * Initialize primitives for Vpr architecture generator
 * Return 0 if successful
 * Return 1 if there are more serious bugs in the architecture
 * Return 2 if fail when creating files
 *******************************************************************/
int create_vpr_arch_primitives(arcxpress::ArchGen& arch_gen) {
  int num_err = 0;

  /* Primary io models */
  VTR_LOG("Adding primary I/O models\n");
  num_err += add_vpr_arch_primitive_pi(arch_gen);
  if (num_err) {
    VTR_LOG_ERROR("Fatal error occur");
    return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
  }
  num_err += add_vpr_arch_primitive_po(arch_gen);
  if (num_err) {
    VTR_LOG_ERROR("Fatal error occur");
    return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
  }
  VTR_LOG("Adding frac lut4 models\n");
  num_err += add_vpr_arch_primitive_lut(arch_gen);
  if (num_err) {
    VTR_LOG_ERROR("Fatal error occur");
    return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
  }
  VTR_LOG("Adding adder lut4 models\n");
  num_err += add_vpr_arch_primitive_adder_lut4(arch_gen);
  if (num_err) {
    VTR_LOG_ERROR("Fatal error occur");
    return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
  }
  VTR_LOG("Adding CLB Flip-flop models\n");
  std::vector<std::string> clb_scff_names;
  for (auto curr_scff : ALL_REGULAR_SCFF_NAMES) {
    clb_scff_names.push_back(std::string(curr_scff));
  }
  num_err +=
    add_vpr_arch_primitive_ff(arch_gen, clb_scff_names, std::string(PHYSICAL_REGULAR_SCFF_NAME));
  if (num_err) {
    VTR_LOG_ERROR("Fatal error occur");
  }
  VTR_LOG("Adding PI Flip-flop models\n");
  std::vector<std::string> pi_scff_names;
  for (auto curr_scff : ALL_PI_SCFF_NAMES) {
    pi_scff_names.push_back(std::string(curr_scff));
  }
  num_err += add_vpr_arch_primitive_ff(arch_gen, pi_scff_names, std::string(PHYSICAL_PI_SCFF_NAME));
  if (num_err) {
    VTR_LOG_ERROR("Fatal error occur");
  }
  VTR_LOG("Adding PO Flip-flop models\n");
  std::vector<std::string> po_scff_names;
  for (auto curr_scff : ALL_PO_SCFF_NAMES) {
    po_scff_names.push_back(std::string(curr_scff));
  }
  num_err += add_vpr_arch_primitive_ff(arch_gen, po_scff_names, std::string(PHYSICAL_PO_SCFF_NAME));
  if (num_err) {
    VTR_LOG_ERROR("Fatal error occur");
  }

  VTR_LOG("Adding clock buffer models\n");
  num_err += add_vpr_arch_primitive_ckbuf(arch_gen);
  if (num_err) {
    VTR_LOG_ERROR("Fatal error occur");
  }

  return num_err ? openfpga::CMD_EXEC_FATAL_ERROR : openfpga::CMD_EXEC_SUCCESS;
}

}  // end namespace MOSOFA
