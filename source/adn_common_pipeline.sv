/*

This module implements a common pipeline handshake interface for data transfer between clock domains or functional blocks. It provides a ready/valid interface with backpressure support, ensuring data integrity and flow control through a simple single-stage pipeline register. The design supports asynchronous active-low reset and synchronizes data on the rising clock edge, making it suitable for integration into larger SoC data paths where reliable data movement and status signaling are required.

Use case: This module is used to stage data through a pipeline register with handshake-based flow control. It is ideal for connecting IP blocks or clock domains where the producer and consumer operate asynchronously or have varying latency requirements. The pipeline asserts `data_out_valid_o` when valid data is present and respects `data_out_ready_i` from the downstream consumer to prevent data loss. The `data_in_ready_o` signal provides backpressure to the upstream sender when the pipeline is full or reset is active, ensuring no data is accepted unless it can be safely stored. This pattern is commonly used in register files, DMA descriptors, and interrupt handling logic where deterministic data transfer is needed without a full AXI or streaming interface.

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-20 | Foez Ahmed | Initial version                                        |
| 1.0      | 2026-12-20 | Foez Ahmed | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
This file is part of adnsemicon/adn_common
Copyright (c) 2026 ADN Semiconductors
Licensed under the MIT License
See LICENSE file in the project root for full license information

*/

module adn_common_pipeline #(
    parameter int DATA_WIDTH = 32  // Width of the input and output data buses
) (
    input logic arst_ni,  // Active-low asynchronous reset
    input logic clk_i,    // Rising-edge clock

    input logic clear_i,  // Synchronous clear that discards pending pipeline data

    input  logic [DATA_WIDTH-1:0] data_in_i,        // Input payload
    input  logic                  data_in_valid_i,  // Input payload valid
    output logic                  data_in_ready_o,  // Input ready/backpressure

    output logic [DATA_WIDTH-1:0] data_out_o,        // Registered output payload
    output logic                  data_out_valid_o,  // Output payload valid
    input  logic                  data_out_ready_i   // Downstream ready/backpressure
);

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // SIGNALS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  logic is_full;  // Indicates that the pipeline currently holds valid data
  logic is_full_next;  // Combinational state value to register on the next clock

  logic empty_next;  // Pipeline is empty when high; ready to accept new data

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // ASSIGNMENTS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  always_comb empty_next = clear_i | data_out_ready_i | ~is_full;
  always_comb data_in_ready_o = arst_ni & empty_next;
  always_comb data_out_valid_o = is_full & ~clear_i;
  always_comb is_full_next = data_in_valid_i | ~empty_next;

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // SEQUENTIALS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  // Register the pipeline occupancy state. Reset is asynchronous and active-low.
  always_ff @(posedge clk_i or negedge arst_ni) begin
    if (~arst_ni) begin
      is_full <= '0;
    end else begin
      is_full <= is_full_next;
    end
  end

  // Capture input payload only on an upstream handshake.
  always_ff @(posedge clk_i) begin
    if (data_in_valid_i & data_in_ready_o) begin
      data_out_o <= data_in_i;
    end
  end

endmodule
