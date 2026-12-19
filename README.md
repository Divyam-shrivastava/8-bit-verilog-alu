# 2-Bit & 8-Bit Combinational ALU in Verilog HDL

![Language](https://img.shields.io/badge/Language-Verilog%20HDL-blue)
![EDA](https://img.shields.io/badge/EDA-AMD%2FXilinx%20Vivado%20v2026.1-red)
![License](https://img.shields.io/badge/License-MIT-green)

A synthesizable **combinational Arithmetic Logic Unit (ALU)** designed in Verilog HDL—starting with a **2-bit prototype** and scaled to a full **8-bit architecture**—and functionally verified using **AMD/Xilinx Vivado (`v2026.1`) XSim**.

The ALU supports 8 arithmetic and logical operations controlled by a 3-bit `opcode` and outputs 4 standard status flags (`carry`, `overflow`, `zero`, and `negative`).

---

## Key Features

- **Scalable Design:** Built and verified as both a **2-bit ALU** (`A[1:0]`, `B[1:0]`) and an **8-bit ALU** (`A[7:0]`, `B[7:0]`).
- **8 Operations:** Selected via a 3-bit `opcode[2:0]`.
- **4 Status Flags:**
  - `zero` — High when `result` is all `0`s.
  - `carry` — Unsigned carry-out (`ADD`) or borrow (`SUB`).
  - `overflow` — Signed two's-complement overflow detection.
  - `negative` — Most Significant Bit (MSB) of `result`.
- **Latch-Free Combinational Logic:** Uses `always @(*)` with safe default assignments.

---

## Port Description

| Signal | Direction | 2-Bit Width | 8-Bit Width | Description |
| :--- | :---: | :---: | :---: | :--- |
| `A` | Input | `[1:0]` | `[7:0]` | First operand |
| `B` | Input | `[1:0]` | `[7:0]` | Second operand |
| `opcode` | Input | `[2:0]` | `[2:0]` | Operation select signal |
| `result` | Output | `[1:0]` | `[7:0]` | Computed ALU output |
| `carry` | Output | `1-bit` | `1-bit` | Carry-out / borrow flag |
| `overflow` | Output | `1-bit` | `1-bit` | Signed overflow flag |
| `zero` | Output | `1-bit` | `1-bit` | Zero result flag |
| `negative` | Output | `1-bit` | `1-bit` | Sign bit (`MSB` of `result`) |

---

## Opcode & Operations Table

| `opcode` | Mnemonic | Operation | Description | Affected Flags |
| :---: | :---: | :--- | :--- | :--- |
| `000` (`0`) | `ADD` | `A + B` | Addition | `carry`, `overflow`, `zero`, `negative` |
| `001` (`1`) | `SUB` | `A - B` | Subtraction | `carry`, `overflow`, `zero`, `negative` |
| `010` (`2`) | `PASS_A` | `A` | Pass operand `A` | `zero`, `negative` |
| `011` (`3`) | `PASS_B` | `B` | Pass operand `B` | `zero`, `negative` |
| `100` (`4`) | `AND` | `A & B` | Bitwise AND | `zero`, `negative` |
| `101` (`5`) | `OR` | `A \| B` | Bitwise OR | `zero`, `negative` |
| `110` (`6`) | `XOR` | `A ^ B` | Bitwise XOR | `zero`, `negative` |
| `111` (`7`) | `NOT_A` | `~A` | Bitwise NOT of `A` | `zero`, `negative` |

---

## Simulation Waveforms (AMD/Xilinx Vivado XSim)

### 1. 2-Bit ALU Simulation (`0–100 ns`)
Verifies all 8 opcodes (`0`–`7`) along with `carry`, `overflow`, `zero`, and `negative` flag transitions on 2-bit operands (`A[1:0]`, `B[1:0]`).

![2-Bit ALU Simulation Waveform](docs/waveform_2bit.png)

### 2. 8-Bit ALU Simulation (`0–100 ns`)
Verifies all 8 opcodes (`0`–`7`) on 8-bit operands (`A[7:0]`, `B[7:0]`) in hexadecimal:
- `0–10 ns`: `ADD` (`11 + 21 = 32`)
- `10–20 ns`: `ADD` (`f9 + a9 = a2`, `carry = 1`)
- `20–30 ns`: `SUB` (`40 - 29 = 17`)
- `30–40 ns`: `SUB` (`20 - 40 = e0`, `carry = 1`)
- `40–50 ns`: `PASS_A` (`02`)
- `50–60 ns`: `PASS_B` (`01`)
- `60–70 ns`: `AND` (`03 & 02 = 02`)
- `70–80 ns`: `OR` (`01 | 02 = 03`)
- `80–90 ns`: `XOR` (`03 ^ 01 = 02`)
- `90–100 ns`: `NOT_A` (`~01 = fe`)

![8-Bit ALU Simulation Waveform](docs/waveform_8bit.png)

---

## Repository Structure

```text
8-bit-verilog-alu/
├── src/
│   ├── alu_2bit.v
│   └── alu_8bit.v
├── sim/
│   ├── tb_alu_2bit.v
│   └── tb_alu_8bit.v
├── docs/
│   ├── waveform_2bit.png
│   └── waveform_8bit.png
├── .gitignore
├── LICENSE
└── README.md
