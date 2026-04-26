# [THEORY] Theory 7: Submodules, `generate`, `for`, And Arrays

Large hardware is usually built from smaller modules.

This is called hierarchical design.

## Submodules

A submodule is a module instantiated inside another module.

The same module may be instantiated many times.

For example:

- one `counter` instance may count low seconds
- another `counter` instance may count high seconds
- another `counter` instance may count low minutes

This saves effort:

- less repeated code
- easier maintenance
- easier reuse of verified building blocks

## `generate` Block

A `generate` block is used to create repeated hardware structure.

It is useful when several instances are very similar.

Typical example:

- instantiate several decoders of the same type

## `for` In HDL

A `for` loop inside a `generate` block creates repeated hardware instances.

It does not behave like a software loop that runs over time.

It describes several similar pieces of hardware.

Example idea:

- one loop iteration creates one decoder instance
- next iteration creates another decoder instance

## Arrays

Arrays are useful when several similar signals must be grouped together.

In this task, arrays can help group:

- digit values
- seven-segment outputs

## Packed And Unpacked Arrays

Packed example:

```verilog
logic [3:0] digit;
```

This is one 4-bit vector.

Unpacked example:

```verilog
logic [3:0] digits [0:5];
```

This means:

- `digits[0]` is one 4-bit vector
- `digits[1]` is one 4-bit vector
- ...
- `digits[5]` is one 4-bit vector

So this is an array of six 4-bit vectors.

This is useful for six clock digits.

## Why `generate` Fits This Task

The clock top module will have several decoder instances of the same type.

Instead of writing each decoder instance by hand, a `generate` block can create them from an array of digit signals.

> [!IMPORTANT]
> `generate` creates repeated structure. It is not runtime behavior.

> [!TIP]
> Arrays and `generate` work well together when several signals and instances follow the same pattern.
