# Verilog Clock Learning Project

This repository contains a lightweight beginner HDL task focused on building a digital clock in Verilog.

The work is split into small checked steps:

1. Counter with maximum value set by input
2. Testbench for the counter with input limit
3. Counter with maximum value set by parameter
4. Testbench for the parameterized counter
5. Top module for the clock device
6. Digit to seven-segment decoder with testbench
7. Top module with counters and generated decoders

## Who This Is For

This task is intended for a total beginner:

- no previous Verilog experience is required
- only basic digital logic ideas are assumed
- verification is introduced step by step

## Goal

The goal is to build a simulated digital clock with:

- six digits for `HH:MM:SS`
- seven-segment outputs for all digits
- `12h/24h` display mode
- manual configuration of hours and minutes
- a top-level simulation environment that can be synchronized with real time

## How To Use The Materials

The files in `docs/` are ordered.

Read them in sequence:

1. [docs/00_project_overview.md](/Users/oleksandrmehed/Documents/incubator/docs/00_project_overview.md)
2. [docs/01_theory_verilog_basics.md](/Users/oleksandrmehed/Documents/incubator/docs/01_theory_verilog_basics.md)
3. [docs/02_task_counter_runtime.md](/Users/oleksandrmehed/Documents/incubator/docs/02_task_counter_runtime.md)
4. [docs/03_theory_tb_basics.md](/Users/oleksandrmehed/Documents/incubator/docs/03_theory_tb_basics.md)
5. [docs/04_task_tb_counter_runtime.md](/Users/oleksandrmehed/Documents/incubator/docs/04_task_tb_counter_runtime.md)
6. [docs/05_theory_runtime_and_parameters.md](/Users/oleksandrmehed/Documents/incubator/docs/05_theory_runtime_and_parameters.md)
7. [docs/06_task_counter_param.md](/Users/oleksandrmehed/Documents/incubator/docs/06_task_counter_param.md)
8. [docs/07_theory_parameterized_instantiation.md](/Users/oleksandrmehed/Documents/incubator/docs/07_theory_parameterized_instantiation.md)
9. [docs/08_task_tb_counter_param.md](/Users/oleksandrmehed/Documents/incubator/docs/08_task_tb_counter_param.md)
10. [docs/09_theory_case_usage.md](/Users/oleksandrmehed/Documents/incubator/docs/09_theory_case_usage.md)
11. [docs/10_task_seven_seg_decoder.md](/Users/oleksandrmehed/Documents/incubator/docs/10_task_seven_seg_decoder.md)
12. [docs/11_theory_submodules_generate_arrays.md](/Users/oleksandrmehed/Documents/incubator/docs/11_theory_submodules_generate_arrays.md)
13. [docs/12_task_clock_display_top.md](/Users/oleksandrmehed/Documents/incubator/docs/12_task_clock_display_top.md)

## Project Layout

- `docs/` ordered theory and task files
- `rtl/` starter RTL module skeletons
- `tb/` starter testbench skeletons
- `sim/filelists/` Xcelium file lists
- `scripts/` helper scripts for `xrun`
- `example/` scratch notes kept from the original workspace

## Notes

- The project is simulation-only.
- RTL is written in Verilog-style modules.
- Testbenches may use SystemVerilog.
- Reset is active-low across the whole project.
- The provided RTL and TB files are starter templates, not final solutions.
