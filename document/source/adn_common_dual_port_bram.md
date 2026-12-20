# adn_common_dual_port_bram (module)

### Author: Foez Ahmed (foez.official@gmail.com)

### Source: adn_common_dual_port_bram.sv

## Top IO

<img src="./adn_common_dual_port_bram_top.svg">

## Parameters

|Name|Type|Dimension|Default|Description|
|-|-|-|-|-|
|DATA_WIDTH|longint||32||
|ADDR_WIDTH|longint||8||


## Ports

|Name|Direction|Type|Dimension|Description|
|-|-|-|-|-|
|clk_i|input|logic|||
|wr_en_i|input|logic|||
|wr_addr_i|input|logic [ADDR_WIDTH-1:0]|||
|wr_data_i|input|logic [DATA_WIDTH-1:0]|||
|rd_addr_i|input|logic [ADDR_WIDTH-1:0]|||
|rd_data_o|output|logic [DATA_WIDTH-1:0]|||


## Description

write the purpose of this module in markdown format here. This is already in multi-line comment, so don't add any additional comment syntax.

describe the use case of this module in markdown format here. This is already in multi-line comment, so don't add any additional comment syntax.

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-21 | Foez Ahmed | Initial version                                        |
| 1.0      | 2026-12-21 | Foez Ahmed | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
