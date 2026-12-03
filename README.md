# Multi-Channel FIFO Data Management with Round-Robin Arbitration

## 📌 Project Overview

Designed and implemented a multi-channel FIFO-based data management system using Verilog HDL. The architecture consists of four independent FIFO buffers, a Round-Robin Arbiter, and a 4:1 Multiplexer to manage multiple data streams and provide fair access to a shared output.

The arbiter monitors FIFO availability, generates one-hot grant signals, and automatically skips empty FIFOs during circular selection.

## 🏗️ Architecture

- **Four Independent FIFOs:** Each FIFO stores 8-bit data with a configurable depth (default: 8).
- **Round-Robin Arbiter:** Selects available FIFO channels in circular order.
- **One-Hot Grant Generation:** Generates a 4-bit grant signal to identify the selected FIFO.
- **Empty FIFO Skipping:** Automatically bypasses unavailable FIFO channels.
- **4:1 Multiplexer:** Routes the selected FIFO data to a common output.
- **Top-Level Integration:** Connects all FIFO modules, arbitration logic, and data selection circuitry.

## ⚙️ Design Specifications

| Parameter | Description |
|---|---|
| Number of FIFOs | 4 |
| Data Width | 8 bits |
| FIFO Depth | 8 |
| Arbitration Scheme | Round-Robin |
| Grant Signal | 4-bit One-Hot |
| Output Selection | 4:1 Multiplexer |
| HDL | Verilog |

## 🧪 Functional Verification

Developed a Verilog testbench to verify the integrated design under different operating conditions.

**Test Scenarios:**

1. FIFO write and read operations.
2. Round-robin selection across all four FIFOs.
3. Automatic skipping of empty FIFOs.
4. Arbitration when multiple FIFOs are empty.
5. Continuous data-flow operation.
6. Verification of grant signals and selected output data.

## 📊 Simulation Results

Simulation waveforms were analyzed to verify:

- Correct FIFO data storage and retrieval.
- Circular arbitration sequence.
- One-hot grant generation.
- Empty-FIFO skipping behavior.
- Correct data transfer to the shared output.

## 🔬 Design Flow

**Verilog RTL Design** → **Module Integration** → **Testbench Development** → **Functional Simulation** → **Waveform Analysis**

## 🛠️ Technologies & Concepts

- Verilog HDL
- RTL Design
- FIFO Architecture
- Round-Robin Arbitration
- Testbench Development
- Functional Verification
- Simulation and Waveform Analysis

## 🌐 Applications

- Multi-channel communication systems
- Network-on-Chip (NoC) data handling
- DMA controllers
- Shared data buses
- Multi-source data processing systems

## 🚀 Future Enhancements

- Parameterizable number of FIFO channels.
- Configurable data width and FIFO depth.
- SystemVerilog-based verification.
- Assertion-Based Verification (SVA) and Functional Coverage.
- UVM-based verification environment.

## Author

**Hemanth B R**  
M.Tech – VLSI Design  
Amrita Vishwa Vidyapeetham
hemanthhrh23167@gmail.com
9880323303
