# Low Power ALU - Operation Specification

## Overview
This document defines the operations supported by the ALU, opcode mapping, and flag behavior.

---

## Opcode Table

| Opcode | Operation | Description |
|--------|----------|------------|
| 0000 | ADD | A + B |
| 0001 | SUB | A - B |
| 0010 | AND | A & B |
| 0011 | OR | A | B |
| 0100 | XOR | A ^ B |
| 0101 | NOT A | ~A |
| 0110 | SHIFT LEFT | A << 1 |
| 0111 | SHIFT RIGHT | A >> 1 |
| 1000 | INC A | A + 1 |
| 1001 | DEC A | A - 1 |
| 1010 | COMPARE | A == B |

---

## Flag Definitions

- Zero (Z): Result is 0
- Carry (C): Carry-out from MSB
- Overflow (V): Signed overflow
- Negative (N): MSB of result

---

## Low Power Concept

### Operand Isolation
When enable = 0:
- Inputs forced to 0
- Switching activity minimized

### Enable Control
- ALU operations disabled when enable = 0

---

## Design Notes
- Parameterized width design (default = 8-bit)
- Supports extension to 16/32-bit
- Designed for simulation and synthesis

---

## Future Enhancements
- Multiplication / Division
- Barrel Shifter
- Pipeline ALU
- Clock gating implementation