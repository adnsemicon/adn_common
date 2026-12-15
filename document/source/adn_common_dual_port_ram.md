# adn_common_dual_port_ram (module)

### Author: Ahasan Ullah Khalid (aukhalid02@gmail.com)

### Source: adn_common_dual_port_ram.sv

## Top IO

<img src="./adn_common_dual_port_ram_top.svg">

## Parameters

|Name|Type|Dimension|Default|Description|
|-|-|-|-|-|
|DATA_WIDTH|longint||32|Width of the data bus in bits|
|ADDR_WIDTH|longint||8|Width of the address bus (determines depth)|


## Ports

|Name|Direction|Type|Dimension|Description|
|-|-|-|-|-|
|clk_i|input|logic||Write clock|
|wr_en_i|input|logic||Write enable signal|
|wr_addr_i|input|logic [ADDR_WIDTH-1:0]||Write address|
|wr_data_i|input|logic [DATA_WIDTH-1:0]||Data to be written|
|rd_addr_i|input|logic [ADDR_WIDTH-1:0]||Read address|
|rd_data_o|output|logic [DATA_WIDTH-1:0]||Data read from memory|


## Description

### Purpose
This module implements a synchronous dual-port RAM with independent read and write clock domains. It supports configurable data width, address depth, and an optional output pipeline register to balance between latency and timing performance.

### Use Case
This module is designed for scenarios requiring asynchronous data buffering between two different clock domains (CDC). It is ideal for:
- **FIFO Buffers:** Acting as the storage core for asynchronous FIFOs where the producer and consumer operate at different frequencies.
- **Data Decoupling:** Buffering data streams in high-speed interfaces to prevent data loss during clock domain transitions.
- **Shared Memory:** Providing a bridge for data exchange between disparate processing units in a System-on-Chip (SoC) architecture.

| REVISION | DATE       | AUTHOR              | DESCRIPTION                                        |
|----------|------------|---------------------|----------------------------------------------------|
| 0.1      | 2026-07-28 | Ahasan Ullah Khalid | Initial version                                    |
| 1.0      | 2026-07-28 | Ahasan Ullah Khalid | Stable release                                     |
| 1.1      | 2026-08-01 | Foez Ahmed          | Ratified                                           |
| 2.1      | 2026-12-15 | Foez Ahmed          | Utilied Associative array instead or static        |

Author : Ahasan Ullah Khalid (aukhalid02@gmail.com)
