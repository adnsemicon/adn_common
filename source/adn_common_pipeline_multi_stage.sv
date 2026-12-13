/*

The `adn_common_pipeline_multi_stage` module provides a parameterized, ready/valid handshaking pipeline with configurable depth.

- **Pass-through (STAGES = 0)**: Combinational bypass with no registers.
- **Single stage (STAGES = 1)**: Instantiates one `adn_common_pipeline` register slice.
- **Multi-stage (STAGES > 1)**: Cascades multiple `adn_common_pipeline` instances to form a deep pipeline.

Each stage implements skid-buffer style flow control, allowing backpressure to propagate upstream while maintaining throughput when downstream is ready. The pipeline supports asynchronous active-low reset (`arst_ni`) and a synchronous `clear_i` to flush all valid bits.

## Use Cases

| Scenario | Description |
|----------|-------------|
| **CDC / Clock Domain Crossing** | Insert pipeline stages to meet timing when crossing clock domains or long combinational paths. |
| **Backpressure Management** | Decouple producer/consumer with ready/valid handshaking; skid-buffer stages absorb bubbles without stalling upstream. |
| **Timing Closure** | Break critical paths by adding registered pipeline stages (STAGES > 1) for high-frequency designs. |
| **Stream Processing** | Buffer streaming data (AXI-Stream, custom protocols) while preserving ordering and flow control. |
| **FIFO Replacement** | Lightweight alternative to full FIFOs when only a few stages of elasticity are needed. |
| **Reset / Flush Control** | Use `clear_i` to synchronously invalidate all pipeline contents during soft-reset or error recovery. |

| REVISION | DATE       | AUTHOR          | DESCRIPTION                                            |
|----------|------------|-----------------|--------------------------------------------------------|
| 0.1      | 2026-12-13 | Foez Ahmed | Initial version                                        |
| 1.0      | 2026-12-13 | Foez Ahmed | Stable release                                         |

Author : Foez Ahmed (foez.official@gmail.com)
This file is part of adnsemicon/adn_common
Copyright (c) 2026 ADN Semiconductors
Licensed under the MIT License
See LICENSE file in the project root for full license information

*/
