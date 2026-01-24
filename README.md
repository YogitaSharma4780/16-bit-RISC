# 16-Bit RISC Processor Design

## 📖 Project Overview
This project implements a **16-bit RISC (Reduced Instruction Set Computer) processor** using **Verilog HDL**.  
The processor follows core RISC principles such as a small instruction set, register-to-register operations, and simple control logic.

The design focuses on **modularity, clarity, and verification** using unit-level and system-level testbenches.

---

## 🎯 Objectives
- Design a functional **16-bit RISC CPU**
- Implement core datapath and control units
- Verify correct instruction execution through simulation
- Demonstrate understanding of **computer architecture and digital design**

---

## 🧩 Processor Architecture

### Major Modules
- **Instruction Decoder** – Decodes opcode, registers, and immediate values
- **Control Unit** – FSM-based control for instruction sequencing
- **ALU** – Arithmetic, logical, shift, compare, and branch operations
- **Register File** – 8 internal registers for operand storage
- **Program Counter (PC)** – Handles instruction sequencing and branching
- **RAM** – Simulated instruction/data memory
- **Testbenches** – Module-level and full system verification

---

## 🛠️ Tools & Technologies
- Verilog HDL
- Xilinx Vivado Simulator
- Verilog Testbenches
- Waveform Viewer (Vivado)

---

## 🧪 Verification Strategy
- Individual unit testbenches for:
  - Instruction Decoder
  - Register File
  - ALU
- Integrated top-level testbench for full processor execution
- Waveform analysis to verify:
  - Control signal timing
  - Datapath correctness
  - Instruction flow

---

## 📌 Key Features
- 16-bit instruction and data width
- FSM-based control unit
- Register-to-register and immediate instructions
- Branch and jump instruction support
- Modular and extensible design

---

## 🚀 Future Enhancements
- Add pipelining for improved performance
- Extend instruction set
- Integrate cache memory
- Synthesize design for FPGA or ASIC implementation

---

## 👩‍💻 Author
- Kriti Agrawal / Team (update as needed)

---

## 📜 License
This project is for academic and educational purposes.
