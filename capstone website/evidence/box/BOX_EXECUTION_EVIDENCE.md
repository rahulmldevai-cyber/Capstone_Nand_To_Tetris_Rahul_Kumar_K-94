# Box Program Verification — K = 94

**Student:** Rahul Kumar  
**Roll number:** 2501730394

## Expected geometry

- Rows: 94–113 (20 rows)
- Columns: 0–47 (48 pixels)
- Words per row: 3
- First screen address: 19392
- Last row starts at: 20000
- Final occupied screen address: 20002
- Address immediately before: 19391
- Address immediately after: 20003

## Expected behaviour

- With `RAM[24576] = 0`, all 60 box words should be zero.
- With `RAM[24576]` set to a non-zero key code, all 60 box words should become -1.
- When the keyboard value returns to zero, the same 60 words should be cleared to zero.
- Boundary addresses 19391 and 20003 must remain unchanged.

Run `BoxTest.tst` in the official CPU Emulator and compare its output with `BoxTest.cmp`. Save fresh screenshots from your own simulator run here. Screenshots from the source archive showed the original student-specific geometry and have therefore been removed rather than reused as K=94 evidence.
