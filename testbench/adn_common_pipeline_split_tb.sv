/*

|TEST CASE           |	DATE      |	AUTHOR                 | DESCRIPTION                                                                           |
|--------------------|------------|------------------------|---------------------------------------------------------------------------------------|
|TC_RST_01	         | 2026-08-10 |	Annim Jannat           |	Asynchronous reset assertion with no active transfer                                 |
|TC_RST_02	         | 2026-08-10 |	Annim Jannat           |	Asynchronous reset asserted mid-transfer (valid + both ready)                        |
|TC_RST_03	         | 2026-08-10 |	Annim Jannat           |	Asynchronous reset asserted while stalled (valid high, neither ready)                |
|TC_RST_04	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Reset while primary output is valid                                                  | 
|TC_RST_05	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Reset while secondary output is valid                                                |
|TC_RST_06	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Reset while both downstream interfaces are not ready                                 |
|TC_RST_07	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Reset while synchronous clear is asserted                                            |
|TC_RST_08	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Reset while input valid is continuously asserted                                     |
|TC_RST_09	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Reset and release followed by immediate new transaction                              |
|TC_CLR_01	         | 2026-08-31 |	Ahasan Ullah Khalid    |	Synchronous clear assertion on idle pipeline                                         |
|TC_CLR_02	         | 2026-08-31 |	Ahasan Ullah Khalid    |	Synchronous clear asserted while stalled (data flushed, valid dropped)               |
|TC_CLR_03	         | 2026-08-31 |	Ahasan Ullah Khalid    |	Clear asserted simultaneously with upstream valid input                              |
|TC_CLR_04	         | 2026-08-31 |	Ahasan Ullah Khalid    |	1-cycle clear pulse recovery with immediate valid transaction next cycle             |
|TC_CLR_05	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Clear asserted while both downstream interfaces are not ready and input valid is low |
|TC_CLR_06	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Clear asserted while primary ready is high and secondary ready is low                |
|TC_CLR_07	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Clear asserted while primary ready is low and secondary ready is high                |
|TC_CLR_08	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Clear asserted while both downstream interfaces are ready and input valid is high    |
|TC_CLR_09	         | 2026-12-14 |	Md. Sakib Hasan Shawon |	Consecutive clear cycles while input valid remains high                              |
|TC_BASIC_01	       | 2026-08-10 |	Annim Jannat           |	Single-beat transfer with both downstream interfaces ready                           |
|TC_BASIC_02	       | 2026-08-10 |	Annim Jannat           |	Back-to-back multi-beat transfer, both downstreams always ready                      |
|TC_PRI_ONLY_01	     | 2026-08-10 |	Annim Jannat           |	Primary ready / secondary not ready - secondary starvation check                     |
|TC_SEC_ONLY_01	     | 2026-08-10 |	Annim Jannat           |	Secondary ready / primary not ready - primary starvation check                       |
|TC_PRI_PRIORITY_01	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify primary priority when both primary and secondary are ready                    |
|TC_PRI_PRIORITY_02	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify secondary valid deassertion when primary becomes ready                        |
|TC_PRI_PRIORITY_03	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Primary ready assertion while secondary is already holding valid data                |
|TC_PRI_PRIORITY_04	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Primary ready deassertion after a secondary priority-drop event                      |
|TC_PRI_PRIORITY_05	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Repeated primary-ready toggling while data is pending                                |
|TC_SEC_PRIORITY_01	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify secondary output transfer when primary is not ready                           |
|TC_SEC_PRIORITY_02	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify secondary output behavior when primary ready toggles from low to high         |
|TC_SEC_PRIORITY_03	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify secondary output behavior when primary ready toggles from high to low         |
|TC_BOTH_READY_01	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify simultaneous primary and secondary ready assertion                            |
|TC_HANDSHAKE_01	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Input valid asserted while input ready is low                                        |
|TC_HANDSHAKE_02	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Input valid remains high for multiple cycles                                         |
|TC_HANDSHAKE_03	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Input valid deasserts immediately after successful handshake                         |
|TC_HANDSHAKE_04	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Input valid asserted during the same cycle input ready becomes high                  |
|TC_HANDSHAKE_05	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Input valid remains high during consecutive ready cycles                             |
|TC_HANDSHAKE_06	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Input data changes while input valid is low                                          |
|TC_HANDSHAKE_07	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Input data remains stable while input ready is low                                   |
|TC_NONE_READY_01	   | 2026-08-10 |	Annim Jannat           |	Neither ready initially, then primary alone becomes ready                            |
|TC_NONE_READY_02	   | 2026-08-10 |	Annim Jannat           |	Directed test of documented priority-drop: neither ready, then both ready            |
|TC_STALL_VALID_01	 | 2026-08-10 |	Annim Jannat           |	Upstream valid de-asserted mid-stall before either downstream is ready               |
|TC_THROUGHPUT_01	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Continuous input transactions with both outputs ready                                |
|TC_THROUGHPUT_02	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Continuous input transactions with primary only ready                                |
|TC_THROUGHPUT_03	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Continuous input transactions with secondary only ready                              |
|TC_THROUGHPUT_04	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Continuous input transactions with alternating ready signals                         |
|TC_THROUGHPUT_05	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify maximum input acceptance rate                                                 |
|TC_THROUGHPUT_06	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify input acceptance immediately after downstream consumption                     |
|TC_READY_TOGGLE_01	 | 2026-08-10 |	Annim Jannat           |	Valid held constant while both downstream readies toggle independently               |
|TC_WIDTH_ONES_01	   | 2026-08-10 |	Annim Jannat           |	Data integrity check with all-ones (max value) data pattern                          |
|TC_WIDTH_ZEROS_01	 | 2026-08-10 |	Annim Jannat           |	Data integrity check with all-zeros data pattern                                     |
|TC_DATA_HOLD_01	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify data retention when both downstream interfaces are not ready                  |
|TC_DATA_HOLD_02	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify stored data remains unchanged during multiple stall cycles                    |
|TC_DATA_HOLD_03	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify stored data changes correctly after the previous transaction is consumed      |
|TC_DATA_HOLD_04	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify consecutive identical data transactions                                       |
|TC_DATA_HOLD_05	   | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify consecutive different data transactions                                       |
|TC_DATA_PATTERN_01	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Data integrity check with alternating 10101010 pattern                               |
|TC_DATA_PATTERN_02	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Data integrity check with alternating 01010101 pattern                               |
|TC_DATA_PATTERN_03	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Data integrity check with walking-one pattern                                        |
|TC_DATA_PATTERN_04	 | 2026-12-14 |	Md. Sakib Hasan Shawon |	Data integrity check with walking-zero pattern                                       |
|TC_STALL_01	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Stall both downstream interfaces for one cycle                                       |
|TC_STALL_02	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Stall both downstream interfaces for multiple consecutive cycles                     |
|TC_STALL_03	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Release primary ready while secondary remains not ready                              |
|TC_STALL_04	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Release secondary ready while primary remains not ready                              |
|TC_STALL_05	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Toggle both ready signals during a pending transaction                               |
|TC_STALL_06	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Keep input valid high throughout downstream stall                                    |
|TC_STALL_07	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Deassert input valid during downstream stall                                         |
|TC_STALL_08	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Verify immediate pipeline recovery after stall release                               |
|TC_BACK2BACK_STRESS | 2026-08-10 |	Annim Jannat           |	Continuous input stream with independently toggling downstream readies               |
|TC_RANDOM_01	       | 2026-08-10 |	Annim Jannat           |	Fully randomized valid/ready/data/clear stress test over many cycles                 |
|TC_RANDOM_02	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Random input data with fixed downstream ready signals                                |
|TC_RANDOM_03	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Random downstream ready signals with continuous input valid                          |
|TC_RANDOM_04	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Random clear assertion during active transactions                                    |
|TC_RANDOM_05	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Random reset assertion during active transactions                                    |
|TC_RANDOM_06	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Random combination of input valid, primary ready, and secondary ready                |
|TC_RANDOM_07	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Random clear and ready combinations with pending data                                |
|TC_STRESS_01	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Long-duration continuous traffic with random stalls                                  |
|TC_STRESS_02	       | 2026-12-14 |	Md. Sakib Hasan Shawon |	Repeated clear, stall, and recovery combinations                                     |
|TC_ALL	             | 2026-12-14 |	Md. Sakib Hasan Shawon |	Default regression suite executing all test scenarios sequentially                   |                             |

| REVISION   | DATE       | AUTHOR                     | DESCRIPTION                                                                  |
|------------|------------|----------------------------|------------------------------------------------------------------------------|
| 0.1        | 2026-08-10 | Annim Jannat               | Initial version                                                              |
| 1.0        | 2026-08-11 | Annim Jannat               | Stable release                                                               |
| 1.1        | 2026-08-31 | Ahasan Ullah Khalid        | Added clear_i signal support, reference model updates, and clear testcases   |
| 1.2        | 2026-09-13 | Annim Jannat               | Added functional coverage covergroup and sampling                            |
| 1.3        | 2026-09-13 | Annim Jannat               | (superseded by 1.4) reference model rewritten as hold-on-stall - wrong       |
| 1.4        | 2026-09-13 | Annim Jannat               | Reference model rewritten to exactly mirror adn_common_pipeline RTL          |

Author : Annim Jannat (jannatannim@gmail.com)
This file is part of adnsemicon/adn_common
Copyright (c) 2026 ADN Semiconductors
Licensed under the MIT License
See LICENSE file in the project root for full license information

*/

module adn_common_pipeline_split_tb;

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // IMPORTS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  `include "vip/adn_common_tb_headers.sv"

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // LOCALPARAMS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  localparam time CLKPeriod = 10ns;
  localparam int DATA_WIDTH = 8;

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // TYPEDEFS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  covergroup cg_pipeline_split with function sample (
      input logic                      clr,
      input logic                      in_valid,
      input logic                      in_ready,
      input logic                      pri_ready,
      input logic                      sec_ready,
      input logic                      pri_valid,
      input logic                      sec_valid,
      input logic [DATA_WIDTH-1:0]     din
  );

    option.per_instance = 1;

    clear_cp: coverpoint clr {
      bins clear_inactive = {1'b0};
      bins clear_active   = {1'b1};
    }

    in_valid_cp: coverpoint in_valid {
      bins invalid = {1'b0};
      bins valid   = {1'b1};
    }

    in_ready_cp: coverpoint in_ready {
      bins not_ready = {1'b0};
      bins ready     = {1'b1};
    }

    pri_ready_cp: coverpoint pri_ready {
      bins not_ready = {1'b0};
      bins ready     = {1'b1};
    }

    sec_ready_cp: coverpoint sec_ready {
      bins not_ready = {1'b0};
      bins ready     = {1'b1};
    }

    pri_valid_cp: coverpoint pri_valid {
      bins invalid = {1'b0};
      bins valid   = {1'b1};
    }

    sec_valid_cp: coverpoint sec_valid {
      bins invalid = {1'b0};
      bins valid   = {1'b1};
    }

    din_cp: coverpoint din {
      bins zeros  = {'0};
      bins ones   = {{DATA_WIDTH{1'b1}}};
      bins others = default;
    }

    // both downstream ready combinations (idle / primary-only / secondary-only / both)
    ready_combo_cross: cross pri_ready_cp, sec_ready_cp;

    // input handshake combinations
    handshake_cross: cross in_valid_cp, in_ready_cp;

    // documented secondary priority-drop scenario: primary ready while secondary held valid
    priority_drop_cross: cross pri_ready_cp, sec_valid_cp;

  endgroup

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // SIGNALS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  logic                         clk;
  logic                         arst_n;
  logic                         clear;

  // Upstream (input) interface
  logic        [DATA_WIDTH-1:0] data_in;
  logic                         data_in_valid;
  logic                         data_in_ready;

  // Downstream - primary
  logic        [DATA_WIDTH-1:0] data_out_primary;
  logic                         data_out_primary_valid;
  logic                         data_out_primary_ready;

  // Downstream - secondary
  logic        [DATA_WIDTH-1:0] data_out_secondary;
  logic                         data_out_secondary_valid;
  logic                         data_out_secondary_ready;

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // VARIABLES
  //////////////////////////////////////////////////////////////////////////////////////////////////

  logic                         ref_is_full;
  logic        [DATA_WIDTH-1:0] ref_data_reg;

  logic                         exp_secondary_valid_dly;
  logic                         primary_ready_dly;
  logic                         secondary_ready_dly;

  int unsigned                  drop_event_count;
  int unsigned                  primary_xfer_count;
  int unsigned                  secondary_xfer_count;

  cg_pipeline_split              cg_pipeline_split_cov = new();

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // RTLS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  adn_common_pipeline_split #(
      .DATA_WIDTH(DATA_WIDTH)
  ) u_dut (
      .arst_ni(arst_n),
      .clk_i  (clk),

      .clear_i(clear),

      .data_in_i      (data_in),
      .data_in_valid_i(data_in_valid),
      .data_in_ready_o(data_in_ready),

      .data_out_secondary_o      (data_out_secondary),
      .data_out_secondary_valid_o(data_out_secondary_valid),
      .data_out_secondary_ready_i(data_out_secondary_ready),

      .data_out_primary_o      (data_out_primary),
      .data_out_primary_valid_o(data_out_primary_valid),
      .data_out_primary_ready_i(data_out_primary_ready)
  );

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // METHODS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  task automatic pulse_reset(input time low_time);
    arst_n <= '0;
    #(low_time);
    arst_n <= '1;
  endtask

  task automatic apply_reset();
    #100ns;
    arst_n                   <= '0;
    clear                    <= '0;
    data_in                  <= '0;
    data_in_valid            <= '0;
    data_out_primary_ready   <= '0;
    data_out_secondary_ready <= '0;
    ref_is_full              <= '0;
    ref_data_reg             <= '0;
    exp_secondary_valid_dly  <= '0;
    primary_ready_dly        <= '0;
    secondary_ready_dly      <= '0;
    drop_event_count         <= '0;
    primary_xfer_count       <= '0;
    secondary_xfer_count     <= '0;
    #100ns;
    arst_n <= '1;
    #100ns;
  endtask

  task automatic start_clock();
    fork
      forever #(CLKPeriod / 2) clk <= ~clk;
    join_none
    @(posedge clk);
  endtask

  task automatic drive_clear(input int cycles = 1);
    @(negedge clk);
    clear <= '1;
    repeat (cycles) @(posedge clk);
    @(negedge clk);
    clear <= '0;
  endtask

  task automatic drive_input(input logic [DATA_WIDTH-1:0] data, input logic valid);
    @(negedge clk);
    data_in       <= data;
    data_in_valid <= valid;
    @(posedge clk);
  endtask

  task automatic set_ready(input logic pri_rdy, input logic sec_rdy);
    @(negedge clk);
    data_out_primary_ready   <= pri_rdy;
    data_out_secondary_ready <= sec_rdy;
    @(posedge clk);
  endtask

  task automatic hold_cycles(input int n);
    repeat (n) @(posedge clk);
  endtask

  task automatic start_checking();
    fork
      forever
      @(negedge arst_n) begin
        ref_is_full  <= '0;
        ref_data_reg <= '0;
      end
    join_none

    fork
      forever
      @(posedge clk) begin
        if (arst_n) begin
          // Update reference state at posedge, mirroring adn_common_pipeline exactly
          // (the inner stage instantiated inside adn_common_pipeline_split as u_pl):
          //
          //   data_in_ready_o = is_full ? (data_out_ready_i | clear_i) : arst_ni
          //   is_full_next    = data_in_valid_i ? 1 : (data_out_ready_i ? 0 : is_full)
          //   is_full         <= clear_i ? data_in_valid_i : is_full_next
          //   data_reg        <= data_in_i  whenever (data_in_valid_i & data_in_ready_o)
          //
          // Two subtleties that are easy to miss:
          //  - clear_i ALSO unblocks readiness while full (ready|clear), it isn't only
          //    downstream_ready that can free up the slot.
          //  - clear_i does NOT force-flush when data_in_valid_i is high the same cycle:
          //    is_full becomes data_in_valid_i, so a concurrent valid input is still
          //    captured even while clear is asserted.
          automatic logic downstream_ready = data_out_primary_ready | data_out_secondary_ready;
          // Readiness computed from the state going INTO this edge (pre-update ref_is_full),
          // exactly like the RTL's combinational data_in_ready_o just before the clock edge.
          automatic logic pre_ready = ref_is_full ? (downstream_ready | clear) : 1'b1;
          automatic logic in_accept = data_in_valid & pre_ready;

          if (in_accept) begin
            ref_data_reg <= data_in;
          end

          if (clear) begin
            ref_is_full <= data_in_valid;
          end else begin
            ref_is_full <= data_in_valid ? 1'b1 : (downstream_ready ? 1'b0 : ref_is_full);
          end

          // Verify outputs after combinational logic settles. By this point the nonblocking
          // updates above have taken effect, so ref_is_full/ref_data_reg here are the POST-edge
          // (new) values - matching the DUT's registered outputs at the same point in time.
          #1ns;

          if (arst_n) begin
            automatic logic                  exp_ready;
            automatic logic                  exp_primary_valid;
            automatic logic                  exp_secondary_valid;
            automatic logic [DATA_WIDTH-1:0] exp_data;

            exp_ready = ref_is_full ? (data_out_primary_ready | data_out_secondary_ready | clear)
                : 1'b1;
            exp_primary_valid = ref_is_full;
            exp_secondary_valid = ref_is_full & ~data_out_primary_ready;
            exp_data = ref_data_reg;

            // Check 1: data_in_ready_o
            if (data_in_ready !== exp_ready) begin
              note_case(0);
              $display(
                  "[%s] FAIL [%0t] data_in_ready_o mismatch: exp=%b got=%b (is_full=%b pri_rdy=%b sec_rdy=%b clear=%b)",
                  test_name, $realtime, exp_ready, data_in_ready, ref_is_full,
                  data_out_primary_ready, data_out_secondary_ready, clear);
            end else begin
              note_case(1);
            end

            // Check 2: primary_valid_o
            if (data_out_primary_valid !== exp_primary_valid) begin
              note_case(0);
              $display(
                  "[%s] FAIL [%0t] data_out_primary_valid_o mismatch: exp=%b got=%b (clear=%b)",
                  test_name, $realtime, exp_primary_valid, data_out_primary_valid, clear);
            end else begin
              note_case(1);
            end

            // Check 3: secondary_valid_o
            if (data_out_secondary_valid !== exp_secondary_valid) begin
              note_case(0);
              $display(
                  "[%s] FAIL [%0t] data_out_secondary_valid_o mismatch: exp=%b got=%b (clear=%b)",
                  test_name, $realtime, exp_secondary_valid, data_out_secondary_valid, clear);
            end else begin
              note_case(1);
            end

            // Check 4: data integrity
            if (exp_primary_valid && (data_out_primary !== exp_data)) begin
              note_case(0);
              $display("[%s] FAIL [%0t] data_out_primary_o mismatch: exp=%0h got=%0h", test_name,
                       $realtime, exp_data, data_out_primary);
            end else if (exp_primary_valid) begin
              note_case(1);
            end

            if (exp_secondary_valid && (data_out_secondary !== exp_data)) begin
              note_case(0);
              $display("[%s] FAIL [%0t] data_out_secondary_o mismatch: exp=%0h got=%0h", test_name,
                       $realtime, exp_data, data_out_secondary);
            end else if (exp_secondary_valid) begin
              note_case(1);
            end

            if (data_out_primary_valid && data_out_primary_ready) begin
              primary_xfer_count <= primary_xfer_count + 1;
            end
            if (data_out_secondary_valid && data_out_secondary_ready) begin
              secondary_xfer_count <= secondary_xfer_count + 1;
            end

            if (exp_secondary_valid_dly && data_out_primary_ready && ref_is_full && !exp_secondary_valid) begin
              drop_event_count <= drop_event_count + 1;
              $display(
                  "[%s] INFO [%0t] Observed documented SECONDARY priority-drop event (count=%0d)",
                  test_name, $realtime, drop_event_count + 1);
            end

            exp_secondary_valid_dly <= exp_secondary_valid;
            primary_ready_dly       <= data_out_primary_ready;
            secondary_ready_dly     <= data_out_secondary_ready;
          end
        end
      end
    join_none
  endtask

  task automatic start_coverage();
    fork
      forever
      @(posedge clk) begin
        if (arst_n) begin
          cg_pipeline_split_cov.sample(clear, data_in_valid, data_in_ready, data_out_primary_ready,
                                        data_out_secondary_ready, data_out_primary_valid,
                                        data_out_secondary_valid, data_in);
        end
      end
    join_none
  endtask

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // TEST CASES
  //////////////////////////////////////////////////////////////////////////////////////////////////

  task automatic run_tc_rst_01();
    apply_reset();
  endtask

  task automatic run_tc_rst_02();
    apply_reset();
    set_ready(1, 1);
    drive_input(8'hA5, 1);
    pulse_reset(CLKPeriod);
    hold_cycles(3);
  endtask

  task automatic run_tc_rst_03();
    apply_reset();
    set_ready(0, 0);
    drive_input(8'h3C, 1);
    hold_cycles(3);
    pulse_reset(CLKPeriod);
    hold_cycles(3);
  endtask

  task automatic run_tc_rst_04();
    apply_reset();

    set_ready(1, 1);

    @(negedge clk);
    data_in       <= 8'hA4;
    data_in_valid <= 1'b1;

    @(posedge clk);

    // Keep input valid HIGH during reset.
    #2ns;
    arst_n <= 1'b0;

    #CLKPeriod;
    arst_n <= 1'b1;

    @(negedge clk);
    data_in_valid <= 1'b0;

    hold_cycles(3);
  endtask

  task automatic run_tc_rst_05();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hA5, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Assert reset between clock edges.
    @(negedge clk);
    #2ns arst_n <= 1'b0;

    #CLKPeriod;
    arst_n <= 1'b1;

    hold_cycles(3);
  endtask

  task automatic run_tc_rst_06();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hA6, 1);

    // Assert reset between clock edges.
    @(negedge clk);
    #2ns arst_n <= 1'b0;

    // Deassert reset before the next active clock edge.
    #3ns arst_n <= 1'b1;

    hold_cycles(3);
  endtask

  task automatic run_tc_rst_07();
    apply_reset();

    set_ready(1, 0);

    drive_input(8'hA7, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Reset while primary is ready.
    #2ns arst_n <= 1'b0;

    #CLKPeriod;
    arst_n <= 1'b1;

    hold_cycles(3);
  endtask

  task automatic run_tc_rst_08();
    apply_reset();

    set_ready(0, 1);

    drive_input(8'hA8, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Reset while secondary is ready.
    #2ns arst_n <= 1'b0;

    #CLKPeriod;
    arst_n <= 1'b1;

    hold_cycles(3);
  endtask

  task automatic run_tc_rst_09();
    apply_reset();

    set_ready(1, 1);

    drive_input(8'hA9, 1);

    // Assert reset.
    @(negedge clk);
    arst_n <= 1'b0;

    #CLKPeriod;
    arst_n <= 1'b1;

    // Send a new transaction after reset release.
    drive_input(8'hB9, 1);
    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_clr_01();
    apply_reset();
    set_ready(1, 1);
    drive_input(8'h00, 0);
    drive_clear(2);
    hold_cycles(3);
  endtask

  task automatic run_tc_clr_02();
    apply_reset();
    set_ready(0, 0);
    drive_input(8'h55, 1);
    drive_input(8'h00, 0);
    hold_cycles(2);
    drive_clear(1);
    hold_cycles(2);
    set_ready(1, 1);
    hold_cycles(3);
  endtask

  task automatic run_tc_clr_03();
    apply_reset();
    set_ready(0, 0);
    @(negedge clk);
    clear         <= '1;
    data_in       <= 8'hAA;
    data_in_valid <= '1;
    @(posedge clk);
    @(negedge clk);
    clear         <= '0;
    data_in_valid <= '0;
    @(posedge clk);
    hold_cycles(3);
  endtask

  task automatic run_tc_clr_04();
    apply_reset();
    set_ready(1, 1);
    drive_input(8'h12, 1);
    drive_clear(1);
    drive_input(8'h34, 1);
    drive_input(8'h00, 0);
    hold_cycles(3);
  endtask

  task automatic run_tc_clr_05();
    apply_reset();

    set_ready(0, 0);

    // Store data in pipeline.
    drive_input(8'hC5, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Clear while pipeline is full and input valid is LOW.
    drive_clear(1);

    hold_cycles(3);
  endtask

  task automatic run_tc_clr_06();
    apply_reset();

    set_ready(1, 0);

    drive_input(8'hC6, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    drive_clear(1);

    hold_cycles(3);
  endtask

  task automatic run_tc_clr_07();
    apply_reset();

    set_ready(0, 1);

    drive_input(8'hC7, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    drive_clear(1);

    hold_cycles(3);
  endtask

  task automatic run_tc_clr_08();
    apply_reset();

    // Initially stall both downstream interfaces.
    set_ready(0, 0);

    drive_input(8'hC8, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Both interfaces become ready.
    set_ready(1, 1);

    // Assert clear with input valid LOW.
    drive_clear(1);

    hold_cycles(3);
  endtask

  task automatic run_tc_clr_09();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hC9, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Assert clear for three consecutive cycles.
    drive_clear(3);

    hold_cycles(3);
  endtask

  task automatic run_tc_basic_01();
    apply_reset();
    set_ready(1, 1);
    drive_input(8'h11, 1);
    drive_input(8'h00, 0);
    hold_cycles(3);
  endtask

  task automatic run_tc_basic_02();
    apply_reset();
    set_ready(1, 1);
    drive_input(8'h01, 1);
    drive_input(8'h02, 1);
    drive_input(8'h03, 1);
    drive_input(8'h04, 1);
    drive_input(8'h00, 0);
    hold_cycles(3);
  endtask

  task automatic run_tc_pri_only_01();
    apply_reset();
    set_ready(1, 0);
    drive_input(8'h5A, 1);
    hold_cycles(4);
    drive_input(8'h00, 0);
    hold_cycles(2);
  endtask

  task automatic run_tc_sec_only_01();
    apply_reset();
    set_ready(0, 1);
    drive_input(8'hA6, 1);
    hold_cycles(4);
    drive_input(8'h00, 0);
    hold_cycles(2);
  endtask

  // Verify primary priority when both primary and secondary are ready.
  task automatic run_tc_pri_priority_01();
    apply_reset();

    set_ready(1, 1);

    drive_input(8'hA1, 1);
    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask


  // Verify secondary valid deassertion when primary becomes ready.
  task automatic run_tc_pri_priority_02();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hA2, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Primary becomes ready.
    set_ready(1, 0);

    hold_cycles(3);
  endtask


  // Verify primary ready assertion while secondary is already holding valid data.
  task automatic run_tc_pri_priority_03();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hA3, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Secondary is valid while primary is not ready.
    set_ready(0, 0);

    hold_cycles(2);

    // Assert primary ready.
    set_ready(1, 0);

    hold_cycles(3);
  endtask


  // Verify primary ready deassertion after a secondary priority-drop event.
  task automatic run_tc_pri_priority_04();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hA4, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Primary becomes ready and secondary valid drops.
    set_ready(1, 0);

    hold_cycles(2);

    // Primary ready deasserts again.
    set_ready(0, 0);

    hold_cycles(3);
  endtask


  // Verify repeated primary-ready toggling while data is pending.
  task automatic run_tc_pri_priority_05();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hA5, 1);
    drive_input(8'h00, 0);

    repeat (3) begin
      set_ready(1, 0);
      hold_cycles(1);

      set_ready(0, 0);
      hold_cycles(1);
    end

    set_ready(1, 1);

    hold_cycles(3);
  endtask

  // Verify secondary output transfer when primary is not ready.
  task automatic run_tc_sec_priority_01();
    apply_reset();

    set_ready(0, 1);

    drive_input(8'hB1, 1);
    drive_input(8'h00, 0);

    hold_cycles(4);
  endtask


  // Verify secondary output behavior when primary ready toggles from 0 to 1.
  task automatic run_tc_sec_priority_02();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hB2, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Secondary becomes ready.
    set_ready(0, 1);

    hold_cycles(2);

    // Primary becomes ready.
    set_ready(1, 1);

    hold_cycles(3);
  endtask

  // Verify secondary output behavior when primary ready toggles from 1 to 0.
  task automatic run_tc_sec_priority_03();
    apply_reset();

    set_ready(1, 0);

    drive_input(8'hB3, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Primary ready deasserts.
    set_ready(0, 1);

    hold_cycles(3);
  endtask

  // Verify simultaneous primary and secondary ready assertion.
  task automatic run_tc_both_ready_01();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hC1, 1);

    drive_input(8'h00, 0);

    hold_cycles(2);

    // Both downstream interfaces become ready.
    set_ready(1, 1);

    hold_cycles(3);
  endtask

  task automatic run_tc_handshake_01();
    apply_reset();

    // Fill pipeline while downstream is not ready.
    set_ready(0, 0);
    drive_input(8'h11, 1);

    hold_cycles(3);

    // Keep valid asserted while input ready is low.
    drive_input(8'h22, 1);
    hold_cycles(2);

    // Release downstream stall.
    set_ready(1, 1);

    drive_input(8'h00, 0);
    hold_cycles(3);
  endtask

  task automatic run_tc_handshake_02();
    apply_reset();

    set_ready(1, 1);

    // Keep input valid high for multiple cycles.
    drive_input(8'h21, 1);
    drive_input(8'h22, 1);
    drive_input(8'h23, 1);
    drive_input(8'h24, 1);

    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_handshake_03();
    apply_reset();

    set_ready(1, 1);

    // Assert valid for one successful input handshake.
    drive_input(8'h31, 1);

    // Deassert valid immediately after handshake.
    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_handshake_04();
    apply_reset();

    // First fill the pipeline.
    set_ready(0, 0);
    drive_input(8'h41, 1);

    drive_input(8'h00, 0);
    hold_cycles(2);

    // Assert downstream ready and input valid together.
    @(negedge clk);
    data_out_primary_ready   <= 1'b1;
    data_out_secondary_ready <= 1'b1;
    data_in                  <= 8'h42;
    data_in_valid            <= 1'b1;

    @(posedge clk);

    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_handshake_05();
    apply_reset();

    set_ready(1, 1);

    // Continuous valid across consecutive ready cycles.
    drive_input(8'h51, 1);
    drive_input(8'h52, 1);
    drive_input(8'h53, 1);
    drive_input(8'h54, 1);
    drive_input(8'h55, 1);

    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_handshake_06();
    apply_reset();

    set_ready(1, 1);

    // Change input data while valid remains LOW.
    drive_input(8'h11, 0);
    drive_input(8'h22, 0);
    drive_input(8'h33, 0);
    drive_input(8'h44, 0);
    drive_input(8'h55, 0);

    hold_cycles(2);

    // Now send valid data.
    drive_input(8'h66, 1);
    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_handshake_07();
    apply_reset();

    set_ready(0, 0);

    // Fill pipeline.
    drive_input(8'h77, 1);
    drive_input(8'h00, 0);

    // Keep valid and data stable during input backpressure.
    @(negedge clk);
    data_in       <= 8'h88;
    data_in_valid <= 1'b1;

    repeat (5) begin
      @(posedge clk);
      @(negedge clk);
      data_in       <= 8'h88;
      data_in_valid <= 1'b1;
    end

    // Release downstream stall.
    set_ready(1, 1);

    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_none_ready_01();
    apply_reset();
    set_ready(0, 0);
    drive_input(8'h7E, 1);
    hold_cycles(3);
    set_ready(1, 0);
    hold_cycles(3);
    drive_input(8'h00, 0);
    hold_cycles(2);
  endtask

  task automatic run_tc_none_ready_02();
    apply_reset();
    set_ready(0, 0);
    drive_input(8'hC3, 1);
    hold_cycles(3);
    set_ready(1, 1);
    hold_cycles(3);
    drive_input(8'h00, 0);
    hold_cycles(2);
  endtask

  task automatic run_tc_stall_valid_deassert_01();
    apply_reset();
    set_ready(0, 0);
    drive_input(8'h2D, 1);
    hold_cycles(2);
    drive_input(8'h00, 0);
    hold_cycles(2);
    set_ready(1, 1);
    hold_cycles(2);
  endtask

  task automatic run_tc_throughput_01();
  apply_reset();

  set_ready(1, 1);

  for (int i = 0; i < 20; i++) begin
    drive_input(i[DATA_WIDTH-1:0], 1);
  end

  drive_input(8'h00, 0);

  hold_cycles(5);
endtask

task automatic run_tc_throughput_02();
  apply_reset();

  set_ready(1, 0);

  for (int i = 0; i < 20; i++) begin
    drive_input((8'h20 + i), 1);
  end

  drive_input(8'h00, 0);

  hold_cycles(5);
endtask

task automatic run_tc_throughput_03();
  apply_reset();

  set_ready(0, 1);

  for (int i = 0; i < 20; i++) begin
    drive_input((8'h40 + i), 1);
  end

  drive_input(8'h00, 0);

  hold_cycles(5);
endtask

task automatic run_tc_throughput_04();
  apply_reset();

  for (int i = 0; i < 20; i++) begin

    case (i % 4)
      0: set_ready(1, 0);
      1: set_ready(0, 1);
      2: set_ready(1, 1);
      3: set_ready(0, 0);
    endcase

    drive_input(i[DATA_WIDTH-1:0], 1);

  end

  set_ready(1, 1);

  drive_input(8'h00, 0);

  hold_cycles(5);
endtask

task automatic run_tc_throughput_05();
  apply_reset();

  set_ready(1, 1);

  @(negedge clk);
  data_in_valid <= 1;
  data_in       <= 8'h50;

  for (int i = 0; i < 20; i++) begin
    @(negedge clk);
    data_in <= (8'h50 + i);
  end

  @(negedge clk);
  data_in_valid <= 0;
  data_in       <= 0;

  hold_cycles(5);
endtask

task automatic run_tc_throughput_06();
  apply_reset();

  set_ready(0, 0);

  // First transaction enters pipeline.
  drive_input(8'hA1, 1);

  // Deassert input valid.
  drive_input(8'h00, 0);

  hold_cycles(2);

  // Release downstream stall.
  set_ready(1, 0);

  // Immediately provide next transaction.
  drive_input(8'hA2, 1);

  drive_input(8'h00, 0);

  hold_cycles(4);
endtask



  task automatic run_tc_ready_toggle_01();
    apply_reset();
    drive_input(8'h6F, 1);
    set_ready(1, 0);
    set_ready(0, 1);
    set_ready(0, 0);
    set_ready(1, 1);
    drive_input(8'h00, 0);
    hold_cycles(3);
  endtask

  task automatic run_tc_width_allones_01();
    apply_reset();
    set_ready(1, 1);
    drive_input({DATA_WIDTH{1'b1}}, 1);
    drive_input(8'h00, 0);
    hold_cycles(2);
  endtask

  task automatic run_tc_width_allzeros_01();
    apply_reset();
    set_ready(1, 1);
    drive_input({DATA_WIDTH{1'b0}}, 1);
    drive_input(8'h00, 0);
    hold_cycles(2);
  endtask

  task automatic run_tc_data_hold_01();
    apply_reset();

    set_ready(0, 0);

    // Store data in pipeline.
    drive_input(8'hA1, 1);

    // Deassert input valid.
    drive_input(8'h00, 0);

    // Keep both downstream interfaces stalled.
    hold_cycles(5);

    // Release stall.
    set_ready(1, 1);

    hold_cycles(3);
  endtask

  task automatic run_tc_data_hold_02();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hB2, 1);
    drive_input(8'h00, 0);

    // Change input data while the stored output is stalled.
    repeat (8) begin
      @(negedge clk);
      data_in <= $urandom;
      @(posedge clk);
    end

    // Release downstream stall.
    set_ready(1, 1);

    hold_cycles(3);
  endtask

  task automatic run_tc_data_hold_03();
    apply_reset();

    set_ready(1, 1);

    // First transaction.
    drive_input(8'h11, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Second transaction.
    drive_input(8'h22, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Third transaction.
    drive_input(8'h33, 1);
    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_data_hold_04();
    apply_reset();

    set_ready(1, 1);

    // Send identical data in consecutive transactions.
    drive_input(8'hAA, 1);
    drive_input(8'hAA, 1);
    drive_input(8'hAA, 1);
    drive_input(8'hAA, 1);

    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_data_hold_05();
    apply_reset();

    set_ready(1, 1);

    drive_input(8'h12, 1);
    drive_input(8'h34, 1);
    drive_input(8'h56, 1);
    drive_input(8'h78, 1);
    drive_input(8'h9A, 1);
    drive_input(8'hBC, 1);

    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_data_pattern_01();
    apply_reset();

    set_ready(1, 1);

    repeat (5) begin
      drive_input(8'b10101010, 1);
      drive_input(8'h00, 0);
    end

    hold_cycles(3);
  endtask

  task automatic run_tc_data_pattern_02();
    apply_reset();

    set_ready(1, 1);

    repeat (5) begin
      drive_input(8'b01010101, 1);
      drive_input(8'h00, 0);
    end

    hold_cycles(3);
  endtask

  task automatic run_tc_data_pattern_03();
    logic [DATA_WIDTH-1:0] pattern;

    apply_reset();

    set_ready(1, 1);

    for (int i = 0; i < DATA_WIDTH; i++) begin
      pattern = '0;
      pattern[i] = 1'b1;

      drive_input(pattern, 1);
    end

    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_data_pattern_04();
    logic [DATA_WIDTH-1:0] pattern;

    apply_reset();

    set_ready(1, 1);

    for (int i = 0; i < DATA_WIDTH; i++) begin
      pattern = '1;
      pattern[i] = 1'b0;

      drive_input(pattern, 1);
    end

    drive_input(8'h00, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_stall_01();
    apply_reset();

    // Stall both interfaces before sending data.
    set_ready(0, 0);

    drive_input(8'hA1, 1);
    drive_input(8'h00, 0);

    // Stall for exactly one cycle.
    hold_cycles(1);

    // Release stall.
    set_ready(1, 1);

    hold_cycles(3);
  endtask

  task automatic run_tc_stall_02();
    apply_reset();

    set_ready(0, 0);

    // Store data.
    drive_input(8'hA2, 1);
    drive_input(8'h00, 0);

    // Maximum consecutive stall cycles for this test.
    hold_cycles(20);

    // Release stall.
    set_ready(1, 1);

    hold_cycles(3);
  endtask

  task automatic run_tc_stall_03();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hA3, 1);
    drive_input(8'h00, 0);

    hold_cycles(3);

    // Release primary only.
    set_ready(1, 0);

    hold_cycles(3);
  endtask

  task automatic run_tc_stall_04();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hA4, 1);
    drive_input(8'h00, 0);

    hold_cycles(3);

    // Release secondary only.
    set_ready(0, 1);

    hold_cycles(3);
  endtask

  task automatic run_tc_stall_05();
    apply_reset();

    set_ready(0, 0);

    drive_input(8'hA5, 1);
    drive_input(8'h00, 0);

    hold_cycles(2);

    // Toggle both ready signals while data is pending.
    set_ready(1, 0);
    hold_cycles(1);

    set_ready(0, 1);
    hold_cycles(1);

    set_ready(0, 0);
    hold_cycles(1);

    set_ready(1, 1);
    hold_cycles(3);
  endtask

  task automatic run_tc_stall_06();
    apply_reset();

    set_ready(0, 0);

    // First transaction fills the pipeline.
    drive_input(8'hA6, 1);

    // Present another transaction while pipeline is full.
    @(negedge clk);
    data_in       <= 8'hB6;
    data_in_valid <= 1'b1;

    // Keep input valid HIGH during the stall.
    repeat (5) @(posedge clk);

    // Release downstream stall.
    @(negedge clk);
    data_out_primary_ready   <= 1'b1;
    data_out_secondary_ready <= 1'b1;

    // Allow the pending transaction to be accepted.
    @(posedge clk);

    @(negedge clk);
    data_in_valid <= 1'b0;

    hold_cycles(3);
  endtask

  task automatic run_tc_stall_07();
    apply_reset();

    set_ready(0, 0);

    // Fill pipeline.
    drive_input(8'hA7, 1);

    // Deassert input valid during stall.
    drive_input(8'h00, 0);

    hold_cycles(5);

    // Release downstream stall.
    set_ready(1, 1);

    hold_cycles(3);
  endtask

  task automatic run_tc_stall_08();
    apply_reset();

    set_ready(0, 0);

    // Fill pipeline.
    drive_input(8'hA8, 1);
    drive_input(8'h00, 0);

    hold_cycles(4);

    // Release stall.
    @(negedge clk);
    data_out_primary_ready   <= 1'b1;
    data_out_secondary_ready <= 1'b1;

    // Immediately present a new valid transaction.
    data_in       <= 8'hB8;
    data_in_valid <= 1'b1;

    @(posedge clk);

    // Deassert valid after the handshake.
    @(negedge clk);
    data_in_valid <= 1'b0;

    hold_cycles(3);
  endtask

  task automatic run_tc_back2back_stress_01();
    apply_reset();
    for (int i = 0; i < 20; i++) begin
      set_ready($urandom_range(0, 1), $urandom_range(0, 1));
      drive_input(i[DATA_WIDTH-1:0], 1);
    end
    drive_input(8'h00, 0);
    set_ready(1, 1);
    hold_cycles(5);
  endtask

  task automatic run_tc_random_01();
    apply_reset();
    for (int i = 0; i < 50; i++) begin
      @(negedge clk);
      clear                    <= ($urandom_range(0, 9) == 0);
      data_out_primary_ready   <= $urandom_range(0, 1);
      data_out_secondary_ready <= $urandom_range(0, 1);
      data_in                  <= $urandom;
      data_in_valid            <= $urandom_range(0, 1);
      @(posedge clk);
    end
    @(negedge clk);
    clear         <= '0;
    data_in_valid <= '0;
    set_ready(1, 1);
    hold_cycles(5);
  endtask

  task automatic run_tc_random_02();
    apply_reset();

    set_ready(1, 1);

    for (int i = 0; i < 100; i++) begin
      @(negedge clk);
      data_in       <= $urandom;
      data_in_valid <= $urandom_range(0, 1);
    end

    @(negedge clk);
    data_in_valid <= 0;
    data_in       <= 0;

    hold_cycles(5);
  endtask

  task automatic run_tc_random_03();
    apply_reset();

    for (int i = 0; i < 100; i++) begin
      @(negedge clk);

      data_in                  <= $urandom;
      data_in_valid            <= 1;
      data_out_primary_ready   <= $urandom_range(0, 1);
      data_out_secondary_ready <= $urandom_range(0, 1);
    end

    @(negedge clk);
    data_in_valid <= 0;
    data_out_primary_ready   <= 1;
    data_out_secondary_ready <= 1;

    hold_cycles(5);
  endtask

  task automatic run_tc_random_04();
    apply_reset();

    for (int i = 0; i < 100; i++) begin
      @(negedge clk);

      data_in                  <= $urandom;
      data_in_valid            <= $urandom_range(0, 1);
      data_out_primary_ready   <= $urandom_range(0, 1);
      data_out_secondary_ready <= $urandom_range(0, 1);
      clear                    <= ($urandom_range(0, 9) == 0);
    end

    @(negedge clk);
    clear                    <= 0;
    data_in_valid            <= 0;
    data_out_primary_ready   <= 1;
    data_out_secondary_ready <= 1;

    hold_cycles(5);
  endtask

  task automatic run_tc_random_05();
    apply_reset();

    for (int i = 0; i < 10; i++) begin

      @(negedge clk);

      data_in       <= $urandom;
      data_in_valid <= 1;

      data_out_primary_ready   <= 0;
      data_out_secondary_ready <= 0;

      hold_cycles(2);

      // Asynchronous reset assertion.
      #2ns;
      arst_n <= 0;

      #3ns;
      arst_n <= 1;

      // Allow pipeline recovery.
      @(negedge clk);

      data_in_valid <= 0;
      data_in       <= 0;

      hold_cycles(2);

    end

    set_ready(1, 1);
    hold_cycles(5);
  endtask

  task automatic run_tc_random_06();
    apply_reset();

    for (int i = 0; i < 150; i++) begin

      @(negedge clk);

      data_in                  <= $urandom;
      data_in_valid            <= $urandom_range(0, 1);
      data_out_primary_ready   <= $urandom_range(0, 1);
      data_out_secondary_ready <= $urandom_range(0, 1);

    end

    @(negedge clk);

    data_in_valid            <= 0;
    data_out_primary_ready   <= 1;
    data_out_secondary_ready <= 1;

    hold_cycles(5);
  endtask

  task automatic run_tc_random_07();
    apply_reset();

    set_ready(0, 0);

    // Create pending data.
    drive_input(8'hA5, 1);
    drive_input(8'h00, 0);

    for (int i = 0; i < 100; i++) begin

      @(negedge clk);

      clear                    <= ($urandom_range(0, 4) == 0);
      data_out_primary_ready   <= $urandom_range(0, 1);
      data_out_secondary_ready <= $urandom_range(0, 1);
      data_in_valid            <= 0;
      data_in                  <= $urandom;

    end

    @(negedge clk);

    clear                    <= 0;
    data_out_primary_ready   <= 1;
    data_out_secondary_ready <= 1;

    hold_cycles(5);
  endtask

  task automatic run_tc_stress_01();
    apply_reset();

    for (int i = 0; i < 500; i++) begin

      @(negedge clk);

      data_in       <= $urandom;
      data_in_valid <= 1;

      data_out_primary_ready   <= $urandom_range(0, 1);
      data_out_secondary_ready <= $urandom_range(0, 1);

    end

    @(negedge clk);

    data_in_valid            <= 0;
    data_out_primary_ready   <= 1;
    data_out_secondary_ready <= 1;

    hold_cycles(10);
  endtask

  task automatic run_tc_stress_02();
    apply_reset();

    for (int i = 0; i < 30; i++) begin

      // Stall downstream.
      set_ready(0, 0);

      // Insert transaction.
      drive_input($urandom, 1);
      drive_input(8'h00, 0);

      hold_cycles(2);

      // Random clear.
      @(negedge clk);
      clear <= $urandom_range(0, 1);

      hold_cycles(1);

      @(negedge clk);
      clear <= 0;

      // Random downstream recovery.
      set_ready($urandom_range(0, 1), $urandom_range(0, 1));

      hold_cycles(2);

      // Force recovery.
      set_ready(1, 1);

      hold_cycles(2);

    end
  endtask

  task automatic run_tc_all();
    run_tc_rst_01();
    run_tc_rst_02();
    run_tc_rst_03();
    run_tc_rst_04();
    run_tc_rst_05();
    run_tc_rst_06();
    run_tc_rst_07();
    run_tc_rst_08();
    run_tc_rst_09();

    run_tc_clr_01();
    run_tc_clr_02();
    run_tc_clr_03();
    run_tc_clr_04();
    run_tc_clr_05();
    run_tc_clr_06();
    run_tc_clr_07();
    run_tc_clr_08();
    run_tc_clr_09();

    run_tc_basic_01();
    run_tc_basic_02();
    run_tc_pri_only_01();
    run_tc_sec_only_01();
    
    // Primary priority tests
    run_tc_pri_priority_01();
    run_tc_pri_priority_02();
    run_tc_pri_priority_03();
    run_tc_pri_priority_04();
    run_tc_pri_priority_05();

    // Secondary priority tests
    run_tc_sec_priority_01();
    run_tc_sec_priority_02();
    run_tc_sec_priority_03();

    // Both ready test
    run_tc_both_ready_01();

    // Input handshake tests
    run_tc_handshake_01();
    run_tc_handshake_02();
    run_tc_handshake_03();
    run_tc_handshake_04();
    run_tc_handshake_05();
    run_tc_handshake_06();
    run_tc_handshake_07();

    run_tc_none_ready_01();
    run_tc_none_ready_02();
    run_tc_stall_valid_deassert_01();

    // Throughput tests
    run_tc_throughput_01();
    run_tc_throughput_02();
    run_tc_throughput_03();
    run_tc_throughput_04();
    run_tc_throughput_05();
    run_tc_throughput_06();

    run_tc_ready_toggle_01();
    run_tc_width_allones_01();
    run_tc_width_allzeros_01();

    run_tc_data_hold_01();
    run_tc_data_hold_02();
    run_tc_data_hold_03();
    run_tc_data_hold_04();
    run_tc_data_hold_05();

    run_tc_data_pattern_01();
    run_tc_data_pattern_02();
    run_tc_data_pattern_03();
    run_tc_data_pattern_04();

    run_tc_stall_01();
    run_tc_stall_02();
    run_tc_stall_03();
    run_tc_stall_04();
    run_tc_stall_05();
    run_tc_stall_06();
    run_tc_stall_07();
    run_tc_stall_08();

    run_tc_back2back_stress_01();

    run_tc_random_01();
    run_tc_random_02();
    run_tc_random_03();
    run_tc_random_04();
    run_tc_random_05();
    run_tc_random_06();
    run_tc_random_07();

    run_tc_stress_01();
    run_tc_stress_02();
  endtask

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // PROCEDURALS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  initial begin
    clk = '0;

    apply_reset();

    start_clock();

    start_checking();

    start_coverage();

    case (test_name)
      "TC_RST_01":           run_tc_rst_01();
      "TC_RST_02":           run_tc_rst_02();
      "TC_RST_03":           run_tc_rst_03();
      "TC_RST_04":           run_tc_rst_04();
      "TC_RST_05":           run_tc_rst_05();
      "TC_RST_06":           run_tc_rst_06();
      "TC_RST_07":           run_tc_rst_07();
      "TC_RST_08":           run_tc_rst_08();
      "TC_RST_09":           run_tc_rst_09();

      "TC_CLR_01":           run_tc_clr_01();
      "TC_CLR_02":           run_tc_clr_02();
      "TC_CLR_03":           run_tc_clr_03();
      "TC_CLR_04":           run_tc_clr_04();
      "TC_CLR_05":           run_tc_clr_05();
      "TC_CLR_06":           run_tc_clr_06();
      "TC_CLR_07":           run_tc_clr_07();
      "TC_CLR_08":           run_tc_clr_08();
      "TC_CLR_09":           run_tc_clr_09();

      "TC_BASIC_01":         run_tc_basic_01();
      "TC_BASIC_02":         run_tc_basic_02();
      "TC_PRI_ONLY_01":      run_tc_pri_only_01();
      "TC_SEC_ONLY_01":      run_tc_sec_only_01();
      
      "TC_PRI_PRIORITY_01":  run_tc_pri_priority_01();
      "TC_PRI_PRIORITY_02":  run_tc_pri_priority_02();
      "TC_PRI_PRIORITY_03":  run_tc_pri_priority_03();
      "TC_PRI_PRIORITY_04":  run_tc_pri_priority_04();
      "TC_PRI_PRIORITY_05":  run_tc_pri_priority_05();
  
      "TC_SEC_PRIORITY_01":  run_tc_sec_priority_01();
      "TC_SEC_PRIORITY_02":  run_tc_sec_priority_02();
      "TC_SEC_PRIORITY_03":  run_tc_sec_priority_03();
  
      "TC_BOTH_READY_01":    run_tc_both_ready_01();

      "TC_HANDSHAKE_01":     run_tc_handshake_01();
      "TC_HANDSHAKE_02":     run_tc_handshake_02();
      "TC_HANDSHAKE_03":     run_tc_handshake_03();
      "TC_HANDSHAKE_04":     run_tc_handshake_04();
      "TC_HANDSHAKE_05":     run_tc_handshake_05();
      "TC_HANDSHAKE_06":     run_tc_handshake_06();
      "TC_HANDSHAKE_07":     run_tc_handshake_07();
      
      "TC_NONE_READY_01":    run_tc_none_ready_01();
      "TC_NONE_READY_02":    run_tc_none_ready_02();
      "TC_STALL_VALID_01":   run_tc_stall_valid_deassert_01();

      "TC_THROUGHPUT_01":    run_tc_throughput_01();
      "TC_THROUGHPUT_02":    run_tc_throughput_02();
      "TC_THROUGHPUT_03":    run_tc_throughput_03();
      "TC_THROUGHPUT_04":    run_tc_throughput_04();
      "TC_THROUGHPUT_05":    run_tc_throughput_05();
      "TC_THROUGHPUT_06":    run_tc_throughput_06();

      "TC_READY_TOGGLE_01":  run_tc_ready_toggle_01();
      "TC_WIDTH_ONES_01":    run_tc_width_allones_01();
      "TC_WIDTH_ZEROS_01":   run_tc_width_allzeros_01();

      "TC_DATA_HOLD_01":     run_tc_data_hold_01();
      "TC_DATA_HOLD_02":     run_tc_data_hold_02();
      "TC_DATA_HOLD_03":     run_tc_data_hold_03();
      "TC_DATA_HOLD_04":     run_tc_data_hold_04();
      "TC_DATA_HOLD_05":     run_tc_data_hold_05();

      "TC_DATA_PATTERN_01":  run_tc_data_pattern_01();
      "TC_DATA_PATTERN_02":  run_tc_data_pattern_02();
      "TC_DATA_PATTERN_03":  run_tc_data_pattern_03();
      "TC_DATA_PATTERN_04":  run_tc_data_pattern_04();

      "TC_STALL_01":         run_tc_stall_01();
      "TC_STALL_02":         run_tc_stall_02();
      "TC_STALL_03":         run_tc_stall_03();
      "TC_STALL_04":         run_tc_stall_04();
      "TC_STALL_05":         run_tc_stall_05();
      "TC_STALL_06":         run_tc_stall_06();
      "TC_STALL_07":         run_tc_stall_07();
      "TC_STALL_08":         run_tc_stall_08();

      "TC_BACK2BACK_STRESS": run_tc_back2back_stress_01();
      "TC_RANDOM_01":        run_tc_random_01();
      "TC_RANDOM_02":        run_tc_random_02();
      "TC_RANDOM_03":        run_tc_random_03();
      "TC_RANDOM_04":        run_tc_random_04();
      "TC_RANDOM_05":        run_tc_random_05();
      "TC_RANDOM_06":        run_tc_random_06();
      "TC_RANDOM_07":        run_tc_random_07();
        
      "TC_STRESS_01":        run_tc_stress_01();
      "TC_STRESS_02":        run_tc_stress_02();

      default: begin
        run_tc_all();
      end
    endcase

    #100ns;
    $display("[%s] SUMMARY: primary_xfers=%0d secondary_xfers=%0d priority_drop_events=%0d",
             test_name, primary_xfer_count, secondary_xfer_count, drop_event_count);
    $display("[%s] COVERAGE: cg_pipeline_split=%0.2f%%", test_name,
             cg_pipeline_split_cov.get_inst_coverage());
    $finish;
  end

endmodule
