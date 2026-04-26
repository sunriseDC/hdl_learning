| :zap:         practice |
|------------------------|

# Task 2: Testbench For Counter With Input Limit

Write a testbench for the counter with runtime maximum value.

Write the code in [tb/tb_counter_runtime.sv](/Users/oleksandrmehed/Documents/incubator/tb/tb_counter_runtime.sv).

## DUT

Use [rtl/counter_runtime.v](/Users/oleksandrmehed/Documents/incubator/rtl/counter_runtime.v) as the DUT.

## Required Work

- create a testbench top module
- instantiate the DUT
- generate clock
- apply active-low reset
- drive `i_enable`
- observe `o_value`
- observe `o_carry`

## What To Check

- after reset, value is zero
- when disabled, the counter holds value
- when enabled, the counter increments
- when maximum is reached, the counter wraps
- `o_carry` pulses on wrap

## More Detailed TB Plan

The testbench should do the following in order:

1. declare signals connected to the DUT
2. instantiate the DUT
3. generate a periodic clock
4. keep reset active for a short time
5. release reset
6. keep `i_enable = 0` and check that the value does not change
7. set `i_enable = 1` and let the counter run
8. apply one `i_max_value`
9. check wrap and carry
10. apply another `i_max_value`
11. check wrap and carry again
12. finish the simulation

> [!IMPORTANT]
> This is the first full verification task. Keep it simple and readable.

> [!WARNING]
> Do not continue to the next design task until this TB checks the counter correctly.
