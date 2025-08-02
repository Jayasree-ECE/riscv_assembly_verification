# Test: load
- Source file: ./tests/load.S
- ELF file: load.elf
- RTL dump lines: 109
- Spike dump lines: 105
- First functional mismatch:
  Line 162:
    RTL:   core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x000000003ffffffe
    SPIKE: core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x001fffffffffffff
- Full mismatch log saved in compare.txt
