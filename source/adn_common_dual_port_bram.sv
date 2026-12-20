/*

write the purpose of this module in markdown format here. This is already in multi-line comment, so don't add any additional comment syntax.

describe the use case of this module in markdown format here. This is already in multi-line comment, so don't add any additional comment syntax.

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-21 | Foez Ahmed | Initial version                                        |
| 1.0      | 2026-12-21 | Foez Ahmed | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
This file is part of adnsemicon/adn_common
Copyright (c) 2026 ADN Semiconductors
Licensed under the MIT License
See LICENSE file in the project root for full license information

*/

// add comments to the parameters, ports
module adn_common_dual_port_bram #(
    parameter longint DATA_WIDTH = 32, /**< Specifies the data width of the memory in bits. */
    parameter longint ADDR_WIDTH = 8   /**< Specifies the address width, determining the depth of the memory. */
) (
    input logic clk_i, /**< Clock signal. Memory operations are synchronous to this signal. */

    input logic                  wr_en_i, /**< Write enable signal. When high, data is written to memory. */
    input logic [ADDR_WIDTH-1:0] wr_addr_i, /**< Write address input. Selects the memory location to write to. */
    input logic [DATA_WIDTH-1:0] wr_data_i, /**< Write data input. The data to be stored in memory. */

    input  logic [ADDR_WIDTH-1:0] rd_addr_i, /**< Read address input. Selects the memory location to read from. */
    output logic [DATA_WIDTH-1:0] rd_data_o /**< Read data output. The data read from the selected memory location. */
);

// add comments to the functional blocks, signals, and submodules

//////////////////////////////////////////////////////////////////////////////////////////////////
// SIGNALS
//////////////////////////////////////////////////////////////////////////////////////////////////

logic [DATA_WIDTH-1:0] mem[2**ADDR_WIDTH]; /**< Dual-port memory array storing data. Depth is 2^ADDR_WIDTH. */

////////////////////////////////////////////////////////////////////////////////////////////////
// ASSIGNMENTS
/////////////////////////////////////////////////////////////////////////////////////////////////

always_comb rd_data_o = mem[rd_addr_i]; /**< Continuously drives the read data output based on the read address. */

////////////////////////////////////////////////////////////////////////////////////////////////
// SEQUENTIALS
/////////////////////////////////////////////////////////////////////////////////////////////////

always_ff @(posedge clk_i) begin
    if (wr_en_i) mem[wr_addr_i] <= wr_data_i; /**< Synchronous write operation. Updates memory at the write address on rising edge of clock when write enable is asserted. */
end

////////////////////////////////////////////////////////////////////////////////////////////////
// INITIAL CHECKS
/////////////////////////////////////////////////////////////////////////////////////////////////

`ifdef SIMULATION
  initial begin
    if ((ADDR_WIDTH + $clog2(DATA_WIDTH/8)) > 16) begin
      $display("\033[1;33m%m is quite a large memory\033[0m");
    end
  end
`endif  // SIMULATION

endmodule
