#!/bin/bash

# Instrucciones para ejecutar el script:
# chmod +x run_uniciclo.sh
# ./run_uniciclo.sh


# Directories
MODULE_DIR="./Code/Modules"
TB_DIR="./Code/Testbench"
PROGRAM_DIR="./Programs"
OUTPUT="tb_uniciclo.out"

# Icarus flags
IVERILOG_FLAGS="-g2012"

# Count how many lines (instructions) are in the hex file
PROGRAM_LEN=$(wc -l < ./Programs/data.hex)

# Replace the MEM_SIZE value in instructionMem.sv
sed -i "s/parameter MEM_SIZE = [0-9]\+/parameter MEM_SIZE = ${PROGRAM_LEN}/" ./Code/Modules/instructionMem.sv

# Update repeat(...) in tb_uniciclo.sv
#sed -i "s/repeat *( *[0-9]\+ *)/repeat(${PROGRAM_LEN})/" tb_uniciclo.sv

# List of all module files (assumes all are .sv)
MODULES=$(find "$MODULE_DIR" -name "*.sv")

# Testbench file
TESTBENCH="$TB_DIR/tb_uniciclo.sv"

# Compile
echo "[*] Compiling with iverilog..."
iverilog $IVERILOG_FLAGS -o $OUTPUT $MODULES $TESTBENCH

# Check if compile was successful
if [ $? -eq 0 ]; then
    echo "[+] Compilation successful. Running simulation..."
    vvp $OUTPUT
else
    echo "[!] Compilation failed."
fi
