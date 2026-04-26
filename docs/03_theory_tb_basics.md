# [THEORY] Theory 2: First Testbench Basics

The second step is the first verification step.

A testbench is a simulation-only module used to check the design.

It is not part of the final hardware.

## What Is A Testbench

A testbench:

- creates input stimulus
- observes outputs
- checks behavior

The design module is often called the DUT:

- Device Under Test

## Why A Testbench Is Needed

A module may look correct in code and still behave incorrectly.

A testbench helps check:

- reset behavior
- counting behavior
- wrap behavior

This is why each task should be checked before moving further.

## Top Module For Simulation

In simulation, there is usually one top module.

That top module is the testbench.

The testbench:

- instantiates the DUT
- drives DUT inputs
- observes DUT outputs

Simple shape:

```verilog
module tb;

endmodule
```

## Module Instantiation

To test a module, it must be instantiated inside the testbench.

Example:

```verilog
counter_runtime dut (
    .i_clk      (clk),
    .i_rst_n    (rst_n),
    .i_enable   (enable),
    .i_max_value(max_value),
    .o_value    (value),
    .o_carry    (carry)
);
```

This means:

- create one instance of `counter_runtime`
- give the instance a local name, here it is `dut`
- connect each DUT port to a TB signal

### How Port Connections Work

This project uses named port connections:

```verilog
.i_clk(clk)
```

This means:

- connect DUT port `i_clk`
- to TB signal `clk`

This style is useful because:

- connections stay readable
- port order is less error-prone
- adding or removing ports is easier to track

Important rule:

- the signal width and meaning should match the DUT port

Example:

- connect a 1-bit reset signal to a 1-bit reset port
- connect a 4-bit vector to a 4-bit value port

## `initial` Block

An `initial` block runs once from the start of simulation.

It is often used in a testbench for:

- reset generation
- input stimulus
- finish condition

Example:

```verilog
initial begin
    rst_n = 1'b0;
    enable = 1'b0;
    #20;
    rst_n = 1'b1;
end
```

## Time Delay

`#` is a simulation delay.

Example:

```verilog
#10;
```

This means:

- wait for 10 simulation time units

The exact meaning of one time unit depends on the `timescale` directive.

It is also possible to write delay values with explicit time units.

Examples:

```verilog
#10ns;
#5us;
#1ms;
```

This means:

- wait `10 ns`
- wait `5 us`
- wait `1 ms`

This style is often easier to read than converting everything into one base unit.

Example with:

```verilog
`timescale 1ns/1ps
```

all of the following describe time delays clearly:

```verilog
#20ns;
#1us;
#500us;
```

Numeric delays without suffix are also valid:

```verilog
#20;
```

but then the real time value depends directly on `timescale`.

> [!TIP]
> For readability in testbenches, delays like `#10ns`, `#1us`, and `#1ms` are often easier to understand than plain numbers.

## `timescale`

`timescale` defines simulation time units and time precision.

Example:

```verilog
`timescale 1ns/1ps
```

This means:

- simulation time unit is `1 ns`
- simulation precision is `1 ps`

So:

- `#5` means `5 ns`

## Clock Generation In TB

A testbench often generates a free-running clock.

Example:

```verilog
initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end
```

This creates a clock that toggles every `5` time units.

> [!IMPORTANT]
> A testbench is written to verify the design. It is not synthesized into hardware.

> [!TIP]
> The first TB should stay small and easy to read.
