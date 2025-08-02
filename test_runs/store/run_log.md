# Test: store
- Source file: ./tests/store.S
- ELF file: store.elf
- RTL dump lines: 111
- Spike dump lines: 107
- First functional mismatch:
  Line 164:
    RTL:   core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x000000003ffffffe
    SPIKE: core0:30x00000000800000e0(0x3b029073)c944_pmpaddr00x001fffffffffffff
- Full mismatch log saved in compare.txt
