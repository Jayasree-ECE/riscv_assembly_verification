import os
import subprocess

TESTS_DIR = "./tests"
script = "./run_full_verification.sh"

for file in os.listdir(TESTS_DIR):
    if file.endswith(".S"):
        test_path = os.path.join(TESTS_DIR, file)
        test_name = file.replace(".S", "")
        print(f"\n=== Running test: {test_name} ===")
        result = subprocess.run([script, test_name, test_path])
        if result.returncode != 0:
            print(f" Test {test_name} failed.\n")
        else:
            print(f" Test {test_name} completed.\n")
