# adn_common_clock_reset_if (interface)

### Author: Foez Ahmed (foez.official@gmail.com)

### Source: adn_common_clock_reset_if.sv

## Top IO

<img src="./adn_common_clock_reset_if_top.svg">

## Parameters

|Name|Type|Dimension|Default|Description|
|-|-|-|-|-|
|RST_ACTIVE_LOW|bit||1'b1|1: Active-low reset; 0: Active-high|
|RST_START_ASSERTED|bit||1'b0|1: Starts asserted at time 0|
|RST_PRE_DURATION|realtime||100ns|Pre-reset delay before asserting reset|
|RST_DURATION|realtime||100ns||
|RST_POST_DURATION|realtime||100ns|Post-reset stabilization duration|
|AUTO_APPLY_RST|bit||1'b0|1: Auto-apply reset at time AUTO_APPLY_TIME|
|AUTO_APPLY_TIME|realtime||100ns|Time at which the reset should auto-apply if enabled|
|CLK_FREQ|real||100.0e6|Default clock frequency in Hz|
|DUTY_CYCLE|real||50.0|Default clock duty cycle percentage|
|CLK_PHASE|realtime||0ns|Initial clock phase / start delay|
|CLK_START_VAL|bit||1'b0|Initial value before clock starts|
|AUTO_START_CLK|bit||1'b0|1: Auto-start clock at time AUTO_START_TIME|
|AUTO_START_TIME|realtime||500ns|Time at which the clock should auto-start if enabled|


## Description

## Ports

| Name   | Direction | Type  | Dimension | Description                           |
| ------ | --------- | ----- | --------- | ------------------------------------- |
| arst_n | output    | logic |           | Active-low asynchronous reset signal  |
| arst   | output    | logic |           | Active-high asynchronous reset signal |
| clk    | output    | logic |           | Generated primary clock signal        |
| clk_n  | output    | logic |           | Inverted / complementary clock signal |

## Purpose
The `adn_common_clock_reset_if` interface provides a comprehensive, configurable SystemVerilog simulation model and Bus Functional Model (BFM) for generating clock and reset signals. It encapsulates clock frequency, duty cycle, phase offset, and active-low/active-high reset sequencing into an intuitive, reusable interface for testbenches and verification environments.
## Use Case
This interface is primarily used in verification testbenches to eliminate boilerplate clock and reset generation logic. By providing standardized control tasks and functions (`start_clock`, `stop_clock`, `set_frequency`, `set_duty_cycle`, `apply_reset`, `apply_sync_reset`, `wait_cycles`), verification environments can:
- **Simplify Testbench Setup:** Replace redundant `forever #half_period clk = ~clk;` and manual reset toggling with a parameterized, self-contained interface instance.
- **Dynamic Clock Control:** Dynamically adjust clock frequency and duty cycle during simulation to verify multi-rate designs, frequency scaling (DVFS), or clock gating behaviors.
- **Synchronous & Asynchronous Reset Generation:** Execute precise, glitch-free reset assertion and deassertion sequences defined by physical time delays or clock cycle counts.
- **Cycle-Accurate Synchronization:** Utilize built-in cycle counters (`clk_cycle_count`), edge alignment flags (`is_aligned`), and waiting utilities (`wait_cycles`) for deterministic testbench stimulus and sampling.

## Built-in Methods

- ### Configure clock frequency dynamically (Hz)
```systemverilog
function automatic bit set_frequency(input real freq = 100.0e6);
```

- ### Query functions
```systemverilog
function automatic real get_frequency();
```

- ### Returns the current timeperiod
```systemverilog
function automatic realtime get_period();
```

- ### Configure clock duty cycle dynamically (percentage: 0.0 < duty < 100.0)
```systemverilog
function automatic bit set_duty_cycle(input real duty = 50.0);
```

- ### Returns the current duty cycle
```systemverilog
function automatic real get_duty_cycle();
```

- ### Returns the current state of reset
```systemverilog
function automatic bit is_reset_asserted();
```

- ### Enable or disable clock generation
```systemverilog
function automatic bit set_clock_enable(input bit enable);
```

- ### Start clock generator, optionally specifying frequency and duty cycle
```systemverilog
task automatic start_clock(input real freq = 0.0, input real duty = 0.0);
```

- ### Stop clock generator safely (by default waiting for negedge clk to prevent runt pulses)
```systemverilog
task automatic stop_clock(input bit wait_for_negedge = 1'b1);
```

- ### Wait for N clock edges
```systemverilog
task automatic wait_cycles(input int unsigned count = 1, input logic edge_positive = 1);
```

- ### Assert reset immediately
```systemverilog
task automatic assert_reset();
```

- ### Deassert reset immediately
```systemverilog
task automatic deassert_reset();
```

- ### Apply asynchronous reset sequence with configurable phases
```systemverilog
task automatic apply_reset(input realtime reset_duration = RST_DURATION, input realtime post_reset_duration = reset_duration, input realtime pre_reset_duration = post_reset_duration, input bit stop_clock_during_reset = 1'b0);
```

- ### Apply reset synchronously for a specified number of clock cycles
```systemverilog
task automatic apply_sync_reset(input int unsigned reset_cycles = 10, input int unsigned post_reset_cycles = 10, input int unsigned pre_reset_cycles = 0);
```

- ### Wait until reset is deasserted
```systemverilog
task automatic wait_for_reset_done();
```

| REVISION | DATE       | AUTHOR     | DESCRIPTION                                                 |
|----------|------------|------------|-------------------------------------------------------------|
| 0.1      | 2026-11-05 | Foez Ahmed | Initial version                                             |
| 1.0      | 2026-11-05 | Foez Ahmed | Stable release                                              |
| 1.1      | 2027-01-01 | Foez Ahmed | Documentation Update                                        |

Author : Foez Ahmed (foez.official@gmail.com)
