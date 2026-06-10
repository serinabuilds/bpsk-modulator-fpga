# BPSK Modulator on FPGA

# Overview

This project presents the design and implementation of a **Binary Phase Shift Keying (BPSK) Modulator** using **Verilog HDL** for FPGA-based digital communication systems. The modulator converts binary input data into a BPSK-modulated carrier by introducing a **0° or 180° phase shift** depending on the input bit.

The project demonstrates **RTL design, digital communication concepts, functional verification, and FPGA-oriented hardware development**. It serves as a practical implementation of digital modulation techniques widely used in modern wireless and satellite communication systems.

---

# Objectives

- Design a BPSK Modulator using Verilog HDL
- Develop a modular and synthesizable RTL architecture
- Simulate and verify functionality through testbenches
- Generate and analyze output waveforms
- Create an FPGA-ready implementation for digital communication applications

---

# Architecture

```
                Binary Input Data
                        │
                        ▼
              BPSK Modulator Logic
                        │
                        ▼
             Carrier Signal Generation
                        │
                        ▼
              BPSK Modulated Output
```

The input data controls the phase of the carrier signal:

- **Bit = 1 → 0° phase**
- **Bit = 0 → 180° phase**

---

# Tools & Technologies

- Verilog HDL
- FPGA Design Methodology
- Xilinx Vivado / ModelSim *(modify according to your setup)*
- GTKWave *(for waveform visualization)*
- Digital Communication Concepts

---

# Repository Structure

```
bpsk-modulator-fpga/
│
├── src/
│   ├── bpsk_modulator.v
│
├── testbench/
│   ├── bpsk_modulator_tb.v
│
├── simulation/
│   ├── waveforms/
│
├── images/
│   ├── waveform.png
│
├── docs/
│   ├── project_report.pdf
│
└── README.md
```

---

# Working Principle

Binary Phase Shift Keying (BPSK) is one of the simplest and most robust digital modulation techniques. It represents binary information by changing the phase of a sinusoidal carrier.

| Input Bit | Carrier Phase |
|-----------|--------------|
| **1** | **0°** |
| **0** | **180°** |

Mathematically,

\[
s(t)=A_c\cos\left(2\pi f_ct+\pi(1-b)\right)
\]

where,

- \(A_c\) = Carrier amplitude
- \(f_c\) = Carrier frequency
- \(b\) = Input binary data

---

# Features

- Verilog HDL implementation
- Modular RTL architecture
- Synthesizable FPGA design
- Functional verification through simulation
- Easy to extend for complete digital communication systems

---

# Simulation Procedure

1. Compile the Verilog source files.
2. Compile the testbench.
3. Run the simulation.
4. Observe the generated waveforms.
5. Verify the carrier phase changes according to the input data.

---

# Simulation Results


Example:

```markdown
![Simulation Waveform](images/waveform.png)
```


---

# Expected Output

| Binary Input | Output Signal |
|--------------|--------------|
| 1 | Carrier with 0° phase |
| 0 | Carrier with 180° phase |

The output waveform exhibits phase reversal corresponding to the transmitted binary sequence while maintaining a constant amplitude.

---

# Skills Demonstrated

- Verilog HDL
- FPGA Design
- RTL Design
- Digital Communication Systems
- Functional Verification
- Testbench Development
- Digital Signal Processing Fundamentals
- Hardware-Oriented System Design

---

# Applications

- Digital Communication Systems
- Software Defined Radio (SDR)
- Wireless Communication
- Satellite Communication
- FPGA and VLSI Education
- Embedded Signal Processing

---

# Future Work

- Implement a BPSK Demodulator
- Design and integrate a Costas Loop for carrier recovery
- Perform BER (Bit Error Rate) analysis under AWGN channel
- Develop a complete BPSK Transceiver
- Hardware validation on an FPGA development board
- Extend the design to QPSK and higher-order modulation schemes

---

# Author

**Serina Sakhare**

Electronics and Communication Engineering  
Interested in **FPGA Design, Digital Communication, VLSI, and Digital Signal Processing**.

---

# ⭐ Acknowledgement

This project was developed as part of independent learning and hands-on practice in **Digital Communication Systems** and **FPGA-based Hardware Design** using **Verilog HDL**.

If you found this project useful, feel free to ⭐ the repository.
