-- (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of AMD and is protected under U.S. and international copyright
-- and other intellectual property laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- AMD, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) AMD shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or AMD had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- AMD products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of AMD products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.
-- IP VLNV: xilinx.com:ip:ddr4:2.2
-- IP Revision: 28

-- The following code must appear in the VHDL architecture header.

------------- Begin Cut here for COMPONENT Declaration ------ COMP_TAG
COMPONENT ddr4_0
  PORT (
    c0_init_calib_complete : OUT STD_LOGIC;
    dbg_clk : OUT STD_LOGIC;
    c0_sys_clk_p : IN STD_LOGIC;
    c0_sys_clk_n : IN STD_LOGIC;
    dbg_rd_data_cmp : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    dbg_expected_data : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    dbg_cal_seq : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    dbg_cal_seq_cnt : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    dbg_cal_seq_rd_cnt : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    dbg_rd_valid : OUT STD_LOGIC;
    dbg_cmp_byte : OUT STD_LOGIC_VECTOR(5 DOWNTO 0);
    dbg_rd_data : OUT STD_LOGIC_VECTOR(63 DOWNTO 0);
    dbg_cplx_config : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    dbg_cplx_status : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    dbg_io_address : OUT STD_LOGIC_VECTOR(27 DOWNTO 0);
    dbg_pllGate : OUT STD_LOGIC;
    dbg_phy2clb_fixdly_rdy_low : OUT STD_LOGIC_VECTOR(19 DOWNTO 0);
    dbg_phy2clb_fixdly_rdy_upp : OUT STD_LOGIC_VECTOR(19 DOWNTO 0);
    dbg_phy2clb_phy_rdy_low : OUT STD_LOGIC_VECTOR(19 DOWNTO 0);
    dbg_phy2clb_phy_rdy_upp : OUT STD_LOGIC_VECTOR(19 DOWNTO 0);
    cal_r0_status : OUT STD_LOGIC_VECTOR(127 DOWNTO 0);
    cal_post_status : OUT STD_LOGIC_VECTOR(8 DOWNTO 0);
    dbg_bus : OUT STD_LOGIC_VECTOR(511 DOWNTO 0);
    c0_ddr4_adr : OUT STD_LOGIC_VECTOR(16 DOWNTO 0);
    c0_ddr4_ba : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    c0_ddr4_cke : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    c0_ddr4_cs_n : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    c0_ddr4_dm_dbi_n : INOUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    c0_ddr4_dq : INOUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    c0_ddr4_dqs_c : INOUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    c0_ddr4_dqs_t : INOUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    c0_ddr4_odt : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    c0_ddr4_bg : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    c0_ddr4_reset_n : OUT STD_LOGIC;
    c0_ddr4_act_n : OUT STD_LOGIC;
    c0_ddr4_ck_c : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    c0_ddr4_ck_t : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    c0_ddr4_ui_clk : OUT STD_LOGIC;
    c0_ddr4_ui_clk_sync_rst : OUT STD_LOGIC;
    c0_ddr4_app_en : IN STD_LOGIC;
    c0_ddr4_app_hi_pri : IN STD_LOGIC;
    c0_ddr4_app_wdf_end : IN STD_LOGIC;
    c0_ddr4_app_wdf_wren : IN STD_LOGIC;
    c0_ddr4_app_rd_data_end : OUT STD_LOGIC;
    c0_ddr4_app_rd_data_valid : OUT STD_LOGIC;
    c0_ddr4_app_rdy : OUT STD_LOGIC;
    c0_ddr4_app_wdf_rdy : OUT STD_LOGIC;
    c0_ddr4_app_addr : IN STD_LOGIC_VECTOR(27 DOWNTO 0);
    c0_ddr4_app_cmd : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    c0_ddr4_app_wdf_data : IN STD_LOGIC_VECTOR(127 DOWNTO 0);
    c0_ddr4_app_wdf_mask : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    c0_ddr4_app_rd_data : OUT STD_LOGIC_VECTOR(127 DOWNTO 0);
    traffic_error : IN STD_LOGIC_VECTOR(127 DOWNTO 0);
    traffic_wr_done : IN STD_LOGIC;
    traffic_status_err_bit_valid : IN STD_LOGIC;
    traffic_status_err_type_valid : IN STD_LOGIC;
    traffic_status_err_type : IN STD_LOGIC;
    traffic_status_done : IN STD_LOGIC;
    traffic_status_watch_dog_hang : IN STD_LOGIC;
    win_start : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    traffic_clr_error : OUT STD_LOGIC;
    traffic_start : OUT STD_LOGIC;
    traffic_rst : OUT STD_LOGIC;
    traffic_err_chk_en : OUT STD_LOGIC;
    traffic_instr_addr_mode : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    traffic_instr_data_mode : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    traffic_instr_rw_mode : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    traffic_instr_rw_submode : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    traffic_instr_num_of_iter : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    traffic_instr_nxt_instr : OUT STD_LOGIC_VECTOR(5 DOWNTO 0);
    win_status : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    addn_ui_clkout1 : OUT STD_LOGIC;
    sys_rst : IN STD_LOGIC 
  );
END COMPONENT;
-- COMP_TAG_END ------ End COMPONENT Declaration ------------

-- The following code must appear in the VHDL architecture
-- body. Substitute your own instance name and net names.

------------- Begin Cut here for INSTANTIATION Template ----- INST_TAG
your_instance_name : ddr4_0
  PORT MAP (
    c0_init_calib_complete => c0_init_calib_complete,
    dbg_clk => dbg_clk,
    c0_sys_clk_p => c0_sys_clk_p,
    c0_sys_clk_n => c0_sys_clk_n,
    dbg_rd_data_cmp => dbg_rd_data_cmp,
    dbg_expected_data => dbg_expected_data,
    dbg_cal_seq => dbg_cal_seq,
    dbg_cal_seq_cnt => dbg_cal_seq_cnt,
    dbg_cal_seq_rd_cnt => dbg_cal_seq_rd_cnt,
    dbg_rd_valid => dbg_rd_valid,
    dbg_cmp_byte => dbg_cmp_byte,
    dbg_rd_data => dbg_rd_data,
    dbg_cplx_config => dbg_cplx_config,
    dbg_cplx_status => dbg_cplx_status,
    dbg_io_address => dbg_io_address,
    dbg_pllGate => dbg_pllGate,
    dbg_phy2clb_fixdly_rdy_low => dbg_phy2clb_fixdly_rdy_low,
    dbg_phy2clb_fixdly_rdy_upp => dbg_phy2clb_fixdly_rdy_upp,
    dbg_phy2clb_phy_rdy_low => dbg_phy2clb_phy_rdy_low,
    dbg_phy2clb_phy_rdy_upp => dbg_phy2clb_phy_rdy_upp,
    cal_r0_status => cal_r0_status,
    cal_post_status => cal_post_status,
    dbg_bus => dbg_bus,
    c0_ddr4_adr => c0_ddr4_adr,
    c0_ddr4_ba => c0_ddr4_ba,
    c0_ddr4_cke => c0_ddr4_cke,
    c0_ddr4_cs_n => c0_ddr4_cs_n,
    c0_ddr4_dm_dbi_n => c0_ddr4_dm_dbi_n,
    c0_ddr4_dq => c0_ddr4_dq,
    c0_ddr4_dqs_c => c0_ddr4_dqs_c,
    c0_ddr4_dqs_t => c0_ddr4_dqs_t,
    c0_ddr4_odt => c0_ddr4_odt,
    c0_ddr4_bg => c0_ddr4_bg,
    c0_ddr4_reset_n => c0_ddr4_reset_n,
    c0_ddr4_act_n => c0_ddr4_act_n,
    c0_ddr4_ck_c => c0_ddr4_ck_c,
    c0_ddr4_ck_t => c0_ddr4_ck_t,
    c0_ddr4_ui_clk => c0_ddr4_ui_clk,
    c0_ddr4_ui_clk_sync_rst => c0_ddr4_ui_clk_sync_rst,
    c0_ddr4_app_en => c0_ddr4_app_en,
    c0_ddr4_app_hi_pri => c0_ddr4_app_hi_pri,
    c0_ddr4_app_wdf_end => c0_ddr4_app_wdf_end,
    c0_ddr4_app_wdf_wren => c0_ddr4_app_wdf_wren,
    c0_ddr4_app_rd_data_end => c0_ddr4_app_rd_data_end,
    c0_ddr4_app_rd_data_valid => c0_ddr4_app_rd_data_valid,
    c0_ddr4_app_rdy => c0_ddr4_app_rdy,
    c0_ddr4_app_wdf_rdy => c0_ddr4_app_wdf_rdy,
    c0_ddr4_app_addr => c0_ddr4_app_addr,
    c0_ddr4_app_cmd => c0_ddr4_app_cmd,
    c0_ddr4_app_wdf_data => c0_ddr4_app_wdf_data,
    c0_ddr4_app_wdf_mask => c0_ddr4_app_wdf_mask,
    c0_ddr4_app_rd_data => c0_ddr4_app_rd_data,
    traffic_error => traffic_error,
    traffic_wr_done => traffic_wr_done,
    traffic_status_err_bit_valid => traffic_status_err_bit_valid,
    traffic_status_err_type_valid => traffic_status_err_type_valid,
    traffic_status_err_type => traffic_status_err_type,
    traffic_status_done => traffic_status_done,
    traffic_status_watch_dog_hang => traffic_status_watch_dog_hang,
    win_start => win_start,
    traffic_clr_error => traffic_clr_error,
    traffic_start => traffic_start,
    traffic_rst => traffic_rst,
    traffic_err_chk_en => traffic_err_chk_en,
    traffic_instr_addr_mode => traffic_instr_addr_mode,
    traffic_instr_data_mode => traffic_instr_data_mode,
    traffic_instr_rw_mode => traffic_instr_rw_mode,
    traffic_instr_rw_submode => traffic_instr_rw_submode,
    traffic_instr_num_of_iter => traffic_instr_num_of_iter,
    traffic_instr_nxt_instr => traffic_instr_nxt_instr,
    win_status => win_status,
    addn_ui_clkout1 => addn_ui_clkout1,
    sys_rst => sys_rst
  );
-- INST_TAG_END ------ End INSTANTIATION Template ---------

-- You must compile the wrapper file ddr4_0.vhd when simulating
-- the core, ddr4_0. When compiling the wrapper file, be sure to
-- reference the VHDL simulation library.



