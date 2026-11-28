# Capstone Project Report
## Make the Computer Draw a Box — Nand to Tetris I

**Student Name:** Rahul Kumar  
**University Roll Number:** 2501730394  
**Personal Parameter:** K = 94  
**Course:** ETCCNT301 — Nand to Tetris – I  
**School:** School of Engineering & Technology, K.R. Mangalam University

---

## 1. Objective

The objective is to integrate the Hack computer hardware, implement a two-pass Hack assembler in Python, and write a Hack assembly program that displays a black rectangle while a key is pressed. The rectangle is cleared when the key is released.

The project follows the three parts of the supplied capstone brief: hardware integration, assembler development, and the K-dependent box program.

## 2. Part A — Hack computer

The hardware implementation is organized into three HDL chips:

- **CPU.hdl:** integrates the A-register, D-register, ALU, jump logic and program counter.
- **Memory.hdl:** decodes the Hack memory address space and connects RAM, screen memory and the keyboard-mapped register.
- **Computer.hdl:** connects ROM32K, CPU and Memory into the complete Hack computer.

The K parameter does not change these general-purpose hardware components. The same CPU and memory architecture supports the K-specific application program.

The project includes the supplied HDL test scripts and comparison files. These should be run in the official Hardware Simulator before final submission; fresh screenshots should be added to the evidence folder.

## 3. Part B — Two-pass Python assembler

The assembler translates Hack assembly instructions into 16-bit binary machine instructions.

### Pass 1

- Removes comments and blank lines.
- Preserves each instruction's original 1-based source line number.
- Records label declarations and their ROM addresses.
- Does not increment the ROM address for label declarations.

### Pass 2

- Translates A-instructions and C-instructions using the Hack instruction tables.
- Resolves predefined symbols and labels.
- Allocates new variables sequentially from RAM[16].
- Validates computation, destination and jump mnemonics.

### Personal feature: K mod 3 = 1

For K = 94:

\[
94 \bmod 3 = 1
\]

Therefore, the assembler's additional feature is clear invalid-instruction diagnostics with original source line numbers. Invalid instructions are collected and reported; the assembler exits without writing a partial machine-code file.

A diagnostic fixture is provided at `test_programs/InvalidInstructionTest.asm`. Its intentionally invalid instruction is on original source line 5.

## 4. Part C — Interactive box program

### Personal calculations

\[
K = 94, \qquad 94 \bmod 4 = 2
\]

The assignment defines the box width as:

\[
16 \times ((K \bmod 4) + 1)
= 16 \times (2 + 1)
= 48\text{ pixels}
\]

The box is 20 rows high and starts at row 94. Therefore, it occupies rows 94 through 113 inclusive and columns 0 through 47.

### Screen memory mapping

One screen row contains 32 words, and each word represents 16 horizontal pixels.

\[
\text{Starting address} = 16384 + (32 \times 94) = 19392
\]

The final row is row 113:

\[
\text{Final row start} = 16384 + (32 \times 113) = 20000
\]

Three words are written per row, so the last box word is:

\[
20000 + 2 = 20002
\]

The total box area contains 20 × 3 = 60 screen words.

### Program behaviour

1. Read the keyboard register at address 24576.
2. If the value is non-zero, set `color = -1` to draw black pixels.
3. If the value is zero, set `color = 0` to clear the box.
4. Initialize the row pointer to 19392 and the row counter to 20.
5. Write the color to three consecutive words in the current row.
6. Advance the pointer by 32 words and decrement the row counter.
7. Repeat until all 20 rows are updated, then poll the keyboard again.

The generated `Box.hack` file is assembled from the updated `Box.asm` using the included assembler.

## 5. Testing and evidence

The following checks are prepared:

| Component | Test asset | Verification |
|---|---|---|
| CPU | `HDL/CPU.tst` | Run in Hardware Simulator |
| Memory | `HDL/MemoryRAM.tst`, `HDL/Memory.tst` | Run in Hardware Simulator |
| Computer | `HDL/ComputerAdd.tst`, `ComputerMax.tst`, `ComputerRect.tst` | Run in Hardware Simulator |
| Assembler | `test_programs/InvalidInstructionTest.asm` | Confirm line 5 diagnostic and no partial output |
| Box | `BoxTest.tst` | Run in CPU Emulator and compare with `BoxTest.cmp` |

The Python assembler was run on `Box.asm` and generated 42 machine instructions. The invalid-instruction fixture was also run locally and correctly reported line 5. Official simulator test results and screenshots must be captured from the student's own simulator run; no inherited screenshot is claimed as new K=94 evidence.

## 6. Conclusion

The project adapts the supplied Hack computer capstone to roll number 2501730394. The personal parameter K = 94 produces a 48 × 20 pixel box at screen rows 94–113, beginning at memory address 19392 and ending at address 20002. The assembler implements the required K mod 3 = 1 diagnostic behaviour. The final official HDL and CPU Emulator checks should be run and documented before submission.
