# ⚡ Low-Power ALU Design using Verilog

## 🚀 Overview

This project implements a **parameterized low-power Arithmetic Logic Unit (ALU)** using Verilog HDL.

It supports multiple arithmetic and logical operations while incorporating **low-power techniques** such as:

* Operand Isolation
* Enable-based computation control
* Reduced switching activity

A **self-checking testbench** is used to verify correctness automatically.

---

## 🎯 Features

* ✅ Parameterized (8/16/32-bit scalable)
* ✅ Arithmetic + Logic Operations
* ✅ Flag Generation (Zero, Carry, Overflow, Negative)
* ✅ Low-Power Design (Operand Isolation)
* ✅ Self-Checking Testbench (Auto PASS/FAIL)
* ✅ Waveform Verification (EPWave)

---

## 🧠 ALU Operations

| Opcode | Operation   |
| ------ | ----------- |
| 0000   | ADD         |
| 0001   | SUB         |
| 0010   | AND         |
| 0011   | OR          |
| 0100   | XOR         |
| 0101   | NOT         |
| 0110   | SHIFT LEFT  |
| 0111   | SHIFT RIGHT |
| 1000   | INCREMENT   |
| 1001   | DECREMENT   |
| 1010   | COMPARE     |

---

## ⚡ Low-Power Techniques

### 🔹 Operand Isolation

Inputs are masked when enable = 0:

```verilog
A_iso = enable ? A : 0;
B_iso = enable ? B : 0;
```

### 🔹 Enable-Based Control

* No switching when disabled
* Holds previous result

---

## 🧪 Verification

✔ Self-checking testbench
✔ Automatic result validation
✔ Edge case testing

### ✅ Simulation Result:

```
TOTAL PASSED = 11
TOTAL FAILED = 0
ALL TESTS PASSED
```

---

## 📊 Waveform Output

* Correct ALU operations
* Overflow detection
* Zero & Negative flags
* Low-power behavior verified

---

## 🛠 Tools Used

* Verilog HDL
* Icarus Verilog
* EDA Playground
* EPWave

---

## ▶️ How to Run

### EDA Playground:

1. Paste `alu.v`, `alu_tb.v`, `alu_defines.vh`
2. Select Icarus Verilog
3. Click Run

### Local:

```bash
iverilog -o alu.out alu.v alu_tb.v
vvp alu.out
gtkwave dump.vcd
```

---

## 📁 Folder Structure

```
Low-Power-ALU-Verilog/
│
├── rtl/
├── tb/
├── waveforms/
├── reports/
├── images/
├── docs/
├── README.md
└── .gitignore
```

---

## 📸 Project Proof

* ✔ RTL Code
* ✔ Testbench
* ✔ Simulation Logs
* ✔ Waveforms
* ✔ GitHub Repository

---

## 🔮 Future Improvements

* Clock gating implementation
* Pipeline ALU
* Integration with CPU datapath
* Power analysis using Vivado

---

## 🎓 Learning Outcomes

* RTL Design using Verilog
* Low-Power VLSI Concepts
* Verification Techniques
* Waveform Debugging

---

## 👨‍💻 Author

**Yuva Karthikeswar Dadisetty**

---

## ⭐ If you like this project, give it a star!
