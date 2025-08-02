#!/bin/bash

TEST_NAME=$1
TEST_FILE=$2

if [ -z "$TEST_NAME" ] || [ -z "$TEST_FILE" ]; then
  echo "Usage: $0 <test_name> <test_file_path>"
  exit 1
fi

BASE_DIR=~/shakti_verification/uptickpro_examples/riscv_assembly
TEST_DIR=$BASE_DIR/test_runs/$TEST_NAME
WORK_DIR=$BASE_DIR/work/$TEST_NAME
BUGGY_BIN=~/shakti_verification/ceg_buggy/bin

echo "Compiling $TEST_FILE..."
make run TEST=$TEST_FILE || { echo "Compilation or Spike failed"; exit 1; }

echo "Generating code.mem from ELF..."
elf2hex 8 4194304 $WORK_DIR/$TEST_NAME.elf 2147483648 > $BUGGY_BIN/code.mem

echo "Running RTL simulation..."
cd $BUGGY_BIN
MODULE=test_cclass TESTCASE= TOPLEVEL=mkTbSoc TOPLEVEL_LANG=verilog ./Vtop +rtldump

echo "Preparing test_runs/$TEST_NAME directory..."
mkdir -p $TEST_DIR
cp $WORK_DIR/$TEST_NAME.elf $TEST_DIR/
cp $WORK_DIR/$TEST_NAME.dump $TEST_DIR/spike.dump
cp rtl.dump $TEST_DIR/

echo "Comparing rtl.dump and spike.dump..."
cd $TEST_DIR

# Add header to compare.txt
echo "=== RTL vs Spike Mismatch (ignoring whitespace) ===" > compare.txt
# Compare ignoring whitespace
diff -y -W 200 --suppress-common-lines -w rtl.dump spike.dump >> compare.txt

echo "Generating run_log.md..."
echo "# Test: $TEST_NAME" > run_log.md
echo "- Source file: $TEST_FILE" >> run_log.md
echo "- ELF file: $TEST_NAME.elf" >> run_log.md
echo "- RTL dump lines: $(wc -l < rtl.dump)" >> run_log.md
echo "- Spike dump lines: $(wc -l < spike.dump)" >> run_log.md
echo "- First functional mismatch:" >> run_log.md

# Find first non-whitespace mismatch
awk 'NR==FNR {gsub(/[[:space:]]+/, "", $0); a[NR]=$0; next} {
  b=$0; gsub(/[[:space:]]+/, "", b);
  if (b != a[FNR]) {
    print "  Line " NR ":" >> "run_log.md"
    print "    RTL:   " a[FNR] >> "run_log.md"
    print "    SPIKE: " b >> "run_log.md"
    exit
  }
}' rtl.dump spike.dump

echo "- Full mismatch log saved in compare.txt" >> run_log.md

echo "Done. Results saved in: $TEST_DIR"
