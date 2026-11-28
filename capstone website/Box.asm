// =============================================================================
// Nand to Tetris - Capstone Project: Make the Computer Draw a Box
// Course: ETCCNT301 - Nand to Tetris - I
// University: K.R. Mangalam University
// Student Name: Rahul Kumar
// Student Roll Number: 2501730394
//
// PERSONAL PARAMETERS:
// K = 94 (last two digits of roll number)
// K mod 3 = 1 -> Invalid-instruction diagnostics with original 1-based line numbers
// K mod 4 = 2 -> 3 words per row = 48 pixels
//
// BOX SPECIFICATIONS:
// Starting row: 94
// Height: 20 rows (rows 94 through 113 inclusive)
// Width: 16 * ((94 mod 4) + 1) = 48 pixels (3 words)
// Starting screen address: 16384 + (32 * 94) = 19392
// Ending screen address: 16384 + (32 * 113) + 2 = 20002
// Horizontal alignment: left edge (columns 0..47)
//
// BEHAVIOUR:
// Any non-zero keyboard value draws the box black (-1).
// Releasing all keys clears the same area to white (0).
// =============================================================================

(MAIN_LOOP)
    @KBD
    D=M
    @KEY_PRESSED
    D;JNE

(KEY_RELEASED)
    @color
    M=0
    @DRAW_BOX
    0;JMP

(KEY_PRESSED)
    @color
    M=-1

(DRAW_BOX)
    @19392
    D=A
    @row_addr
    M=D

    @20
    D=A
    @rows_left
    M=D

(ROW_LOOP)
    @rows_left
    D=M
    @MAIN_LOOP
    D;JLE

    @color
    D=M

    // Three 16-bit words cover columns 0..47.
    @row_addr
    A=M
    M=D

    @row_addr
    A=M+1
    M=D

    @row_addr
    A=M+1
    A=A+1
    M=D

    // A screen row contains 32 words.
    @32
    D=A
    @row_addr
    M=D+M

    @rows_left
    M=M-1

    @ROW_LOOP
    0;JMP
