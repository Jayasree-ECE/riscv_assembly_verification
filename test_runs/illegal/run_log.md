# Test: illegal
- Source file: ./tests/illegal.S
- ELF file: illegal.elf
- RTL dump lines: 374
- Spike dump lines: 370
- First functional mismatch:
  Line 427:
    RTL:   core0:30x00000000800000e4(0x3b029073)c944_pmpaddr00x000000003ffffffe
    SPIKE: core0:30x00000000800000e4(0x3b029073)c944_pmpaddr00x001fffffffffffff
- Full mismatch log saved in compare.txt
