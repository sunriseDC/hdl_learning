| :zap:         practice |
|------------------------|

# Task 4: Testbench For Parameterized Counter

Write a testbench for the parameterized counter.

Write the code in [tb/tb_counter_param.sv](/Users/oleksandrmehed/Documents/incubator/tb/tb_counter_param.sv).

## DUT

Use [rtl/counter_param.v](/Users/oleksandrmehed/Documents/incubator/rtl/counter_param.v) as the DUT.

## Required Work

- create a testbench top module
- instantiate the DUT
- override parameter values or keep defaults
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

## Simple TB Plan

The testbench should:

1. declare TB signals
2. instantiate the DUT
3. decide whether to override parameters or keep defaults
4. generate clock
5. apply reset
6. check hold behavior
7. check increment behavior
8. check wrap behavior
9. check carry pulse
10. finish simulation

> [!TIP]
> It is useful to try one version with default parameters and one version with explicit parameter override.
