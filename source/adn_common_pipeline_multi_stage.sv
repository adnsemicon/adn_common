/*

# ADN Common Multi-Stage Pipeline

A parameterized, ready/valid handshaking pipeline with configurable depth.

## Purpose
Provides a flexible multi-stage pipeline register chain that supports:
- **Zero stages** (combinational pass-through)
- **Single stage** (direct `adn_common_pipeline` instance)
- **Multiple stages** (automatically cascaded `adn_common_pipeline` instances)

Each stage implements skid-buffer style flow control with backpressure propagation, allowing elastic buffering between producer and consumer clock domains or logic blocks.

## Key Features
- Parameterizable `DATA_WIDTH` and `STAGES` (>= 0)
- Asynchronous active-low reset (`arst_ni`) with synchronous clear (`clear_i`)
- Full ready/valid handshaking on both upstream and downstream interfaces
- Automatic generation of optimal structure based on `STAGES` value

## Use Cases
- **Clock domain crossing elasticity**: Insert between asynchronous clock domains to absorb metastability and provide buffering
- **Timing closure**: Break long combinational paths by adding registered pipeline stages
- **Flow control matching**: Connect high-throughput producers to slower consumers with backpressure
- **Packet/transaction buffering**: Hold transactions during arbitration or resource contention
- **Stream processing**: Pipeline data transformation stages (e.g., encryption, compression, formatting)
- **Zero-latency bypass**: Configure `STAGES=0` for direct connection when pipeline not needed

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-13 | Foez Ahmed | Initial version                                        |
| 1.0      | 2026-12-13 | Foez Ahmed | Stable release                                         |
| 1.1      | 2026-12-14 | Motasim Faiyaz | Bug fix                                                |
Author : Foez Ahmed (foez.official@gmail.com)
This file is part of adnsemicon/adn_common
Copyright (c) 2026 ADN Semiconductors
Licensed under the MIT License
See LICENSE file in the project root for full license information

*/

module adn_common_pipeline_multi_stage #(
    parameter int DATA_WIDTH = 32,  // Data bus width
    parameter int STAGES     = 1    // Number of pipeline stages (>= 0; 0 means pass-through)
) (
    // Clock and Reset
    input logic arst_ni,  // Active-low asynchronous reset
    input logic clk_i,    // Rising-edge clock

    input logic clear_i,  // Synchronous clear to flush pipeline

    // Input (Upstream) Interface
    input  logic [DATA_WIDTH-1:0] data_in_i,        // Input data
    input  logic                  data_in_valid_i,  // Input data valid
    output logic                  data_in_ready_o,  // Input ready (backpressure upstream)

    // Output (Downstream) Interface
    output logic [DATA_WIDTH-1:0] data_out_o,        // Output data
    output logic                  data_out_valid_o,  // Output data valid
    input  logic                  data_out_ready_i   // Output ready (backpressure from downstream)
);

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // PARAMETER CHECK
  //////////////////////////////////////////////////////////////////////////////////////////////////

  // BUG (fixed): there used to be no check on STAGES. A negative value silently fell
  //   into gen_multi_stage and died with a confusing packed-range / genvar error.
  //   Now it fails at elaboration with a clear message.
  if (STAGES < 0) begin : gen_stages_check
    $fatal(1, "adn_common_pipeline_multi_stage: STAGES must be >= 0 (got %0d)", STAGES);
  end

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // STAGES == 0: Pass-Through (Combinational Bypass)
  //////////////////////////////////////////////////////////////////////////////////////////////////

  // NOTE: STAGES==0 is a pure wire bypass; clear_i and arst_ni have no effect here (nothing to flush).

  if (STAGES == 0) begin : gen_passthrough
    assign data_out_o       = data_in_i;
    assign data_out_valid_o = data_in_valid_i;
    assign data_in_ready_o  = data_out_ready_i;

    //////////////////////////////////////////////////////////////////////////////////////////////////
    // STAGES == 1: Single Stage Direct Instance
    //////////////////////////////////////////////////////////////////////////////////////////////////

  end else if (STAGES == 1) begin : gen_single_stage
    adn_common_pipeline #(
        .DATA_WIDTH(DATA_WIDTH)
    ) u_pipeline_stage (
        .arst_ni         (arst_ni),
        .clk_i           (clk_i),
        .clear_i         (clear_i),
        .data_in_i       (data_in_i),
        .data_in_valid_i (data_in_valid_i),
        .data_in_ready_o (data_in_ready_o),
        .data_out_o      (data_out_o),
        .data_out_valid_o(data_out_valid_o),
        .data_out_ready_i(data_out_ready_i)
    );

    //////////////////////////////////////////////////////////////////////////////////////////////////
    // STAGES > 1: Cascaded Multi-Stage Chain
    //////////////////////////////////////////////////////////////////////////////////////////////////

  end else begin : gen_multi_stage
    // Inter-stage interconnect signals
    logic [STAGES:0][DATA_WIDTH-1:0] stage_data;
    logic [STAGES:0]                 stage_valid;
    logic [STAGES:0]                 stage_ready;

    // Connect external input to the head of the chain (Stage 0)
    assign stage_data[0]   = data_in_i;
    assign stage_valid[0]  = data_in_valid_i;
    assign data_in_ready_o = stage_ready[0];

    // Instantiate cascaded pipeline registers
    // (The clear bug lived in adn_common_pipeline, not here: with the old stage,
    //  clear_i made every stage load its upstream valid, so a 1-cycle clear left
    //  STAGES-1 stale entries. The stage now empties itself, so this chain needed no change.)
    for (genvar i = 0; i < STAGES; i++) begin : gen_stages
      adn_common_pipeline #(
          .DATA_WIDTH(DATA_WIDTH)
      ) u_stage (
          .arst_ni         (arst_ni),
          .clk_i           (clk_i),
          .clear_i         (clear_i),
          .data_in_i       (stage_data[i]),
          .data_in_valid_i (stage_valid[i]),
          .data_in_ready_o (stage_ready[i]),
          .data_out_o      (stage_data[i+1]),
          .data_out_valid_o(stage_valid[i+1]),
          .data_out_ready_i(stage_ready[i+1])
      );
    end

    // Connect the tail of the chain (Stage STAGES) to downstream
    assign data_out_o          = stage_data[STAGES];
    assign data_out_valid_o    = stage_valid[STAGES];
    assign stage_ready[STAGES] = data_out_ready_i;
  end

endmodule