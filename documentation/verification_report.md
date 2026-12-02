# Verification Report — 16-bit Modular ALU

## 1. Verification environment

| Item | Configuration |
|---|---|
| HDL | VHDL-2008 |
| Simulator | GHDL |
| Waveform viewer | GTKWave 3.3.100 |
| Host OS | Windows 11 |
| Top-level testbench | `tb_alu_top` |
| Reported simulation completion | 226 ns |
| Waveform stop time | 250 ns |

## 2. Test coverage

The top-level testbench exercises the ALU operation set and status behavior. The testbench version available for inspection contained the following 18 numbered tests plus an initial reset check:

1. ADD
2. SUB
3. AND
4. OR
5. XOR
6. NOT A
7. Logical left shift
8. Logical right shift
9. Equal comparison
10. Greater-than comparison
11. Less-than comparison
12. Increment
13. Decrement
14. Zero flag
15. Carry flag
16. Signed overflow
17. Synchronous reset
18. Invalid opcode

The later terminal evidence supplied by the user reports the complete testbench passing at 226 ns and a source line of 360, consistent with three additional edge-case tests having been added:

19. SUB borrow: `0000 - 0001` → `FFFF`, Carry = 0
20. Increment signed overflow: `7FFF + 1` → `8000`, Overflow = 1
21. Decrement signed overflow: `8000 - 1` → `7FFF`, Overflow = 1

## 3. Simulation evidence

The terminal output provided by the user:

```text
tb_alu_top.vhd:360:13:@226ns (report note): ALL ALU TOP-LEVEL TESTS PASSED!
```

The waveform was generated with:

```powershell
ghdl -r --std=08 tb_alu_top --wave=..\simulation\alu_top.ghw --stop-time=250ns
```

The GTKWave screenshot shows the top-level result, selector, operands, clock, reset, and status flags over the 0–250 ns simulation interval.

## 4. Reproduction commands

Run these commands from the `testbench` directory:

```powershell
ghdl -a --std=08 ..\rtl\arithmetic_unit.vhd
ghdl -a --std=08 ..\rtl\logic_unit.vhd
ghdl -a --std=08 ..\rtl\shifter_unit.vhd
ghdl -a --std=08 ..\rtl\comparator_unit.vhd
ghdl -a --std=08 ..\rtl\alu_top.vhd
ghdl -a --std=08 tb_alu_top.vhd
ghdl -e --std=08 tb_alu_top
ghdl -r --std=08 tb_alu_top --assert-level=error
ghdl -r --std=08 tb_alu_top --wave=..\simulation\alu_top.ghw --stop-time=250ns
```

## 5. Source consistency note

The uploaded `tb_alu_top.vhd` inspected while preparing this report contained 18 numbered tests and ended at line 300. The user's later terminal screenshot shows a passing note at line 360 and 226 ns, which is consistent with a newer, extended testbench. Before treating this report as a reproducible 21-test result, ensure the latest local `tb_alu_top.vhd` (containing tests 19–21) is the version committed to the repository and rerun the commands from a clean checkout.

## 6. Conclusion

The user-provided GHDL terminal evidence reports a successful top-level ALU simulation. GTKWave waveform evidence is also available. The project is ready for repository organization after confirming that the latest 21-test testbench is the version included in source control.
