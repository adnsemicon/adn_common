# adn_common_pipeline_multi_stage (module)

### Author: Foez Ahmed (foez.official@gmail.com)

### Source: adn_common_pipeline_multi_stage.sv

## Top IO

<img src="./adn_common_pipeline_multi_stage_top.svg">

## Parameters

|Name|Type|Dimension|Default|Description|
|-|-|-|-|-|
|DATA_WIDTH|int||32||
|STAGES|int||1||


## Ports

|Name|Direction|Type|Dimension|Description|
|-|-|-|-|-|
|arst_ni|input|logic|||
|clk_i|input|logic||Rising-edge clock|
|clear_i|input|logic|||
|data_in_i|input|logic [DATA_WIDTH-1:0]||Input data|
|data_in_valid_i|input|logic||Input data valid|
|data_in_ready_o|output|logic||Input ready (backpressure upstream)|
|data_out_o|output|logic [DATA_WIDTH-1:0]||Output data|
|data_out_valid_o|output|logic||Output data valid|
|data_out_ready_i|input|logic||Output ready (backpressure from downstream)|


## Description

# ADN Common Multi-Stage Pipeline

A parameterized, ready/valid handshaking pipeline with configurable depth.

## Purpose
Provides a flexible multi-stage pipeline register chain that supports:
- **Zero stages** (combinational pass-through)
- **Single stage** (direct `adn_common_pipeline` instance)
- **Multiple stages** (automatically cascaded `adn_common_pipeline` instances)

Each stage implements skid-buffer style flow control with backpressure propagation, allowing elastic buffering between producer and consumer clock domains or logic blocks.

## Key Features
- Parameterizable `DATA_WIDTH` and `STAGES` (>= 0)
- Asynchronous active-low reset (`arst_ni`) with synchronous clear (`clear_i`)
- Full ready/valid handshaking on both upstream and downstream interfaces
- Automatic generation of optimal structure based on `STAGES` value

## Use Cases
- **Clock domain crossing elasticity**: Insert between asynchronous clock domains to absorb metastability and provide buffering
- **Timing closure**: Break long combinational paths by adding registered pipeline stages
- **Flow control matching**: Connect high-throughput producers to slower consumers with backpressure
- **Packet/transaction buffering**: Hold transactions during arbitration or resource contention
- **Stream processing**: Pipeline data transformation stages (e.g., encryption, compression, formatting)
- **Zero-latency bypass**: Configure `STAGES=0` for direct connection when pipeline not needed

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-13 | Foez Ahmed | Initial version                                        |
| 1.0      | 2026-12-13 | Foez Ahmed | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
