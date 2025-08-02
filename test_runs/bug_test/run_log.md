# Test: bug_test
- Source file: ./tests/bug_test.S
- ELF file: bug_test.elf
- RTL dump lines: 133
- Spike dump lines: 129
- First functional mismatch:
  Line 186:
    RTL:   core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x000000003ffffffe
    SPIKE: core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x001fffffffffffff
- Full mismatch log saved in compare.txt
