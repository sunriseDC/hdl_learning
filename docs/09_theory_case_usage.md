| :memo:        theory |
|----------------------|

The `case` statement is used when one expression must select one of several actions or output values.

It is very useful for decoder-style logic.

## Why `case` Is Useful

For a seven-segment decoder:

- input is one digit
- output is one segment pattern

That means:

- if input is `0`, output one pattern
- if input is `1`, output another pattern
- and so on

This maps naturally to a `case` statement.

## Basic Form

```verilog
always @(*) begin
    case (i_digit)
        4'd0: o_seg = 7'b1111110;
        4'd1: o_seg = 7'b0110000;
        default: o_seg = 7'b0000000;
    endcase
end
```

## How It Works

- `case (i_digit)` selects behavior using `i_digit`
- each branch matches one value
- `default` handles values that were not listed

## Why `default` Is Important

`default` gives defined behavior for unexpected input values.

In such situations, that means:

- invalid digit values should still produce a known output

## Concatenation

Concatenation combines several bits into one vector.

General form:

```verilog
{bit_or_vector_1, bit_or_vector_2, bit_or_vector_3}
```

Example:

```verilog
{a, b, c, d, e, f, g}
```

This creates one 7-bit vector from seven separate signals.

For a seven-segment decoder, concatenation is useful because:

- the segment letters may be easier to think about one by one
- the module output is one vector

Example idea:

```verilog
o_seg = {a, b, c, d, e, f, g};
```

This means:

- bit order is defined explicitly
- the leftmost item becomes the most significant bit
- the rightmost item becomes the least significant bit

So if the chosen order is `{a, b, c, d, e, f, g}`, that order must stay consistent in all `case` branches.

## Where `case` Is Commonly Used

Typical uses:

- decoders
- multiplexers
- command selection
- state-based output selection
