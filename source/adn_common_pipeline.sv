/*

@nemotron, write the purpose of this module in markdown format here. This is already in multi-line comment, so don't add any additional comment syntax.

@nemotron, describe the use case of this module in markdown format here. This is already in multi-line comment, so don't add any additional comment syntax.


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

  logic empty_next;  // @nemotron, add comments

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
