| :zap:         practice |
|------------------------|

# Task 6: Top Module With Counters And Generated Decoders

Create a top module that connects counter instances and seven-segment decoders.

Write the code in [rtl/clock_display_top.v](/Users/oleksandrmehed/Documents/incubator/rtl/clock_display_top.v).

Write the testbench in [tb/tb_clock_display_top.sv](/Users/oleksandrmehed/Documents/incubator/tb/tb_clock_display_top.sv).

## Goal

Build a clock top module that:

- instantiates counter modules
- produces clock digits
- instantiates `seven_seg_decoder` with a `generate` block

## Suggested Structure

```mermaid
flowchart LR
    CLK["i_clk"] --> S0["sec_low"]
    S0 -->|carry| S1["sec_high"]
    S1 -->|carry| M0["min_low"]
    M0 -->|carry| M1["min_high"]
    M1 -->|carry| H0["hour_low"]
    H0 -->|carry or custom logic| H1["hour_high"]

    H1 --> D0["decoder[0]"]
    H0 --> D1["decoder[1]"]
    M1 --> D2["decoder[2]"]
    M0 --> D3["decoder[3]"]
    S1 --> D4["decoder[4]"]
    S0 --> D5["decoder[5]"]
```

## Required Work

- instantiate the required counters
- connect carry signals between stages
- collect digit values
- instantiate decoder modules with `generate`
- connect decoder outputs to seven-segment outputs

## What To Check

- reset behavior
- second increment
- minute rollover
- hour rollover
- segment outputs follow digit values

## Simple TB

The testbench should:

- generate clock
- apply active-low reset
- observe digit-related behavior through segment outputs
- check several rollover points

> [!WARNING]
> Hours require special logic. A plain decimal chain is not enough for `00..23`.
