# 16-Bit Modular ALU Using VHDL

A modular 16-bit Arithmetic Logic Unit (ALU) designed using
**VHDL-2008** and verified through simulation with **GHDL**. Simulation
waveforms are inspected using **GTKWave**.

## Project Overview

This project implements a 16-bit ALU that performs arithmetic, logical,
shift, and comparison operations. The design is divided into independent
functional units and integrated through a top-level ALU module.

The project is simulation-based; no physical FPGA board is required.

## Features

-   16-bit input operands (`A` and `B`)
-   4-bit operation selector (`sel`)
-   Synchronous, active-high reset
-   Registered 16-bit result
-   Status flags: Zero, Carry, and Overflow
-   Modular RTL design with separate functional units
-   Self-checking VHDL testbenches
-   Simulation and waveform inspection using GHDL and GTKWave

## Supported Operations

   `sel`   Operation      Description
  -------- -------------- -------------------------------
   `0000`  ADD            `A + B`
   `0001`  SUB            `A - B`
   `0010`  AND            Bitwise AND
   `0011`  OR             Bitwise OR
   `0100`  XOR            Bitwise XOR
   `0101`  NOT A          Bitwise complement of A
   `0110`  Shift Left     Logical left shift of A by 1
   `0111`  Shift Right    Logical right shift of A by 1
   `1000`  Equal          Unsigned comparison: `A = B`
   `1001`  Greater Than   Unsigned comparison: `A > B`
   `1010`  Less Than      Unsigned comparison: `A < B`
   `1011`  Increment      `A + 1`
   `1100`  Decrement      `A - 1`

Comparison operations return `0001` when the condition is true and
`0000` otherwise.

## Status Flags

-   **Zero:** Set when the selected 16-bit result is zero.
-   **Carry:** Indicates arithmetic carry-out or the defined
    carry/no-borrow condition for the selected arithmetic operation.
-   **Overflow:** Indicates signed two's-complement overflow for
    arithmetic operations.

For non-arithmetic operations, Carry and Overflow are cleared.

## Architecture

The top-level ALU connects the following functional units:

1.  **Arithmetic Unit** -- addition, subtraction, increment, and
    decrement.
2.  **Logic Unit** -- AND, OR, XOR, and NOT.
3.  **Shifter Unit** -- logical left and right shifts.
4.  **Comparator Unit** -- equality, greater-than, and less-than
    comparisons.
5.  **ALU Top Level** -- decodes the operation selector, selects the
    functional-unit result, calculates the Zero flag, and registers the
    result and status flags.

## Project Structure

``` text
16bit_ALU_HDL/
├── rtl/
│   ├── alu_top.vhd
│   ├── arithmetic_unit.vhd
│   ├── logic_unit.vhd
│   ├── shifter_unit.vhd
│   └── comparator_unit.vhd
├── testbench/
│   ├── tb_alu_top.vhd
│   ├── tb_arithmetic_unit.vhd
│   ├── tb_logic_unit.vhd
│   ├── tb_shifter_unit.vhd
│   ├── tb_comparator_unit.vhd
│   └── setup_test.vhd
├── simulation/
│   ├── alu_top.ghw
│   └── alu_top.gtkw
├── documentation/
│   ├── design_specification.md
│   ├── architecture.md
│   └── verification_report.md
├── .gitignore
└── README.md
```

## Tools and Technologies

-   **HDL:** VHDL-2008
-   **Simulator:** GHDL
-   **Waveform viewer:** GTKWave
-   **Editor:** Visual Studio Code
-   **Version control:** Git and GitHub

## Run the Simulation

Install GHDL and GTKWave, then open a terminal in the project directory.

### 1. Move into the testbench directory

``` powershell
cd .\testbench
```

### 2. Analyze the RTL files

Compile the functional units before the top-level design:

``` powershell
ghdl -a --std=08 ..\rtl\arithmetic_unit.vhd
ghdl -a --std=08 ..\rtl\logic_unit.vhd
ghdl -a --std=08 ..\rtl\shifter_unit.vhd
ghdl -a --std=08 ..\rtl\comparator_unit.vhd
ghdl -a --std=08 ..\rtl\alu_top.vhd
```

### 3. Analyze and elaborate the top-level testbench

``` powershell
ghdl -a --std=08 tb_alu_top.vhd
ghdl -e --std=08 tb_alu_top
```

### 4. Run the simulation

``` powershell
ghdl -r --std=08 tb_alu_top --assert-level=error --stop-time=250ns --wave=..\simulation\alu_top.ghw
```

The testbench reports whether the top-level ALU tests pass. A successful
run should display:

``` text
ALL ALU TOP-LEVEL TESTS PASSED!
```

### 5. View the waveform in GTKWave

Open the generated waveform file:

``` text
simulation/alu_top.ghw
```

You can also open the saved GTKWave layout:

``` text
simulation/alu_top.gtkw
```

If GTKWave is available on your system PATH, you can launch it from the
project root with:

``` powershell
gtkwave .\simulation\alu_top.ghw
```

## Verification

The design includes separate testbenches for the functional units and a
top-level integration testbench. The top-level simulation has been run
successfully, with the testbench reporting:

**ALL ALU TOP-LEVEL TESTS PASSED!**

Refer to `documentation/verification_report.md` for the verification
details.

## Future Improvements

-   FPGA board implementation and hardware validation
-   Timing analysis and maximum-frequency measurement
-   Area and resource-utilization analysis
-   Power optimization

## Author

**Naveen Reddy**\
B.Tech -- Electronics and Communication Engineering\
VIT-AP University
