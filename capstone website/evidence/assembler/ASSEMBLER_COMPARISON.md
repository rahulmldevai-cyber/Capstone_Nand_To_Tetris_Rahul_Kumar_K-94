# Assembler Verification — K = 94

**Student:** Rahul Kumar  
**Roll number:** 2501730394  
**K mod 3:** 1

The personal assembler requirement is to print clear invalid-instruction errors with original 1-based source line numbers.

Run:

```bash
python assembler.py test_programs/InvalidInstructionTest.asm
```

Expected key diagnostic:

```text
ERROR: Line 5: Invalid computation mnemonic 'THIS_IS_NOT_A_VALID_COMP'
No partial .hack output was written.
Status: FAILED
```

The non-zero exit status is intentional for invalid source. The test passes when the diagnostic identifies source line 5 and no partial `.hack` output is created.

The Add, Max, Rect and Pong reference programs are included for optional bit-for-bit comparison against the official Nand2Tetris assembler.
