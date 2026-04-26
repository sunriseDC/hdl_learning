# [THEORY] Theory 4: Instantiation Of Parameterized Modules

Parameterized modules are instantiated with an optional parameter override block.

General form:

```verilog
module_name #(
    .PARAM_A(value_a),
    .PARAM_B(value_b)
) instance_name (
    .port_a(signal_a),
    .port_b(signal_b)
);
```

## How To Change Parameter Value

If a parameter must be changed, add the `#(...)` block before the instance name.

Example:

```verilog
counter_param #(
    .P_MAX_VALUE(5),
    .P_WIDTH    (3)
) dut (
    .i_clk   (clk),
    .i_rst_n (rst_n),
    .i_enable(enable),
    .o_value (value),
    .o_carry (carry)
);
```

This means:

- create one `counter_param` instance
- override `P_MAX_VALUE`
- override `P_WIDTH`

## How To Keep Default Parameter Value

If the default parameter values are good enough, the parameter override block may be omitted.

Example:

```verilog
counter_param dut (
    .i_clk   (clk),
    .i_rst_n (rst_n),
    .i_enable(enable),
    .o_value (value),
    .o_carry (carry)
);
```

In this case:

- the module uses parameter values written inside the module declaration

## How Port Connections Work

Port connections still use the same named association style:

```verilog
.o_value(value)
```

Meaning:

- connect DUT port `o_value`
- to TB signal `value`

## Why Parameter Override Is Separate From Port Connection

Parameters and ports serve different roles:

- parameters define module configuration before it runs
- ports connect signals during operation

So the syntax also stays separate:

- `#(...)` for parameters
- `(...)` for ports

> [!IMPORTANT]
> A parameter override happens at instantiation time, not during simulation.
