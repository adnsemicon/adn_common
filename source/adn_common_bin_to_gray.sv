/*

# Binary to Gray Code Converter

This module converts a binary number to its Gray code equivalent. Gray code is a binary numeral system where two successive values differ in only one bit, which helps prevent errors in digital systems during state transitions.

## Use Case

This module is useful in applications such as:
- Rotary encoder interfaces where position changes should be detected reliably
- FIFO pointer synchronization across clock domains
- Karnaugh map simplification and digital design
- Any application requiring error-minimizing state transitions

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 1.0      | 2026-07-29 | Foez Ahmed      | Stable release                                         |
| 1.1      | 2026-08-01 | Foez Ahmed      | Ratified                                               |

Author : Foez Ahmed (foez.official@gmail.com)
This file is part of adnsemicon/adn_common
Copyright (c) 2026 ADN Semiconductors
Licensed under the MIT License
See LICENSE file in the project root for full license information

*/

// Module parameters and ports
module adn_common_bin_to_gray #(
    parameter int WIDTH = 8  // Width of the binary and gray code words
) (
    input logic [WIDTH-1:0] bin_i,   // Binary input to be converted

    output logic [WIDTH-1:0] gray_o  // Gray code output
);

  // Functional blocks, signals, and submodules:
  // This module contains a single combinational logic block that performs
  // the binary to gray code conversion using the XOR operation.

  //////////////////////////////////////////////////////////////////////////////////////////////////
  // ASSIGNMENTS
  //////////////////////////////////////////////////////////////////////////////////////////////////

  // Binary to Gray code conversion: gray = binary XOR (binary >> 1)
  always_comb gray_o = bin_i ^ (bin_i >> 1);

endmodule

