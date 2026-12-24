/*

write the purpose of this module in markdown format here. This is already in multi-line comment, so don't add any additional comment syntax.

describe the use case of this module in markdown format here. This is already in multi-line comment, so don't add any additional comment syntax.

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-24 | Foez Ahmed | Initial version                                        |
| 1.0      | 2026-12-24 | Foez Ahmed | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
This file is part of adnsemicon/adn_common
Copyright (c) 2026 ADN Semiconductors
Licensed under the MIT License
See LICENSE file in the project root for full license information

*/

// add comments to the parameters, ports
module register__1 #(
    parameter int DW = 8
) (
    input logic          arst_ni, // Asynchronous active-low reset
    input logic          clk_i,   // Clock signal
    input logic [DW-1:0] d_i,   // Data input

    output logic [DW-1:0] d_o   // Data output
);

// add comments to the functional blocks, signals, and submodules

//////////////////////////////////////////////////////////////////////////////////////////////////
 // SEQUENTIALS
//////////////////////////////////////////////////////////////////////////////////////////////////

always_ff @(posedge clk_i or negedge arst_ni) begin
    if (~arst_ni) begin
        d_o <= '0;
    end else begin
        d_o <= d_i;
    end
end

endmodule
