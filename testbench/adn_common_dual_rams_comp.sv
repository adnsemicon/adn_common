/*

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 1.0      | 2026-12-21 | Foez Ahmed      | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
This file is part of adnsemicon/adn_common
Copyright (c) 2026 ADN Semiconductors
Licensed under the MIT License
See LICENSE file in the project root for full license information

*/

module adn_common_dual_rams_comp;

  `TESTBENCH_SETUP

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // LOCALPARAMS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  localparam int ADDR_WIDTH = 8;
  localparam int DATA_WIDTH = 32;

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // SIGNALS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  logic                  clk_i;
  logic                  wr_en_i;
  logic [ADDR_WIDTH-1:0] wr_addr_i;
  logic [DATA_WIDTH-1:0] wr_data_i;
  logic [ADDR_WIDTH-1:0] rd_addr_i;
  logic [DATA_WIDTH-1:0] bram_rd_data_o;
  logic [DATA_WIDTH-1:0] ram_rd_data_o;

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // RTLS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  adn_common_dual_port_bram #(
      .DATA_WIDTH(DATA_WIDTH),
      .ADDR_WIDTH(ADDR_WIDTH)
  ) u_bram (
      .clk_i(clk_i),
      .wr_en_i(wr_en_i),
      .wr_addr_i(wr_addr_i),
      .wr_data_i(wr_data_i),
      .rd_addr_i(rd_addr_i),
      .rd_data_o(bram_rd_data_o)
  );

  adn_common_dual_port_ram #(
      .DATA_WIDTH(DATA_WIDTH),
      .ADDR_WIDTH(ADDR_WIDTH)
  ) u_ram (
      .clk_i(clk_i),
      .wr_en_i(wr_en_i),
      .wr_addr_i(wr_addr_i),
      .wr_data_i(wr_data_i),
      .rd_addr_i(rd_addr_i),
      .rd_data_o(ram_rd_data_o)
  );

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // PROCEDURALS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  initial begin  // main initial

    #100ns;
    clk_i <= '0;
    wr_en_i <= '0;
    wr_addr_i <= '0;
    wr_data_i <= '0;
    rd_addr_i <= '0;
    #100ns;

    fork
      forever begin
        clk_i <= '1;
        #5ns;
        clk_i <= '0;
        #5ns;
      end
      forever begin
        @(posedge clk_i);
        wr_en_i   <= $urandom;
        wr_addr_i <= $urandom;
        wr_data_i <= $urandom;
        rd_addr_i <= $urandom;
      end
      forever begin
        @(posedge clk_i);
        `NOTE_CASE(bram_rd_data_o === ram_rd_data_o, 1,
                   ("ADDR:0x%x BRAM:0x%x RAM:0x%x", wr_addr_i, bram_rd_data_o, ram_rd_data_o));
      end
    join_none

    repeat (`COUNT) @(posedge clk_i);

    $finish;

  end

endmodule
