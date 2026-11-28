// CPU Emulator automated test script for Box.hack
// Student: Rahul Kumar | Roll No: 2501730394 | K = 94
// Box: rows 94..113, columns 0..47 (3 words per row)

load Box.hack,
output-file BoxTest.out,
compare-to BoxTest.cmp,
output-list RAM[24576]%D2.5.2 RAM[19391]%D2.5.2 RAM[19392]%D2.5.2 RAM[19393]%D2.5.2 RAM[19394]%D2.5.2 RAM[20000]%D2.5.2 RAM[20001]%D2.5.2 RAM[20002]%D2.5.2 RAM[20003]%D2.5.2;

set RAM[24576] 0;
repeat 1600 { ticktock; }
output;

set RAM[24576] 75;
repeat 1600 { ticktock; }
output;

set RAM[24576] 0;
repeat 1600 { ticktock; }
output;

set RAM[24576] 89;
repeat 1600 { ticktock; }
output;
