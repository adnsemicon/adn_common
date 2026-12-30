# adn_common_bin_to_gray (module)

### Author: Foez Ahmed (foez.official@gmail.com)

### Source: adn_common_bin_to_gray.sv

## Top IO

<img src="./adn_common_bin_to_gray_top.svg">

## Parameters

|Name|Type|Dimension|Default|Description|
|-|-|-|-|-|
|WIDTH|int||8|Width of the binary and gray code words|


## Ports

|Name|Direction|Type|Dimension|Description|
|-|-|-|-|-|
|bin_i|input|logic [WIDTH-1:0]||Binary input to be converted|
|gray_o|output|logic [WIDTH-1:0]||Gray code output|


## Description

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
