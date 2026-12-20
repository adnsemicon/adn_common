/*

The `adn_common_dual_port_bram` module implements a dual-port block RAM with independent read and
write ports. It provides synchronous write operations and continuous read access, suitable for
high-performance data storage and retrieval in hardware designs.

The module is used for implementing dual-port block RAM where one port can perform write operations
while the other simultaneously reads data from the same or different memory locations. This is ideal
for applications requiring concurrent read/write access, such as FIFO buffers, register files, or
lookup tables in SoC designs.

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-21 | Foez Ahmed      | Initial version                                        |
| 1.0      | 2026-12-21 | Foez Ahmed      | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
This file is part of adnsemicon/adn_common
Copyright (c) 2026 ADN Semiconductors
Licensed under the MIT License
See LICENSE file in the project root for full license information

*/

module adn_common_dual_port_bram #(
    // Specifies the data width of the memory in bits.
    parameter longint DATA_WIDTH = 32,
    // Specifies the address width, determining the depth of the memory.
    parameter longint ADDR_WIDTH = 8
) (
    // Clock signal. Memory operations are synchronous to this signal.
    input logic clk_i,

    // Write enable signal. When high, data is written to memory.
    input logic wr_en_i,
    // Write address input. Selects the memory location to write to.
    input logic [ADDR_WIDTH-1:0] wr_addr_i,
    // Write data input. The data to be stored in memory.
    input logic [DATA_WIDTH-1:0] wr_data_i,

    // Read address input. Selects the memory location to read from.
    input  logic [ADDR_WIDTH-1:0] rd_addr_i,
    // Read data output. The data read from the selected memory location.
    output logic [DATA_WIDTH-1:0] rd_data_o
);

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // SIGNALS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  // Dual-port memory array storing data. Depth is 2^ADDR_WIDTH.
  logic [DATA_WIDTH-1:0] mem[2**ADDR_WIDTH];

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // ASSIGNMENTS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  // Continuously drives the read data output based on the read address.
  always_comb rd_data_o = mem[rd_addr_i];

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // SEQUENTIALS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  // Synchronous write operation. Updates memory at the write address on rising edge of clock when write enable is asserted.
  always_ff @(posedge clk_i) begin
    if (wr_en_i) mem[wr_addr_i] <= wr_data_i;
  end

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // INITIAL CHECKS
  //////////////////////////////////////////////////////////////////////////////////////////////////

`ifdef SIMULATION
  initial begin
    if ((ADDR_WIDTH + $clog2(DATA_WIDTH / 8)) > 16) begin
      $display("\033[1;33m%m is quite a large memory\033[0m");
    end
  end
`endif  // SIMULATION

endmodule
