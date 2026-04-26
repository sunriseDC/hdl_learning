<p><span style="display:inline-block;padding:4px 10px;border-radius:999px;background:#FFF4E5;color:#B06000;font-weight:600;">◌ Overview</span></p>

# Project Overview

This is a beginner Verilog task for learning how to build a digital clock step by step.

## What Will Be Built

The current stage of the task contains:

- a clock core that counts `HH:MM:SS`
- six outputs for seven-segment indicators

## Who The Task Is For

This task is designed for a first introduction to Verilog:

- no HDL background is required
- each part is small
- each part should be verified before moving further

> [!IMPORTANT]
> Do not jump ahead. Complete and check each task before starting the next one.

## General Rules

1. Implement only the current task.
2. Write a simple testbench for the current task.
3. Check the result.
4. Only then move to the next file.

> [!IMPORTANT]
> Use active-low reset everywhere in this project. A reset name like `i_rst_n` means reset is active when the signal is `0`.

## Suggested Design Files

- [rtl/counter_param.v](/Users/oleksandrmehed/Documents/incubator/rtl/counter_param.v)
- [rtl/counter_runtime.v](/Users/oleksandrmehed/Documents/incubator/rtl/counter_runtime.v)
- [rtl/clock_core.v](/Users/oleksandrmehed/Documents/incubator/rtl/clock_core.v)
- [rtl/seven_seg_decoder.v](/Users/oleksandrmehed/Documents/incubator/rtl/seven_seg_decoder.v)
- [rtl/clock_display_top.v](/Users/oleksandrmehed/Documents/incubator/rtl/clock_display_top.v)

## Suggested Verification Files

- [tb/tb_counter_param.sv](/Users/oleksandrmehed/Documents/incubator/tb/tb_counter_param.sv)
- [tb/tb_counter_runtime.sv](/Users/oleksandrmehed/Documents/incubator/tb/tb_counter_runtime.sv)
- [tb/tb_clock_core.sv](/Users/oleksandrmehed/Documents/incubator/tb/tb_clock_core.sv)
- [tb/tb_seven_seg_decoder.sv](/Users/oleksandrmehed/Documents/incubator/tb/tb_seven_seg_decoder.sv)
- [tb/tb_clock_display_top.sv](/Users/oleksandrmehed/Documents/incubator/tb/tb_clock_display_top.sv)

## Xcelium

Per-task simulation folders are available under [tb](/Users/oleksandrmehed/Documents/incubator/tb).

Examples:

- [tb/2_sim](/Users/oleksandrmehed/Documents/incubator/tb/2_sim)
- [tb/4_sim](/Users/oleksandrmehed/Documents/incubator/tb/4_sim)
- [tb/5_sim](/Users/oleksandrmehed/Documents/incubator/tb/5_sim)
- [tb/6_sim](/Users/oleksandrmehed/Documents/incubator/tb/6_sim)

Each such folder contains:

- `filelist.f`
- `run.sh`

The folder number matches the task number.

> [!TIP]
> Keep the first testbenches very small. A short self-checking TB is better than a large TB with no checks.
