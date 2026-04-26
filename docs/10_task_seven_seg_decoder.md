| :zap:         practice |
|------------------------|

# Task 5: Digit To Seven-Segment Decoder With TB

Create a module that converts one decimal digit into seven-segment control bits.

Write the code in [rtl/seven_seg_decoder.v](/Users/oleksandrmehed/Documents/incubator/rtl/seven_seg_decoder.v).

Write the testbench in [tb/tb_seven_seg_decoder.sv](/Users/oleksandrmehed/Documents/incubator/tb/tb_seven_seg_decoder.sv).

## Required Behavior

- support digits `0..9`
- use a `case` statement
- define one segment bit order and keep it consistent
- for invalid input, output a defined safe value

## Preparation

Before writing the decoder:

1. find a seven-segment datasheet or picture
2. take a picture or screenshot of the segment lettering
3. identify the segment names:

- `a`
- `b`
- `c`
- `d`
- `e`
- `f`
- `g`

4. choose the output bit order for the module

Example:

- `o_seg = {a, b, c, d, e, f, g}`

## How The Data Should Be Set

For each digit:

- decide which segments must be on
- write the corresponding output value in the `case` branch

Example idea:

- digit `0` uses segments `a, b, c, d, e, f`
- digit `1` uses segments `b, c`

The exact `0` and `1` values depend on the chosen convention:

- `1` may mean segment ON
- or `0` may mean segment ON

This must be chosen once and documented clearly.

## What To Check

- all digits `0..9` were checked
- at least one invalid input was checked

## Simple TB

The testbench should:

- instantiate the decoder
- apply digits `0..9`
- apply one invalid value
- check or print the segment output

> [!WARNING]
> Document the selected segment order and ON/OFF convention. Otherwise the output values are hard to understand.
