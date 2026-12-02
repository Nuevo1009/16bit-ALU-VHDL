# Architecture — 16-bit Modular ALU

## 1. Block-level structure

```text
                 +----------------------+
 A[15:0] ------->|                      |
 B[15:0] ------->|   Arithmetic Unit    |---- arith_result
 sel[3:0] ------>|                      |---- arith_carry
                 +----------------------+---- arith_overflow

                 +----------------------+
 A[15:0] ------->|      Logic Unit      |---- logic_result
 B[15:0] ------->|                      |
 sel[3:0] ------>|                      |
                 +----------------------+

                 +----------------------+
 A[15:0] ------->|     Shifter Unit     |---- shift_result
 sel[3:0] ------>|                      |
                 +----------------------+

                 +----------------------+
 A[15:0] ------->|    Comparator Unit   |---- comp_result
 B[15:0] ------->|                      |
 sel[3:0] ------>|                      |
                 +----------------------+

                       Functional-unit outputs
                                  |
                                  v
                    +-------------------------+
 sel[3:0] --------->| Decoder / Result Select |
                    |       (alu_top)         |
                    +-------------------------+
                                  |
                                  v
                    +-------------------------+
 clk ------------->| Output registers        |---- result[15:0]
 rst ------------->| Synchronous reset       |---- zero
                    |                         |---- carry
                    |                         |---- overflow
                    +-------------------------+
```

## 2. Functional units

### Arithmetic Unit

Implements ADD, SUB, increment, and decrement. A 17-bit intermediate is used to retain carry information. The unit produces the arithmetic result, carry, and overflow.

### Logic Unit

Implements bitwise AND, OR, XOR, and NOT A.

### Shifter Unit

Implements one-bit logical left and right shifts of operand A. A zero is shifted into the vacated bit position.

### Comparator Unit

Performs unsigned equality, greater-than, and less-than comparisons. A true comparison produces `0001`; a false comparison produces `0000`.

## 3. Top-level control and registers

The top-level `alu_top` decodes the operation selector and selects the appropriate functional-unit output. It registers the selected 16-bit result and flags on the rising clock edge. An active-high synchronous reset clears the registered outputs.

## 4. Design partitioning

The four functional units isolate operation-specific logic, while the top-level module owns operation selection and output registration. This modular organization supports independent unit testbenches and top-level integration testing.
