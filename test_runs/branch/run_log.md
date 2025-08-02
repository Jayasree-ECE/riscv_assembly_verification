# Test: branch
- Source file: ./tests/branch.S
- ELF file: branch.elf
- RTL dump lines: 107
- Spike dump lines: 103
- First functional mismatch:
  Line 160:
    RTL:   core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x000000003ffffffe
    SPIKE: core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x001fffffffffffff
- Full mismatch log saved in compare.txt
