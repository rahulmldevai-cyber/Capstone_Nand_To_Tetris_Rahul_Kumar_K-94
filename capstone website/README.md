# Nand to Tetris Capstone — Make the Computer Draw a Box

**Student:** Rahul Kumar  
**University Roll Number:** 2501730394  
**Personal parameter:** K = 94  
**Course:** Nand to Tetris – I (ETCCNT301)  
**University:** K.R. Mangalam University

## 1. Project overview

This project implements the three parts of the capstone assignment:

1. **Hack computer hardware:** CPU, Memory and Computer HDL integration.
2. **Two-pass Hack assembler:** translates `.asm` source into 16-bit `.hack` machine instructions, resolves labels and allocates variables from RAM[16].
3. **Interactive box program:** polls the keyboard-mapped register and draws a black rectangle while a key is held; it clears the rectangle when the key is released.

The HDL architecture is independent of K. The box geometry and the assembler's additional diagnostic requirement are derived from K = 94.

## 2. Personal K calculations

| Parameter | Calculation | Result |
|---|---|---:|
| K | Last two digits of 2501730394 | **94** |
| K mod 3 | 94 mod 3 | **1** |
| K mod 4 | 94 mod 4 | **2** |
| Words per row | (K mod 4) + 1 | **3** |
| Box width | 16 × 3 | **48 pixels** |
| Box height | Assignment requirement | **20 rows** |
| First row | K | **94** |
| Last row | K + 19 | **113** |
| Starting screen address | 16384 + 32 × 94 | **19392** |
| Last row start | 16384 + 32 × 113 | **20000** |
| Ending address | 20000 + 2 | **20002** |

The box occupies rows 94–113 and columns 0–47. Each row writes three consecutive screen words. The screen row stride remains 32 words.

## 3. K-dependent assembler requirement

Since **94 mod 3 = 1**, the assembler reports invalid instructions with clear, original, 1-based source line numbers.

For example, `test_programs/InvalidInstructionTest.asm` contains an invalid computation mnemonic on source line 5. Run:

```bash
python assembler.py test_programs/InvalidInstructionTest.asm
```

Expected diagnostic shape:

```text
Assembly diagnostics:
  ERROR: Line 5: Invalid computation mnemonic 'THIS_IS_NOT_A_VALID_COMP'
No partial .hack output was written.
Status: FAILED
```

The assembler collects diagnostics and exits cleanly. It does not write a partial `.hack` file when source errors are present.

## 4. Repository structure

```text
nandtotatris_sem3_capstone-main/
├── HDL/                         # CPU, Memory, Computer HDL and test assets
├── test_programs/               # Add, Max, Rect, Pong and diagnostic test
├── evidence/
│   ├── assembler/
│   ├── box/
│   └── hdl/
├── website/                     # Next.js interactive capstone website
│   └── src/
│       ├── app/                 # Home, Part A/B/C and submission pages
│       ├── components/
│       ├── config/project.ts    # Student name and roll number
│       └── lib/                 # K calculator, assembler and CPU emulator
├── assembler.py                 # Python two-pass assembler
├── Box.asm                      # K=94 interactive box program
├── Box.hack                     # Generated machine code
├── BoxTest.tst                  # CPU Emulator test script
├── BoxTest.cmp                  # Expected memory output
├── PROJECT_REPORT.md
├── VIVA_PREPARATION.md
└── README.md
```

## 5. Run the assembler

Python 3.8+ is sufficient; the assembler uses only the Python standard library.

```bash
python assembler.py Box.asm
```

This creates `Box.hack` next to `Box.asm`.

To assemble a benchmark program:

```bash
python assembler.py test_programs/Add.asm
python assembler.py test_programs/Max.asm
python assembler.py test_programs/Rect.asm
```

To check the K=94 diagnostic feature:

```bash
python assembler.py test_programs/InvalidInstructionTest.asm
```

The diagnostic test is expected to fail assembly with a line-numbered error. That is a successful test of the error-reporting feature.

## 6. Run the interactive box

1. Assemble the source: `python assembler.py Box.asm`.
2. Open the official Nand2Tetris CPU Emulator.
3. Load `Box.hack`.
4. Run the program.
5. Hold any key: a 48 × 20 black box should appear at rows 94–113, columns 0–47.
6. Release the key: the same screen region should be cleared.

The emulator test script is `BoxTest.tst`. Run it from the official CPU Emulator environment after placing the project files where the script can resolve `Box.hack`.

## 7. Run the website

```bash
cd website
npm install
npm run dev
```

Open the local Next.js development URL shown in the terminal. The student identity is configured in `src/config/project.ts`. The K calculator derives the geometry from the configured roll number. The Part C screen emulator loads the K=94 machine code and displays the memory boundaries.

## 8. Verification notes

- `Box.hack` is generated from the updated `Box.asm` using the included Python assembler.
- The K=94 invalid-instruction diagnostic was exercised locally and reported source line 5 without writing partial machine code.
- The `.tst` and `.cmp` files are prepared for execution in the official Nand2Tetris CPU Emulator. Run them in that environment and capture your own screenshots before submission.
- HDL source files are retained from the supplied project. Re-run the official HDL scripts in your own Nand2Tetris Hardware Simulator and capture fresh results.
- Existing screenshots from the source archive must not be represented as K=94 box evidence.

## 9. Requirements

- Python 3.8+
- Java runtime (for official Nand2Tetris tools)
- Nand2Tetris Hardware Simulator and CPU Emulator
- Node.js 18+ and npm (for the website)
