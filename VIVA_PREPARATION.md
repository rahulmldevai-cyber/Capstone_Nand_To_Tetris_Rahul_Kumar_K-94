# Viva Preparation — Rahul Kumar
## Nand to Tetris Capstone | Roll No. 2501730394 | K = 94

## Personal K calculations

- Roll number: `2501730394`
- K: `94`
- K mod 3: `94 mod 3 = 1`
- K mod 4: `94 mod 4 = 2`
- Words per row: `(2 + 1) = 3`
- Box width: `3 × 16 = 48 pixels`
- Box height: `20 rows`
- Starting row: `94`
- Ending row: `113`
- Starting address: `16384 + 32 × 94 = 19392`
- Ending address: `16384 + 32 × 113 + 2 = 20002`

## Part A — Hardware

### 1. What does the CPU contain?
The Hack CPU contains an A-register, D-register, ALU and Program Counter. It decodes A-instructions and C-instructions, performs computations, writes destinations and evaluates jump conditions.

### 2. What is the role of Memory.hdl?
It decodes memory addresses and connects the general-purpose RAM, memory-mapped screen and keyboard register.

### 3. What does Computer.hdl connect?
It connects ROM32K, CPU and Memory. The CPU fetches instructions from ROM, reads and writes memory, and updates the program counter.

### 4. What is the keyboard address?
The keyboard register is memory-mapped at address `24576`. A zero value means no key is pressed; a non-zero value means a key is pressed.

## Part B — Assembler

### 5. What is an assembler?
An assembler translates symbolic assembly instructions into binary machine instructions understood by the processor.

### 6. Why are two passes used?
The first pass records label addresses. The second pass translates instructions after label locations are known, including forward references.

### 7. How are variables allocated?
New symbols that are not numeric constants, predefined symbols or labels are allocated sequentially starting at RAM address 16.

### 8. What is your K-based assembler feature?
My K is 94, and `94 mod 3 = 1`. Therefore, the assembler reports invalid instructions with clear original 1-based source line numbers. It collects diagnostics and does not write partial machine code if errors exist.

### 9. How do you test the diagnostic feature?
Run `python assembler.py test_programs/InvalidInstructionTest.asm`. The invalid computation mnemonic should be reported on source line 5.

### 10. What is a C-instruction?
A C-instruction has the form `111accccccdddjjj`. It specifies the ALU computation, destination registers and jump condition.

## Part C — Box program

### 11. How is the box width calculated?
The assignment defines width as `16 × ((K mod 4) + 1)`. For K = 94, the result is `16 × 3 = 48 pixels`, requiring three 16-bit screen words per row.

### 12. Where does the box start?
It starts at row 94 and the leftmost column. The screen address is `16384 + (32 × 94) = 19392`.

### 13. What is the final screen address?
The last row is 113. Its start address is 20000. Three words are written, so the last address is 20002.

### 14. How does the program draw the box?
When the keyboard register is non-zero, the program sets the color to `-1`, then writes it into three consecutive words for each of 20 rows.

### 15. How does the program erase the box?
When the keyboard register becomes zero, the program sets the color to `0` and repeats the same writes, clearing the 60 screen words.

### 16. Why does the row pointer increase by 32?
The Hack screen has 512 pixels per row and each word represents 16 pixels. Therefore, each screen row contains `512 / 16 = 32` words.

### 17. How can you move the box down?
Increase the starting row and recompute the address using `SCREEN + 32 × newRow`. The row counter remains 20.

### 18. How can you change the box width?
Change the number of words written per row. Each additional word adds 16 pixels. Keep the ending address and boundary tests consistent with the new width.

## Important demonstration checklist

- Show the configured name and roll number in `website/src/config/project.ts`.
- Show the K calculator output: K=94, mod 3=1, mod 4=2.
- Open `Box.asm` and explain the keyboard polling and three-word row writes.
- Run `assembler.py` on `Box.asm`.
- Run the invalid-instruction fixture and explain the line 5 diagnostic.
- Run `Box.hack` in the official CPU Emulator and demonstrate key-down / key-up behaviour.
- Run the official HDL tests and capture fresh screenshots.
