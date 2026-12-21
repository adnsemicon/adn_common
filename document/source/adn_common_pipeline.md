# adn_common_pipeline (module)

### Author: Foez Ahmed (foez.official@gmail.com)

### Source: adn_common_pipeline.sv

## Top IO

<img src="./adn_common_pipeline_top.svg">

## Parameters

|Name|Type|Dimension|Default|Description|
|-|-|-|-|-|
|DATA_WIDTH|int||32|Width of the input and output data buses|


## Ports

|Name|Direction|Type|Dimension|Description|
|-|-|-|-|-|
|arst_ni|input|logic||Active-low asynchronous reset|
|clk_i|input|logic||Rising-edge clock|
|clear_i|input|logic||Synchronous clear that discards pending pipeline data|
|data_in_i|input|logic [DATA_WIDTH-1:0]||Input payload|
|data_in_valid_i|input|logic||Input payload valid|
|data_in_ready_o|output|logic|||
|data_out_o|output|logic [DATA_WIDTH-1:0]||Registered output payload|
|data_out_valid_o|output|logic|||
|data_out_ready_i|input|logic|||


## Description

This module implements a common pipeline handshake interface for data transfer between clock domains or functional blocks. It provides a ready/valid interface with backpressure support, ensuring data integrity and flow control through a simple single-stage pipeline register. The design supports asynchronous active-low reset and synchronizes data on the rising clock edge, making it suitable for integration into larger SoC data paths where reliable data movement and status signaling are required.

Use case: This module is used to stage data through a pipeline register with handshake-based flow control. It is ideal for connecting IP blocks or clock domains where the producer and consumer operate asynchronously or have varying latency requirements. The pipeline asserts `data_out_valid_o` when valid data is present and respects `data_out_ready_i` from the downstream consumer to prevent data loss. The `data_in_ready_o` signal provides backpressure to the upstream sender when the pipeline is full or reset is active, ensuring no data is accepted unless it can be safely stored. This pattern is commonly used in register files, DMA descriptors, and interrupt handling logic where deterministic data transfer is needed without a full AXI or streaming interface.

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-20 | Foez Ahmed | Initial version                                        |
| 1.0      | 2026-12-20 | Foez Ahmed | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
