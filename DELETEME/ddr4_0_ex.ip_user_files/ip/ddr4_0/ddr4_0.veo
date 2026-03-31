// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.

// IP VLNV: xilinx.com:ip:ddr4:2.2
// IP Revision: 28

// The following must be inserted into your Verilog file for this
// core to be instantiated. Change the instance name and port connections
// (in parentheses) to your own signal names.

//----------- Begin Cut here for INSTANTIATION Template ---// INST_TAG
ddr4_0 your_instance_name (
  .c0_init_calib_complete(c0_init_calib_complete),                // output wire c0_init_calib_complete
  .dbg_clk(dbg_clk),                                              // output wire dbg_clk
  .c0_sys_clk_p(c0_sys_clk_p),                                    // input wire c0_sys_clk_p
  .c0_sys_clk_n(c0_sys_clk_n),                                    // input wire c0_sys_clk_n
  .dbg_rd_data_cmp(dbg_rd_data_cmp),                              // output wire [63 : 0] dbg_rd_data_cmp
  .dbg_expected_data(dbg_expected_data),                          // output wire [63 : 0] dbg_expected_data
  .dbg_cal_seq(dbg_cal_seq),                                      // output wire [2 : 0] dbg_cal_seq
  .dbg_cal_seq_cnt(dbg_cal_seq_cnt),                              // output wire [31 : 0] dbg_cal_seq_cnt
  .dbg_cal_seq_rd_cnt(dbg_cal_seq_rd_cnt),                        // output wire [7 : 0] dbg_cal_seq_rd_cnt
  .dbg_rd_valid(dbg_rd_valid),                                    // output wire dbg_rd_valid
  .dbg_cmp_byte(dbg_cmp_byte),                                    // output wire [5 : 0] dbg_cmp_byte
  .dbg_rd_data(dbg_rd_data),                                      // output wire [63 : 0] dbg_rd_data
  .dbg_cplx_config(dbg_cplx_config),                              // output wire [15 : 0] dbg_cplx_config
  .dbg_cplx_status(dbg_cplx_status),                              // output wire [1 : 0] dbg_cplx_status
  .dbg_io_address(dbg_io_address),                                // output wire [27 : 0] dbg_io_address
  .dbg_pllGate(dbg_pllGate),                                      // output wire dbg_pllGate
  .dbg_phy2clb_fixdly_rdy_low(dbg_phy2clb_fixdly_rdy_low),        // output wire [19 : 0] dbg_phy2clb_fixdly_rdy_low
  .dbg_phy2clb_fixdly_rdy_upp(dbg_phy2clb_fixdly_rdy_upp),        // output wire [19 : 0] dbg_phy2clb_fixdly_rdy_upp
  .dbg_phy2clb_phy_rdy_low(dbg_phy2clb_phy_rdy_low),              // output wire [19 : 0] dbg_phy2clb_phy_rdy_low
  .dbg_phy2clb_phy_rdy_upp(dbg_phy2clb_phy_rdy_upp),              // output wire [19 : 0] dbg_phy2clb_phy_rdy_upp
  .cal_r0_status(cal_r0_status),                                  // output wire [127 : 0] cal_r0_status
  .cal_post_status(cal_post_status),                              // output wire [8 : 0] cal_post_status
  .dbg_bus(dbg_bus),                                              // output wire [511 : 0] dbg_bus
  .c0_ddr4_adr(c0_ddr4_adr),                                      // output wire [16 : 0] c0_ddr4_adr
  .c0_ddr4_ba(c0_ddr4_ba),                                        // output wire [1 : 0] c0_ddr4_ba
  .c0_ddr4_cke(c0_ddr4_cke),                                      // output wire [0 : 0] c0_ddr4_cke
  .c0_ddr4_cs_n(c0_ddr4_cs_n),                                    // output wire [0 : 0] c0_ddr4_cs_n
  .c0_ddr4_dm_dbi_n(c0_ddr4_dm_dbi_n),                            // inout wire [1 : 0] c0_ddr4_dm_dbi_n
  .c0_ddr4_dq(c0_ddr4_dq),                                        // inout wire [15 : 0] c0_ddr4_dq
  .c0_ddr4_dqs_c(c0_ddr4_dqs_c),                                  // inout wire [1 : 0] c0_ddr4_dqs_c
  .c0_ddr4_dqs_t(c0_ddr4_dqs_t),                                  // inout wire [1 : 0] c0_ddr4_dqs_t
  .c0_ddr4_odt(c0_ddr4_odt),                                      // output wire [0 : 0] c0_ddr4_odt
  .c0_ddr4_bg(c0_ddr4_bg),                                        // output wire [0 : 0] c0_ddr4_bg
  .c0_ddr4_reset_n(c0_ddr4_reset_n),                              // output wire c0_ddr4_reset_n
  .c0_ddr4_act_n(c0_ddr4_act_n),                                  // output wire c0_ddr4_act_n
  .c0_ddr4_ck_c(c0_ddr4_ck_c),                                    // output wire [0 : 0] c0_ddr4_ck_c
  .c0_ddr4_ck_t(c0_ddr4_ck_t),                                    // output wire [0 : 0] c0_ddr4_ck_t
  .c0_ddr4_ui_clk(c0_ddr4_ui_clk),                                // output wire c0_ddr4_ui_clk
  .c0_ddr4_ui_clk_sync_rst(c0_ddr4_ui_clk_sync_rst),              // output wire c0_ddr4_ui_clk_sync_rst
  .c0_ddr4_app_en(c0_ddr4_app_en),                                // input wire c0_ddr4_app_en
  .c0_ddr4_app_hi_pri(c0_ddr4_app_hi_pri),                        // input wire c0_ddr4_app_hi_pri
  .c0_ddr4_app_wdf_end(c0_ddr4_app_wdf_end),                      // input wire c0_ddr4_app_wdf_end
  .c0_ddr4_app_wdf_wren(c0_ddr4_app_wdf_wren),                    // input wire c0_ddr4_app_wdf_wren
  .c0_ddr4_app_rd_data_end(c0_ddr4_app_rd_data_end),              // output wire c0_ddr4_app_rd_data_end
  .c0_ddr4_app_rd_data_valid(c0_ddr4_app_rd_data_valid),          // output wire c0_ddr4_app_rd_data_valid
  .c0_ddr4_app_rdy(c0_ddr4_app_rdy),                              // output wire c0_ddr4_app_rdy
  .c0_ddr4_app_wdf_rdy(c0_ddr4_app_wdf_rdy),                      // output wire c0_ddr4_app_wdf_rdy
  .c0_ddr4_app_addr(c0_ddr4_app_addr),                            // input wire [27 : 0] c0_ddr4_app_addr
  .c0_ddr4_app_cmd(c0_ddr4_app_cmd),                              // input wire [2 : 0] c0_ddr4_app_cmd
  .c0_ddr4_app_wdf_data(c0_ddr4_app_wdf_data),                    // input wire [127 : 0] c0_ddr4_app_wdf_data
  .c0_ddr4_app_wdf_mask(c0_ddr4_app_wdf_mask),                    // input wire [15 : 0] c0_ddr4_app_wdf_mask
  .c0_ddr4_app_rd_data(c0_ddr4_app_rd_data),                      // output wire [127 : 0] c0_ddr4_app_rd_data
  .traffic_error(traffic_error),                                  // input wire [127 : 0] traffic_error
  .traffic_wr_done(traffic_wr_done),                              // input wire traffic_wr_done
  .traffic_status_err_bit_valid(traffic_status_err_bit_valid),    // input wire traffic_status_err_bit_valid
  .traffic_status_err_type_valid(traffic_status_err_type_valid),  // input wire traffic_status_err_type_valid
  .traffic_status_err_type(traffic_status_err_type),              // input wire traffic_status_err_type
  .traffic_status_done(traffic_status_done),                      // input wire traffic_status_done
  .traffic_status_watch_dog_hang(traffic_status_watch_dog_hang),  // input wire traffic_status_watch_dog_hang
  .win_start(win_start),                                          // input wire [3 : 0] win_start
  .traffic_clr_error(traffic_clr_error),                          // output wire traffic_clr_error
  .traffic_start(traffic_start),                                  // output wire traffic_start
  .traffic_rst(traffic_rst),                                      // output wire traffic_rst
  .traffic_err_chk_en(traffic_err_chk_en),                        // output wire traffic_err_chk_en
  .traffic_instr_addr_mode(traffic_instr_addr_mode),              // output wire [3 : 0] traffic_instr_addr_mode
  .traffic_instr_data_mode(traffic_instr_data_mode),              // output wire [3 : 0] traffic_instr_data_mode
  .traffic_instr_rw_mode(traffic_instr_rw_mode),                  // output wire [3 : 0] traffic_instr_rw_mode
  .traffic_instr_rw_submode(traffic_instr_rw_submode),            // output wire [1 : 0] traffic_instr_rw_submode
  .traffic_instr_num_of_iter(traffic_instr_num_of_iter),          // output wire [31 : 0] traffic_instr_num_of_iter
  .traffic_instr_nxt_instr(traffic_instr_nxt_instr),              // output wire [5 : 0] traffic_instr_nxt_instr
  .win_status(win_status),                                        // output wire [31 : 0] win_status
  .addn_ui_clkout1(addn_ui_clkout1),                              // output wire addn_ui_clkout1
  .sys_rst(sys_rst)                                              // input wire sys_rst
);
// INST_TAG_END ------ End INSTANTIATION Template ---------

// You must compile the wrapper file ddr4_0.v when simulating
// the core, ddr4_0. When compiling the wrapper file, be sure to
// reference the Verilog simulation library.

