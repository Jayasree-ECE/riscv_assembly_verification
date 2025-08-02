# Test: add
- Source file: ./tests/add.S
- ELF file: add.elf
- RTL dump lines: 525
- Spike dump lines: 521
- First functional mismatch:
  Line 578:
    RTL:   core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x000000003ffffffe
    SPIKE: core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x001fffffffffffff
- Full mismatch log saved in compare.txt
