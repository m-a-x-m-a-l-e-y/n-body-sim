#!/bin/bash
# the comparison will be the most recent two liens in data.txt

echo "Starting CPU run"
# dangerous!
rm -rf visualization/steps
mkdir visualization/steps

nvcc mainsim_cpu.cu -o sim.exe
./sim.exe $1 $2 $3
rm sim.exe

echo "Starting GPU run"

rm -rf visualization/steps
mkdir visualization/steps

nvcc mainsim.cu -o sim.exe
./sim.exe $1 $2 $3
rm sim.exe