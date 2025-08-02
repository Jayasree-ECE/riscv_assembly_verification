# bug_test.S
# Custom bug test to confirm or find new core-level instruction bugs.

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Minimal Arithmetic and Comparison Tests
  #-------------------------------------------------------------

  # Simple ADD to cross-check known bug
  TEST_RR_OP( 1,  add, 0x0000000000000011, 0x00000010, 0x00000001 );

  # Check SUB operation
  TEST_RR_OP( 2,  sub, 0x000000000000000f, 0x00000010, 0x00000001 );

  # Check SLT with negative vs positive
  TEST_RR_OP( 3,  slt, 0x00000001, 0xfffffffffffffffc, 0x00000003 );  # -4 < 3

  # SLT with positive vs negative
  TEST_RR_OP( 4,  slt, 0x00000000, 0x00000003, 0xfffffffffffffffc );  # 3 < -4 → false

  # XOR test
  TEST_RR_OP( 5,  xor, 0x0000000f, 0x000000ff, 0x000000f0 );

  # Confirm write to zero register does nothing
  TEST_RR_ZERODEST( 6, add, 0x10, 0x20 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END
