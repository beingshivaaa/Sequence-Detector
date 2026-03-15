# 1011 Sequence Detector (Mealy FSM) – Verilog

## Overview

This project implements a **Sequence Detector for the pattern `1011`** using a **Mealy Finite State Machine (FSM)** in Verilog.
The detector monitors a serial input stream and asserts the output when the sequence **1011** is detected.

The design supports **overlapping sequence detection**, meaning that a new detection can begin before the previous one fully resets.

---

## Sequence Example

Input stream:

```
1 0 1 1 0 1 1
```

Detected sequences:

```
1011
   1011
```

Output:

```
0 0 0 1 0 0 1
```

---

## FSM Design

### States

| State | Meaning                         |
| ----- | ------------------------------- |
| S0    | Initial state (no bits matched) |
| S1    | Detected `1`                    |
| S2    | Detected `10`                   |
| S3    | Detected `101`                  |

When the next input bit completes the sequence **1011**, the output is asserted.

---

## State Transition Concept

```
S0 --1--> S1
S1 --0--> S2
S2 --1--> S3
S3 --1--> Detection (Output = 1)
```

For overlapping detection, after detecting `1011`, the FSM transitions to a state that can reuse part of the sequence.

---

## Project Files

```
mealy_seqd.v       → Verilog module for the sequence detector
mealy_seq_tb.v     → Testbench for simulation
output_waveform.png → GTKWave simulation waveform
```

---

## Simulation

The design was simulated using:

* **Icarus Verilog**
* **GTKWave**

### Compile

```
iverilog mealy_seqd.v mealy_seq_tb.v
```

### Run simulation

```
vvp a.out
```

### View waveform

```
gtkwave sequence_detector.vcd
```

---

## Waveform Output

The waveform shows:

* clock signal
* input data stream
* output assertion when the sequence `1011` is detected

---

## Key Concepts Demonstrated

* Finite State Machine (FSM)
* Mealy machine design
* Overlapping sequence detection
* Verilog RTL design
* Testbench-based verification

