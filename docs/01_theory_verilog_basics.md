# [THEORY] Theory 1: First Verilog Elements

This first task needs only a small part of Verilog, but it is important to understand the role of each element before writing code.

## Module Definition

A module is a hardware block.

Simple example:

```verilog
module my_block (
    input  wire i_clk,
    input  wire i_rst_n,
    input  wire i_enable,
    output wire o_flag
);

endmodule
```

Meaning:

- `module my_block` starts the module description
- the name of the block is `my_block`
- ports are listed inside `(...)`
- `endmodule` closes the module

## Input And Output Ports

Ports connect one module to another.

Example:

```verilog
module pass_signal (
    input  wire i_a,
    output wire o_b
);

    assign o_b = i_a;

endmodule
```

In this example:

- `i_a` is an input
- `o_b` is an output
- `wire` is a simple signal type for connections

Common naming style used in this project:

- `i_` for input
- `o_` for output
- `_n` at the end means active-low

So `i_rst_n` means:

- this is an input
- it is a reset
- it is active when equal to `0`

## `logic` And `wire`

In older Verilog code, `reg` is often used for signals assigned inside an `always` block.

In SystemVerilog, `logic` is usually easier to read and explain.

In this project:

- use `logic` for signals assigned in `always` blocks
- use `wire` for simple continuous connections shown with `assign`

This is a teaching choice to make the code easier to understand at the beginning.

Important note:

- `logic` does not automatically mean "hardware register"
- a real register appears when a signal is assigned in clocked sequential logic

Example:

```verilog
logic [3:0] r_count;
wire        w_equal;

assign w_equal = (r_count == 4'd9);
```

## What Is `assign`

`assign` is used for continuous assignment.

Example:

```verilog
assign o_b = i_a;
```

This means:

- whenever `i_a` changes
- `o_b` changes immediately according to the expression

This is combinational logic.

## What Is Combinational Logic

Combinational logic has no memory.

Its output depends only on the current input values.

Examples:

- decoder
- mux
- compare logic
- arithmetic expression without storage

Example:

```verilog
assign o_equal = (i_a == i_b);
assign o_sum   = i_x + i_y;
```

## What Is `always`

`always` describes behavior that must be evaluated repeatedly.

There are two common uses:

- combinational `always`
- sequential `always`

For Task 1, the most important one is sequential `always`, because a counter stores a value.

Combinational example form:

```verilog
always @(*) begin
    out = i_a & i_b;
end
```

Here `(*)` means:

- automatically include all signals used inside the block in the sensitivity list
- re-evaluate the block when any of those signals change

This is the common way to describe combinational logic in a procedural block.

So:

- `always @(*)` is typically used for combinational logic
- `always @(posedge i_clk or negedge i_rst_n)` is typically used for clocked sequential logic

Example:

```verilog
always @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
        r_value <= 4'd0;
    end else begin
        r_value <= r_value + 1'b1;
    end
end
```

## Why Clock And Reset Are Needed

The clock defines when stored values may change.

Without a clock:

- a stored value would not have a defined update moment

The reset sets the design into a known state.

Without a reset:

- the initial value of registers may be unknown in simulation

In this project:

- values update on the positive edge of the clock
- reset is active-low

So:

- `posedge i_clk` means update on rising clock edge
- `negedge i_rst_n` means react when reset goes from `1` to `0`

## Blocking And Non-Blocking Assignment

Verilog has two assignment styles inside procedural blocks.

Blocking assignment:

```verilog
a = b;
```

Non-blocking assignment:

```verilog
a <= b;
```

Basic rule for this project:

- use `<=` in clocked sequential logic
- use `=` in simple combinational procedural logic

Why this matters:

- blocking assignment updates immediately inside the current block
- non-blocking assignment schedules the update for the end of the current time step

Simple way to think about it:

- `=` means "update now inside this procedure"
- `<=` means "this register gets its new value on this clock event"

Combinational example with blocking assignment:

```verilog
always @(*) begin
    tmp = i_a;
    out = tmp & i_b;
end
```

Here `tmp` changes immediately inside the block, so `out` uses the updated value.

Example:

```verilog
always @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
        r_a <= 1'b0;
        r_b <= 1'b0;
    end else begin
        r_a <= i_x;
        r_b <= r_a;
    end
end
```

This behaves like two registers in series.

Important result:

- `r_b` gets the old value of `r_a`
- not the value of `i_x` from the same clock edge

If blocking assignment were used here:

```verilog
always @(posedge i_clk or negedge i_rst_n) begin
    if (!i_rst_n) begin
        r_a = 1'b0;
        r_b = 1'b0;
    end else begin
        r_a = i_x;
        r_b = r_a;
    end
end
```

then `r_b` would see the new value of `r_a` immediately inside the block, which does not match the intended two-register behavior.

> [!WARNING]
> For clocked logic in this project, use non-blocking assignment `<=`.

## Registers And Simple Data Types

A register is a signal that stores a value between clock edges.

For this task, the main useful data types are:

- `wire`
- `logic`

Typical usage:

- `wire` for connections and continuous assignments
- `logic` for outputs or internal signals assigned in an `always` block

Example:

```verilog
logic [3:0] r_count;
wire       w_wrap;
```

This means:

- `r_count` is a 4-bit stored value
- `w_wrap` is a 1-bit connection signal

## Vectors

A vector is a multi-bit signal.

Example:

```verilog
logic [3:0] count_value;
wire  [6:0] seg_data;
```

Meaning:

- `count_value` is a 4-bit vector
- `seg_data` is a 7-bit vector

Bit indexing:

- `[3:0]` means bits `3, 2, 1, 0`
- bit `3` is the most significant bit in this vector
- bit `0` is the least significant bit

Examples:

```verilog
count_value = 4'd9;
seg_data[0]
seg_data[6:0]
```

Vectors are needed in this project for:

- counter values
- maximum values
- seven-segment outputs

## `if` Blocks

`if` is used to choose one action or another.

Example:

```verilog
if (!i_rst_n) begin
    r_count <= 0;
end else if (i_enable) begin
    r_count <= r_count + 1'b1;
end else begin
    r_count <= r_count;
end
```

This is the base pattern for the first task.

## Basic Operators

Logical operators:

- `!` logical NOT
- `&&` logical AND
- `||` logical OR

Comparison operators:

- `==` equal
- `!=` not equal
- `<`, `>`, `<=`, `>=`

Arithmetic operators:

- `+`
- `-`

Bit operators often seen later:

- `&`
- `|`
- `^`

## Expressions

An expression is a combination of values and operators.

Examples:

```verilog
i_enable && (r_count == P_MAX_VALUE)
r_count + 1'b1
!i_rst_n
```

These expressions may be used:

- in `if` conditions
- on the right side of assignments

> [!IMPORTANT]
> Use active-low reset everywhere: `if (!i_rst_n) ...`

> [!TIP]
> For Task 1, focus on understanding ports, one clocked `always` block, `if`, expressions, and `<=`.
