# [THEORY] Theory 3: Runtime Configuration And Parameters

An input port carries a value that may change during simulation.

A parameter is different:

- parameter: fixed at instantiation time
- input: can change while the design runs

## What Is A Parameter

A parameter is a constant used to configure a module when it is instantiated.

Typical uses:

- select maximum counter value
- select vector width
- choose a fixed build-time option

Example idea:

- one counter instance may count to `9`
- another counter instance may count to `5`
- both may use the same module source with different parameter values

This is useful when the hardware structure should be similar, but some constant values should differ between instances.

Example of module declaration with parameters:

```verilog
module counter_param #(
    parameter integer P_MAX_VALUE = 9,
    parameter integer P_WIDTH = 4
) (
    input  wire                i_clk,
    input  wire                i_rst_n,
    input  wire                i_enable,
    output logic [P_WIDTH-1:0] o_value,
    output logic               o_carry
);

endmodule
```

In this example:

- `P_MAX_VALUE` is the counter limit
- `P_WIDTH` is the output vector width
- both parameters have default values

## Parameter Versus Input

Parameter:

- chosen before simulation starts
- fixed for one module instance
- used for structural configuration

Input:

- driven by another signal
- may change during simulation
- used for runtime behavior

## Static Module Configuration

Module parameters are static.

This means:

- a parameter value is selected when the module is instantiated
- it becomes part of the module structure
- it is not a runtime control signal

Because of that, it is not possible to change a parameter during normal simulation or in real hardware operation.

In real hardware, a module is a connected hardware block:

- gates
- wires
- flip-flops

Parameter values help define that hardware before it starts running.

After that:

- the structure already exists
- the parameter is fixed for that module instance

## Why Input Can Change

An input is a real signal connected to the module.

Signals can change over time:

- in simulation
- in real hardware

So an input may be used for runtime control of behavior.

That is why an input-based limit can change while the design is running.

## What A Real Module Is

A real hardware module is not a software function call.

It is a hardware block whose outputs depend on:

- current input values
- and, for sequential logic, stored internal state

Examples:

- combinational decoder output depends only on current inputs
- counter output depends on current inputs and stored count value

For these two counter versions:

- the parameter-based version has a fixed structural limit
- the input-based version has a runtime-controlled limit

> [!IMPORTANT]
> The counter logic stays almost the same. Only the source of the limit changes.
