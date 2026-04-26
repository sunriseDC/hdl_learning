| :zap:         practice |
|------------------------|

# Task 3: Counter With Parameter Limit

Create a module that counts from `0` to a maximum value set by parameter.

Write the code in [rtl/counter_param.v](/Users/oleksandrmehed/Documents/incubator/rtl/counter_param.v).

## Required Ports

- `i_clk`
- `i_rst_n`
- `i_enable`
- `o_value`
- `o_carry`

## Required Behavior

- when `i_rst_n = 0`, `o_value = 0`
- when `i_enable = 0`, the value must not change
- when enabled, the counter increments
- when the value reaches the parameter maximum value, it wraps to `0`
- `o_carry` pulses on wrap


> [!TIP]
> The design is very similar to Task 1. The main difference is where the limit comes from.
