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
|data_in_ready_o|output|logic||Input ready/backpressure|
|data_out_o|output|logic [DATA_WIDTH-1:0]||Registered output payload|
|data_out_valid_o|output|logic||Output payload valid|
|data_out_ready_i|input|logic||Downstream ready/backpressure|


## Description

### Purpose
This module implements a one-entry elastic pipeline stage with registered payload data and
ready/valid flow control. It decouples an upstream producer from a downstream consumer while
retaining at most one data item.

### Use Case
This pipeline stage is suitable for adding a register boundary in a streaming datapath, improving
timing while preserving normal ready/valid backpressure. The synchronous clear input can be used
to discard pending pipeline data, while the asynchronous active-low reset restores the stage to
its empty state.

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-20 | Foez Ahmed | Initial version                                        |
| 1.0      | 2026-12-20 | Foez Ahmed | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
