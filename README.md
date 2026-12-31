
# Parameterized ALU with Register File

## Project Overview

A parameterized Arithmetic Logic Unit (ALU) integrated with a dual-read, single-write register file, designed in Verilog HDL.

The design supports arithmetic, logical, shift and comparison operations, along with status flags and ALU result write-back.

## Features

- Configurable data width
- Configurable register file depth
- 14 ALU operations
- Carry, Zero, Sign and Overflow flags
- Dual asynchronous read ports
- Synchronous write and reset
- External data and ALU result selection using a 2:1 MUX
- Exhaustive self-checking testbenches

## Design Specifications

| Parameter | Default Value |
|---|---|
| Data Width | 8 bits |
| Register Depth | 8 registers |
| Address Width | 3 bits |
| Total Storage | 64 bits |
| Opcode Width | 4 bits |
| Read Ports | 2 |
| Write Ports | 1 |

## RTL Architecture

![RTL Schematic](images/rtl_schematic.png)

The register file supplies two operands to the ALU. A multiplexer selects either external data or the ALU result for writing into the register file.

## ALU Operations

| Opcode | Operation |
|---|---|
| 0000 | Addition |
| 0001 | Subtraction |
| 0010 | Increment |
| 0011 | Decrement |
| 0100 | Bitwise NOT |
| 0101 | Bitwise AND |
| 0110 | Bitwise OR |
| 0111 | Bitwise XOR |
| 1000 | Logical Left Shift |
| 1001 | Logical Right Shift |
| 1010 | Arithmetic Right Shift |
| 1011 | Greater Than |
| 1100 | Less Than |
| 1101 | Equal |

## Status Flags

- Carry: Unsigned carry, subtraction borrow or shifted-out bit.
- Zero: Indicates a zero result.
- Sign: Indicates the most significant bit of the result.
- Overflow: Indicates signed arithmetic overflow for addition, subtraction, increment and decrement.

## Simulation Results

### ALU Simulation

![ALU Waveform](images/alu_waveform.png)

### Register File Simulation

![Register File Waveform](images/register_waveform.png)

### Integrated ALU and Register File

![Integrated Simulation](images/alu_register_integration.png)

## Functional Verification

The ALU testbench is designed to verify all 14 supported operations across every possible combination of 8-bit operands.

- ALU test combinations: 917,504
- Register file write combinations: 2,048
- Register file read-port comparisons: 32,768
- Verification of status flags
- Reset and write-enable testing
- Simultaneous read and write testing
- Directed integration testing

Separate directed testbenches are used to generate readable simulation waveforms.

## Tools and Technologies

- Verilog HDL
- AMD Xilinx Vivado 2025.2
- XSim Simulator
- RTL Design and Functional Verification

## Project Structure

- rtl/ : Synthesizable Verilog modules
- testbench/ : Exhaustive and directed testbenches
- images/ : Simulation waveforms and RTL schematic

## Concepts Learned

- Combinational and sequential circuit design
- Parameterized RTL design
- Register file architecture
- Signed and unsigned arithmetic
- Modular hardware integration
- Self-checking testbench development
- Functional verification and debugging

## Scope and Limitations

The default configuration uses an 8-bit data width and eight registers. Register depth is intended to be a power of two. Top-level integration has been tested using directed scenarios rather than exhaustive system-level verification.
