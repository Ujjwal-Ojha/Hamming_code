# Hamming (7,4) Error Detection and Correction Using Verilog

## Overview

This project implements a Hamming (7,4) Error Detection and Correction system using Verilog HDL. It demonstrates how parity bits can be generated to detect and correct single-bit errors during digital data transmission.

The design consists of three main components: a Hamming encoder, a Hamming decoder, and a testbench for simulating transmission errors and verifying error correction.

## Objectives

- Design a Hamming (7,4) encoder using Verilog HDL.
- Generate parity bits using XOR operations.
- Implement syndrome-based error detection.
- Correct single-bit errors in a received 7-bit codeword.
- Verify the encoder and decoder through simulation.

## System Architecture

The system follows this sequence:

**4-bit Input Data → Hamming Encoder → 7-bit Codeword → Error Injection → Hamming Decoder → Recovered 4-bit Data**

### 1. Hamming Encoder

The encoder accepts 4-bit input data and generates a 7-bit codeword by adding three parity bits.

The parity bits are calculated using even-parity equations:

```verilog
P1 = D1 ^ D2 ^ D4;
P2 = D1 ^ D3 ^ D4;
P3 = D2 ^ D3 ^ D4;
```

The generated codeword follows this arrangement:

| Bit Position | 7 | 6 | 5 | 4 | 3 | 2 | 1 |
|---|---|---|---|---|---|---|---|
| Bit Type | D4 | D3 | D2 | P3 | D1 | P2 | P1 |

### 2. Error Detection and Correction

The decoder receives the 7-bit codeword and calculates a 3-bit syndrome using parity-check equations.

```verilog
S1 = B1 ^ B3 ^ B5 ^ B7;
S2 = B2 ^ B3 ^ B6 ^ B7;
S3 = B4 ^ B5 ^ B6 ^ B7;
```

The syndrome identifies the position of a single-bit error.

| Syndrome | Error Position |
|---|---|
| 000 | No error |
| 001 | Bit 1 |
| 010 | Bit 2 |
| 011 | Bit 3 |
| 100 | Bit 4 |
| 101 | Bit 5 |
| 110 | Bit 6 |
| 111 | Bit 7 |

After identifying the erroneous bit, the decoder flips that bit and extracts the original 4-bit data.

### 3. Testbench and Error Injection

The testbench connects the encoder and decoder and introduces an artificial transmission error using XOR.

```verilog
assign data_temp = data_out_encoder ^ 7'b0001000;
```

This statement flips the fourth bit of the encoded codeword while preserving the remaining bits.

The corrupted codeword is passed to the decoder to verify whether the original data can be recovered.

## Project Structure

```text
Hamming-Code-Error-Detection-Correction/
│
├── rtl/
│   ├── HamCode_encoder.v
│   └── HamCode_decoder.v
│
├── sim/
│   └── HamCode_tb.v
│
├── waveform/
│   └── hamming_waveform.vcd
│
├── docs/
│   └── block_diagram.png
│
└── README.md
```

## Example Simulation

**Input Data:**

```text
1011
```

**Expected Encoder Output:**

```text
1010101
```

**Injected Error Mask:**

```text
0001000
```

**Corrupted Codeword:**

```text
1011101
```

**Calculated Syndrome:**

```text
100
```

**Corrected Codeword:**

```text
1010101
```

**Recovered Data:**

```text
1011
```

The decoder successfully identifies and corrects the injected single-bit error.

## Tools and Technologies

- Verilog HDL
- Icarus Verilog – RTL compilation and simulation
- GTKWave – Waveform visualization
- Visual Studio Code – Development environment

## Running the Simulation

Compile the Verilog source files using Icarus Verilog:

```bash
iverilog -g2012 -o ham_sim rtl/HamCode_encoder.v rtl/HamCode_decoder.v sim/HamCode_tb.v
```

Run the simulation:

```bash
vvp ham_sim
```

To generate a waveform, include the following statements in the testbench:

```verilog
$dumpfile("waveform/hamming_waveform.vcd");
$dumpvars(0, HamCode_tb);
```

Then open the generated VCD file using GTKWave.

## Features

- 4-bit to 7-bit Hamming encoding.
- XOR-based even-parity generation.
- Syndrome-based error detection.
- Automatic single-bit error correction.
- Configurable error injection in simulation.
- Modular Verilog RTL design.

## Limitations

The current implementation supports single-bit error correction (SEC).

It does not reliably detect and correct multiple-bit errors. A nonzero syndrome does not necessarily indicate a single-bit error.

## Future Improvements

- Implement exhaustive verification for all 16 input combinations.
- Test all seven possible single-bit error positions.
- Extend the design to Hamming (8,4) SECDED.
- Explore FPGA implementation and hardware validation.

## Learning Outcomes

This project provides practical experience in:

- Digital logic design and combinational circuits.
- Parity generation and XOR operations.
- Error detection and correction techniques.
- Verilog module design and instantiation.
- Testbench development and RTL simulation.

---

**Project Domain:** Digital Design | Verilog HDL | VLSI | FPGA
