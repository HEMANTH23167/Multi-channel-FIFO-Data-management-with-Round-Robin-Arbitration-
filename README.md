# Multi-Channel FIFO Data Management with Round-Robin Arbitration

## 1. Project Overview

Designed and implemented a multi-channel FIFO-based data management architecture using Verilog HDL. The system consists of four independent FIFO buffers, a Round-Robin Arbiter, and a 4:1 Multiplexer to manage multiple data streams and provide fair access to a shared output.

The arbiter monitors FIFO availability, generates one-hot grant signals, and automatically skips empty FIFOs during circular selection.

## 2. Architecture

- **FIFO Buffers:** Four independent FIFOs, each supporting 8-bit data with a configurable depth of 8.
- **Round-Robin Arbiter:** Implements fair channel selection through circular arbitration.
- **One-Hot Grant Generation:** Generates a 4-bit grant signal to identify the selected FIFO.
- **Empty FIFO Handling:** Automatically skips unavailable FIFO channels during arbitration.
- **Data Multiplexer:** A 4:1 MUX routes the selected FIFO data to a common output.
- **Top-Level Integration:** Integrates all FIFO modules, arbitration logic, and data selection circuitry.

## 3. Design Specifications

| Parameter | Specification |
|---|---|
| Number of FIFO Channels | 4 |
| Data Width | 8 bits |
| FIFO Depth | 8 |
| Arbitration Scheme | Round-Robin |
| Grant Signal | 4-bit One-Hot |
| Output Selection | 4:1 Multiplexer |
| Hardware Description Language | Verilog HDL |

## 4. Functional Verification

Developed a Verilog-based testbench to verify the integrated architecture under different operating conditions.

**Verification Scenarios:**

1. FIFO write and read operations.
2. Round-robin arbitration across all four channels.
3. Automatic skipping of empty FIFOs.
4. Arbitration with multiple empty FIFO channels.
5. Continuous data-flow operation.
6. Grant signal and output data validation.

## 5. Simulation and Results

Performed simulation and waveform analysis to validate:

- FIFO data storage and retrieval.
- Correct circular arbitration sequence.
- One-hot grant signal generation.
- Empty-FIFO skipping functionality.
- Correct data routing to the shared output.

## 6. Design and Verification Flow

Verilog RTL Development → Module Integration → Testbench Development → Functional Simulation → Waveform Analysis

## 7. Technical Skills

- Verilog HDL
- RTL Design
- FIFO Architecture
- Round-Robin Arbitration
- Digital Design
- Testbench Development
- Functional Verification
- Simulation and Waveform Analysis

## 8. Applications

- Multi-channel communication systems
- Network-on-Chip data handling
- DMA controllers
- Shared data bus architectures
- Multi-source data processing systems

## 9. Future Enhancements

- Scalable architecture supporting additional FIFO channels.
- Configurable data width and FIFO depth.
- SystemVerilog-based verification.
- Assertion-Based Verification and Functional Coverage.
- UVM-based verification environment.

## Author

**Hemanth B R**  
M.Tech in VLSI Design  
Amrita Vishwa Vidyapeetham
Email: hemanthhrh23167@gmail.com
# Multi-Channel FIFO Data Management with Round-Robin Arbitration

## 1. Project Overview

Designed and implemented a multi-channel FIFO-based data management architecture using Verilog HDL. The system consists of four independent FIFO buffers, a Round-Robin Arbiter, and a 4:1 Multiplexer to manage multiple data streams and provide fair access to a shared output.

The arbiter monitors FIFO availability, generates one-hot grant signals, and automatically skips empty FIFOs during circular selection.

## 2. Architecture

- **FIFO Buffers:** Four independent FIFOs, each supporting 8-bit data with a configurable depth of 8.
- **Round-Robin Arbiter:** Implements fair channel selection through circular arbitration.
- **One-Hot Grant Generation:** Generates a 4-bit grant signal to identify the selected FIFO.
- **Empty FIFO Handling:** Automatically skips unavailable FIFO channels during arbitration.
- **Data Multiplexer:** A 4:1 MUX routes the selected FIFO data to a common output.
- **Top-Level Integration:** Integrates all FIFO modules, arbitration logic, and data selection circuitry.

## 3. Design Specifications

| Parameter | Specification |
|---|---|
| Number of FIFO Channels | 4 |
| Data Width | 8 bits |
| FIFO Depth | 8 |
| Arbitration Scheme | Round-Robin |
| Grant Signal | 4-bit One-Hot |
| Output Selection | 4:1 Multiplexer |
| Hardware Description Language | Verilog HDL |

## 4. Functional Verification

Developed a Verilog-based testbench to verify the integrated architecture under different operating conditions.

**Verification Scenarios:**

1. FIFO write and read operations.
2. Round-robin arbitration across all four channels.
3. Automatic skipping of empty FIFOs.
4. Arbitration with multiple empty FIFO channels.
5. Continuous data-flow operation.
6. Grant signal and output data validation.

## 5. Simulation and Results

Performed simulation and waveform analysis to validate:

- FIFO data storage and retrieval.
- Correct circular arbitration sequence.
- One-hot grant signal generation.
- Empty-FIFO skipping functionality.
- Correct data routing to the shared output.

## 6. Design and Verification Flow

Verilog RTL Development → Module Integration → Testbench Development → Functional Simulation → Waveform Analysis

## 7. Technical Skills

- Verilog HDL
- RTL Design
- FIFO Architecture
- Round-Robin Arbitration
- Digital Design
- Testbench Development
- Functional Verification
- Simulation and Waveform Analysis

## 8. Applications

- Multi-channel communication systems
- Network-on-Chip data handling
- DMA controllers
- Shared data bus architectures
- Multi-source data processing systems

## 9. Future Enhancements

- Scalable architecture supporting additional FIFO channels.
- Configurable data width and FIFO depth.
- SystemVerilog-based verification.
- Assertion-Based Verification and Functional Coverage.
- UVM-based verification environment.

## Author

**Hemanth B R**  
M.Tech in VLSI Design  
Amrita Vishwa Vidyapeetham
Email: hemanthhrh23167@gmail.com
https://www.linkedin.com/in/hemanthbr23167/
