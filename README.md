# 16-bit Modular ALU Design Using VHDL

A modular 16-bit Arithmetic Logic Unit (ALU) designed in VHDL and verified through GHDL simulation. GTKWave is used to inspect the generated waveform.

> **Project status:** The latest terminal evidence supplied in the project conversation reports `ALL ALU TOP-LEVEL TESTS PASSED!` at 226 ns. The latest uploaded copy of `tb_alu_top.vhd` available during documentation preparation contains 18 explicit test sections, while the later terminal output is consistent with an updated testbench. Before publishing, make sure the version committed to GitHub is the same 21-test version that produced the latest passing result.

## Features

- 16-bit input operands `A` and `B`
- 4-bit operation selector `sel`
- 16-bit registered result
- `zero`, `carry`, and `overflow` status flags
- Synchronous, active-high reset
- Separate arithmetic, logic, shifter, and comparator functional units
- Top-level operation selection and output registration
- VHDL-2008 design style using `IEEE.STD_LOGIC_1164` and `IEEE.NUMERIC_STD`
- Simulation with GHDL and waveform inspection with GTKWave

## Operation table

| `sel` | Operation | Function |
|---|---|---|
| `0000` | ADD | `A + B` |
| `0001` | SUB | `A - B` |
| `0010` | AND | Bitwise AND |
| `0011` | OR | Bitwise OR |
| `0100` | XOR | Bitwise XOR |
| `0101` | NOT A | Bitwise complement of A |
| `0110` | Logical left shift | Shift A left by one bit; insert 0 at LSB |
| `0111` | Logical right shift | Shift A right by one bit; insert 0 at MSB |
| `1000` | Equal | Return `0001` when A equals B, otherwise `0000` |
| `1001` | Greater-than | Return `0001` when unsigned A is greater than B |
| `1010` | Less-than | Return `0001` when unsigned A is less than B |
| `1011` | Increment | `A + 1` |
| `1100` | Decrement | `A - 1` |
| Other | Invalid / reserved | Result defaults to zero |

## Status flag conventions

- **Zero:** asserted when the selected 16-bit result equals `0000`.
- **Carry (ADD):** the carry-out bit of the 17-bit addition.
- **Carry (SUB):** `1` means no borrow; `0` means borrow.
- **Carry (INC):** asserted when incrementing `FFFF` wraps to `0000`.
- **Carry (DEC):** asserted when decrementing a nonzero operand; confirm this convention against the current RTL before relying on it in external documentation.
- **Overflow:** signed two's-complement overflow for arithmetic operations.
- For non-arithmetic operations, Carry and Overflow are expected to be zero, according to the agreed design specification.

## Architecture

The design is divided into four functional units:

1. **Arithmetic Unit** — addition, subtraction, increment, and decrement.
2. **Logic Unit** — AND, OR, XOR, and NOT A.
3. **Shifter Unit** — one-bit logical left and right shifts.
4. **Comparator Unit** — unsigned equality, greater-than, and less-than comparisons.

The top-level `alu_top` module decodes `sel`, selects the functional-unit result and flags, and registers the outputs on the rising edge of `clk`. Reset is synchronous and active high.

## Repository layout

```text
16bit_ALU_HDL/
├── rtl/
│   ├── arithmetic_unit.vhd
│   ├── logic_unit.vhd
│   ├── shifter_unit.vhd
│   ├── comparator_unit.vhd
│   └── alu_top.vhd
├── testbench/
│   ├── tb_arithmetic_unit.vhd
│   ├── tb_logic_unit.vhd
│   ├── tb_shifter_unit.vhd
│   ├── tb_comparator_unit.vhd
│   └── tb_alu_top.vhd
├── simulation/
│   ├── alu_top.ghw
│   └── alu_top.gtkw
├── documentation/
│   ├── design_specification.md
│   ├── architecture.md
│   └── verification_report.md
└── README.md
```

Keep generated GHDL work-library files out of version control. The `.ghw` waveform can be large; include it only if you want reviewers to download the simulation evidence.

## Tools

- Windows 11
- GHDL (VHDL-2008 analysis, elaboration, and simulation)
- GTKWave 3.3.100 (waveform viewer)
- Visual Studio Code

## Run the top-level simulation

Open PowerShell in the project `testbench` directory.

### 1. Analyze RTL

```powershell
ghdl -a --std=08 ..\rtl\arithmetic_unit.vhd
ghdl -a --std=08 ..\rtl\logic_unit.vhd
ghdl -a --std=08 ..\rtl\shifter_unit.vhd
ghdl -a --std=08 ..\rtl\comparator_unit.vhd
ghdl -a --std=08 ..\rtl\alu_top.vhd
```

### 2. Analyze and elaborate the testbench

```powershell
ghdl -a --std=08 tb_alu_top.vhd
ghdl -e --std=08 tb_alu_top
```

### 3. Run assertions

```powershell
ghdl -r --std=08 tb_alu_top --assert-level=error
```

A successful run prints:

```text
ALL ALU TOP-LEVEL TESTS PASSED!
```

### 4. Generate a waveform

Run for 250 ns:

```powershell
ghdl -r --std=08 tb_alu_top --wave=..\simulation\alu_top.ghw --stop-time=250ns
```

### 5. Open in GTKWave

Use the actual path to your GTKWave executable. For the installation used in this project, the command was:

```powershell
& "C:\Users\navee\Downloads\gtkwave-3.3.100-bin-win64\gtkwave64\bin\gtkwave.exe" ..\simulation\alu_top.ghw
```

If your GTKWave installation is in another folder, replace the executable path.

## Suggested waveform signals

Add these top-level signals in GTKWave:

- `clk`
- `rst`
- `A[15:0]`
- `B[15:0]`
- `sel[3:0]`
- `result[15:0]`
- `zero`
- `carry`
- `overflow`

Set `A`, `B`, and `result` to hexadecimal for readability. Save the GTKWave layout as `simulation/alu_top.gtkw`.

## Verification

The latest terminal screenshot provided for this project reports:

```text
tb_alu_top.vhd:360:13:@226ns (report note): ALL ALU TOP-LEVEL TESTS PASSED!
```

The accompanying waveform was generated with a 250 ns stop time. The screenshot evidence shows the final edge-case result sequence, including the expected result values for subtraction borrow, increment overflow, and decrement overflow.

**Important source consistency check:** The uploaded `tb_alu_top.vhd` copy inspected while preparing this package contained 18 explicit numbered tests and ended at line 300. The newer terminal screenshot reports a message at line 360 and a 226 ns completion time, indicating that the local testbench was subsequently extended. Commit the latest local `tb_alu_top.vhd` that generated the passing 226 ns result, not the older 18-test copy.

## GitHub publishing checklist

- [ ] Copy these documentation files into the matching project folders.
- [ ] Ensure the latest 21-test `tb_alu_top.vhd` is committed.
- [ ] Include all five RTL modules and the testbenches.
- [ ] Add a `.gitignore` for generated GHDL artifacts.
- [ ] Add a waveform screenshot to the repository (recommended).
- [ ] Re-run the commands above from a clean checkout before publishing.
- [ ] Add a short project description and VHDL/GHDL/GTKWave topics to the GitHub repository.

## Suggested repository description

`A modular 16-bit VHDL ALU with arithmetic, logic, shift, and comparison operations, verified using GHDL and GTKWave.`
