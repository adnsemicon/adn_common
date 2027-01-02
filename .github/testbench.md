# Testbench Guideline

This guideline defines the structure, naming, macros, logging, and reporting conventions for ADN testbenches.

## Goals

A testbench should:

1. Use one consistent module structure.
2. Initialize standard reporting with `TESTBENCH_SETUP`.
3. Separate test setup, stimulus, checking, and cleanup.
4. Use `NOTE_CASE` for PASS/FAIL accounting.
5. Use `TEST`, `COUNT`, `VCD`, and `DEBUG` consistently.
6. Produce an unambiguous final PASS/FAIL result.

## Base Testbench Structure

Use `<dut>_tb` as the project naming convention for the module name. Organize the module in the following order:

```systemverilog
module <dut>_tb;

  `TESTBENCH_SETUP

  // IMPORTS

  // LOCALPARAMS

  // TYPEDEFS

  // SIGNALS

  // VARIABLES

  // INTERFACES

  // CLASSES

  // ASSIGNMENTS

  // RTLS

  // METHODS

  // SEQUENTIALS

  // PROCEDURALS

endmodule
```

Keep empty sections in place for generated testbenches. Remove only sections that are genuinely unused when the testbench is maintained manually.

## Standard Initialization

Invoke `TESTBENCH_SETUP` once at module scope, immediately after the module declaration:

```systemverilog
module testbench_example;

  `TESTBENCH_SETUP

  // Remaining testbench declarations

endmodule
```

`TESTBENCH_SETUP` provides the standard test lifecycle:

- Prints `TEST STARTED` at the beginning of simulation.
- Sets the time format to nanoseconds.
- Sets `TOP` to the hierarchical testbench name.
- Reads `TEST`, `COUNT`, `VCD`, and `DEBUG` command-line values.
- Applies defaults when options are omitted.
- Creates the VCD file name when VCD dumping is enabled.
- Creates the PASS/FAIL coverage group.
- Prints totals and the final test result during finalization.

Do not duplicate standard initialization by creating separate initial or final blocks for these values.

## Macro Reference

| Macro             | Type      | Purpose                                                       |
| ----------------- | --------- | ------------------------------------------------------------- |
| `PASSED_CASES`    | `longint` | Number of successful checks recorded with `NOTE_CASE`.        |
| `FAILED_CASES`    | `longint` | Number of failed checks recorded with `NOTE_CASE`.            |
| `TOP`             | `string`  | Hierarchical name of the simulated testbench top.             |
| `TEST`            | `string`  | Selected test name.                                           |
| `COUNT`           | `int`     | Requested number of test iterations.                          |
| `VCD`             | `int`     | Enables VCD setup and dumping.                                |
| `DEBUG`           | `int`     | Controls PASS message verbosity.                              |
| `TESTBENCH_SETUP` | macro     | Initializes standard reporting and command-line options.      |
| `DUMPVARS`        | macro     | Starts `$dumpvars` after `#1step` when VCD output is enabled. |
| `NOTE_CASE`       | macro     | Records a PASS/FAIL condition and prints the result.          |

## Command-Line Options

Pass options using the simulator's plusargs syntax.

| Option           | Default     | Purpose                         |
| ---------------- | ----------- | ------------------------------- |
| `TEST=<name>`    | `"default"` | Select a test scenario.         |
| `COUNT=<number>` | `1`         | Request a test iteration count. |
| `VCD=<0 or 1>`   | `0`         | Enable VCD setup and dumping.   |
| `DEBUG=<level>`  | `0`         | Control passing-result logging. |

Use `TEST` to select scenarios without recompiling the testbench:

```systemverilog
case (`TEST)
  "reset": run_reset_test();
  "arithmetic": run_arithmetic_test();
  "default": run_default_test();
  default: `NOTE_CASE(0, 0, ("Unknown TEST: %s", `TEST));
endcase
```

The default branch must fail explicitly. Never silently accept an unknown test name.

`COUNT` is the testbench's requested iteration count. Validate it when a test relies on a bounded range, or use it as an iteration limit.

## `NOTE_CASE`

Use `NOTE_CASE` for every explicit test assertion and result tally:

```systemverilog
`NOTE_CASE(__RESULT__, __DEBUG__=0, __MESSAGE__=())
```

### Arguments

- `__RESULT__` is required and must be an expression returning a boolean condition.
- `__DEBUG__` is optional and defaults to `0`. It controls whether a passing result is printed.
- `__MESSAGE__` is optional and defaults to no custom text. It is a complete `$display` argument list enclosed in parentheses.

```systemverilog
`NOTE_CASE(data_out === expected);
`NOTE_CASE(data_out === expected, 2);
`NOTE_CASE(data_out === expected, 1,
           ("Mismatch at addr %0h: got %0h", addr, data_out));
```

### Rules

1. Prefer `===` or `!==` for precise 4-state comparisons.
2. Increment and print PASS/FAIL output only through `NOTE_CASE`; do not maintain duplicate counters.
3. Use lower debug thresholds for normal PASS results and higher thresholds for repetitive or optional details.
4. Always record failures, even when debug output is disabled.
5. Include address, expected value, actual value, or operation context in failure messages.
6. Use the third argument only with an explicitly supplied second argument.

### Debug Levels

Use consistent debug levels when possible:

| Level | Intended use                                     |
| ----- | ------------------------------------------------ |
| `0`   | Critical results and important failures          |
| `1`   | Normal test checkpoints and concise pass results |
| `2`   | Detailed transaction or iteration reporting      |
| `3+`  | High-volume diagnostic information               |

At runtime, a passing result is printed only when `__DEBUG__ <= DEBUG`. Failures are always printed regardless of `DEBUG`.

## `DUMPVARS`

Use `DUMPVARS` to configure hierarchical VCD dumping:

```systemverilog
`DUMPVARS(__ARGS__)
```

Arguments are forwarded directly to `$dumpvars`. Include the argument parentheses inside the macro call:

```systemverilog
`DUMPVARS();                 // Dump the default hierarchy
`DUMPVARS((0));              // Pass level 0 to $dumpvars
`DUMPVARS((1, dut_instance)); // Dump one level below a specific hierarchy
```

The macro waits `#1step`, and `$dumpvars` is enabled only when `VCD` is nonzero. It does not block the calling process.

Call `DUMPVARS` from module scope or an appropriate procedural scope after the hierarchy and DUT have been declared.

## Clock, Reset, and Interfaces

Use shared clock/reset interfaces for clock and reset control when available.

```systemverilog
adn_common_clock_reset_if ctrl_if ();

initial begin
  ctrl_if.apply_reset();
  ctrl_if.start_clock();
  ctrl_if.wait_cycles(10);
end
```

Rules:

1. Create clocks and resets in one location.
2. Use a named clock/reset interface rather than separate ad hoc registers.
3. Keep reset assertions and deassertions deterministic.
4. Wait for reset completion before beginning stimulus.
5. Synchronize signal changes to clock edges or interface methods.

## Stimulus and Checking

Separate long-running flows into tasks or methods:

```systemverilog
task automatic run_arithmetic_test();
  // Drive DUT inputs.
  // Wait for the response.
  `NOTE_CASE(result === expected, 1,
             ("Arithmetic result mismatch: got %0h, expected %0h",
              result, expected));
endtask
```

Prefer `task` for flows that require timing and `function` for pure calculations or reference behavior.

### Naming

- Use lowercase snake_case for signals and variables.
- Use `_i`, `_o`, and `_io` suffixes for DUT ports.
- Use descriptive task names such as `apply_reset`, `send_transaction`, or `check_result`.
- Use uppercase snake_case for macros.
- Use names with test meaning, not generic names such as `test1` or `check_all`.

### Timing

1. Avoid undifferentiated delays such as `#100`; use cycles or named timing constants.
2. Use `@(posedge clk)` or a clock interface for edge-synchronous stimulus.
3. Use `@(negedge clk)` only when sampling or drive timing specifically requires it.
4. Keep timeout protection around waits that may block indefinitely.
5. Call `$finish` only after stimulus and standard cleanup are complete.

## Test Scenario Template

```systemverilog
module testbench_example;

  `TESTBENCH_SETUP

  adn_common_clock_reset_if ctrl_if ();

  logic clk;
  logic rst_n;

  initial begin
    ctrl_if.apply_reset();
    ctrl_if.start_clock();

    ctrl_if.wait_cycles(10);

    case (`TEST)
      "TC_001": begin
        // Run scenario TC_001.
        `NOTE_CASE(clk === 1'b1, 1, ("Clock active"));
      end
      "default": begin
        // Run the default scenario.
        `NOTE_CASE(clk === 1'b1, 1, ("Clock active"));
      end
      default: begin
        `NOTE_CASE(0, 0, ("Unknown TEST: %s", `TEST));
      end
    endcase

    $finish;
  end

endmodule
```

## Final Report

Do not implement a separate final test summary. `TESTBENCH_SETUP` prints:

- `TEST ENDED`
- Passed case count
- Failed case count
- `TEST PASSED` or `TEST FAILED`

The test report is passed only when:

```systemverilog
`FAILED_CASES == 0 && `PASSED_CASES != 0
```

A testbench with no recorded cases fails, even if it has no failures.

## Anti-Patterns

Avoid:

1. Omitting `TESTBENCH_SETUP`.
2. Reimplementing the standard counter macros.
3. Printing PASS/FAIL and manually changing counters outside `NOTE_CASE`.
4. Silently accepting an unknown `TEST`.
5. Using `#100` without an explanation or named timing parameter.
6. Beginning stimulus before reset and clock initialization complete.
7. Blocking forever with no timeout.
8. Calling `$finish` from an individual check instead of ending the scenario normally.
9. Using unbounded custom debug print logic instead of `DEBUG` and `NOTE_CASE`.
10. Leaving testbench output without a final PASS/FAIL result.

## Quick Checklist

Before completing a testbench:

- [ ] The file header describes the purpose and test cases.
- [ ] `TESTBENCH_SETUP` appears once at module scope.
- [ ] `TEST`, `COUNT`, `VCD`, and `DEBUG` are read only through standard behavior.
- [ ] Every expected or checked condition uses `NOTE_CASE`.
- [ ] Failure messages include useful diagnostic values.
- [ ] Unknown test names fail explicitly.
- [ ] Reset and clock initialization occur before stimulus.
- [ ] VCD setup uses `DUMPVARS` and `VCD`.
- [ ] Blocking waits have timeout protection.
- [ ] `$finish` occurs after the scenario and checks are complete.
- [ ] The standard final report is not duplicated or overridden.
