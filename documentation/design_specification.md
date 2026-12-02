# Design Specification — 16-bit Modular ALU

## 1. Overview

The project implements a 16-bit ALU using VHDL-2008. The ALU accepts two 16-bit operands, a 4-bit operation selector, a clock, and an active-high synchronous reset. It produces a 16-bit registered result and three status flags.

## 2. Interface

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `A` | Input | 16 | First operand |
| `B` | Input | 16 | Second operand |
| `sel` | Input | 4 | Operation selector |
| `clk` | Input | 1 | Clock |
| `rst` | Input | 1 | Active-high synchronous reset |
| `result` | Output | 16 | Registered ALU result |
| `zero` | Output | 1 | Result-is-zero flag |
| `carry` | Output | 1 | Carry / no-borrow status |
| `overflow` | Output | 1 | Signed overflow status |

## 3. Operation encoding

| Selector | Operation |
|---|---|
| `0000` | ADD |
| `0001` | SUB |
| `0010` | AND |
| `0011` | OR |
| `0100` | XOR |
| `0101` | NOT A |
| `0110` | Logical left shift A by one |
| `0111` | Logical right shift A by one |
| `1000` | Unsigned A equals B |
| `1001` | Unsigned A greater than B |
| `1010` | Unsigned A less than B |
| `1011` | Increment A |
| `1100` | Decrement A |

For comparison operations, the result is `0001` when the condition is true and `0000` when false. Unassigned selector values are reserved and should produce a zero result.

## 4. Arithmetic and flags

Arithmetic operations use a 17-bit intermediate result to preserve carry information.

- ADD carry is the carry-out bit.
- SUB carry is defined as no-borrow (`1` when `A >= B`).
- INC carry is asserted on `FFFF` wrapping to `0000`.
- DEC carry convention used in the agreed specification is `1` when the original operand is nonzero; confirm against the committed RTL.
- Overflow represents signed two's-complement overflow for ADD, SUB, INC, and DEC.
- Zero is asserted when the final 16-bit result is zero.
- Carry and Overflow are zero for non-arithmetic operations.

## 5. Timing and reset

Functional units are combinational. The top-level module selects the result and status flags and registers them on the rising edge of `clk`. Reset is synchronous and active high. On a rising clock edge with reset asserted, the registered result and flags are cleared to zero.

## 6. HDL conventions

- VHDL-2008
- `IEEE.STD_LOGIC_1164`
- `IEEE.NUMERIC_STD`
