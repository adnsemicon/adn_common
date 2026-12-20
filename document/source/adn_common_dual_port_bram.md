# adn_common_dual_port_bram (module)

### Author: Foez Ahmed (foez.official@gmail.com)

### Source: adn_common_dual_port_bram.sv

## Top IO

<img src="./adn_common_dual_port_bram_top.svg">

## Parameters

|Name|Type|Dimension|Default|Description|
|-|-|-|-|-|
|DATA_WIDTH|longint||32|Specifies the data width of the memory in bits.|
|ADDR_WIDTH|longint||8|Specifies the address width, determining the depth of the memory.|


## Ports

|Name|Direction|Type|Dimension|Description|
|-|-|-|-|-|
|clk_i|input|logic||Clock signal. Memory operations are synchronous to this signal.|
|wr_en_i|input|logic||Write enable signal. When high, data is written to memory.|
|wr_addr_i|input|logic [ADDR_WIDTH-1:0]||Write address input. Selects the memory location to write to.|
|wr_data_i|input|logic [DATA_WIDTH-1:0]||Write data input. The data to be stored in memory.|
|rd_addr_i|input|logic [ADDR_WIDTH-1:0]||Read address input. Selects the memory location to read from.|
|rd_data_o|output|logic [DATA_WIDTH-1:0]||Read data output. The data read from the selected memory location.|


## Description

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
