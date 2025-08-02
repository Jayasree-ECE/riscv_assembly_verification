#!/bin/bash

TEST_NAME=$1   # like bug_test or store
TEST_PATH=$2   # like bug_test.S or tests/store.S

if [ -z "$TEST_NAME" ] || [ -z "$TEST_PATH" ]; then
    echo "Usage: ./run_test.sh <test_name> <path_to_S_file>"
    exit 1
fi

# Compile ELF
echo "Compiling $TEST_PATH..."
make run TEST=$TEST_PATH

# Create folders
mkdir -p test_runs/$TEST_NAME

# Save ELF
cp work/$TEST_NAME/$TEST_NAME.elf test_runs/$TEST_NAME/

# Generate code.mem
echo "Generating code.mem..."
~/riscv-isa-sim/build/elf2hex 8 4194304 work/$TEST_NAME/$TEST_NAME.elf 2147483648 > test_runs/$TEST_NAME/code.mem

# Move code.mem to ceg_buggy/bin/
cp test_runs/$TEST_NAME/code.mem ../../ceg_buggy/bin/code.mem

# Run simulation and generate rtl.dump
cd ../../ceg_buggy/bin
echo "Running simulation for $TEST_NAME..."
MODULE=test_cclass TESTCASE= TOPLEVEL=mkTbSoc TOPLEVEL_LANG=verilog ./Vtop +rtldump

# Save rtl.dump
cp rtl.dump ../../uptickpro_examples/riscv_assembly/test_runs/$TEST_NAME/

# Save spike.dump if available
cd ../../uptickpro_examples/riscv_assembly/
if [ -f work/$TEST_NAME/$TEST_NAME.dump ]; then
    cp work/$TEST_NAME/$TEST_NAME.dump test_runs/$TEST_NAME/spike.dump
fi

echo "✅ All files saved in test_runs/$TEST_NAME/"
