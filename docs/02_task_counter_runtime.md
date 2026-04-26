| :zap:         practice |
|------------------------|

# Task 1: Counter With Input Limit

Create a module that counts from `0` to a maximum value provided through an input.

Write the code in [rtl/counter_runtime.v](/Users/oleksandrmehed/Documents/incubator/rtl/counter_runtime.v).

## Required Ports

- `i_clk`
- `i_rst_n`
- `i_enable`
- `i_max_value`
- `o_value`
- `o_carry`

## Required Behavior

- when `i_rst_n = 0`, `o_value = 0`
- when `i_enable = 0`, the value must not change
- when enabled, the value increments
- when the value reaches `i_max_value`, it wraps to `0`
- `o_carry` must pulse when wrap happens


> [!WARNING]
> `o_carry` should be a pulse, not a permanent `1`.
