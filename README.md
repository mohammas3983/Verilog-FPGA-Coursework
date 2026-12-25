<div align="center">
  <img src="docs/banner.svg" alt="Verilog and FPGA Coursework Banner" width="100%" />

  <br/><br/>

  [![HDL](https://img.shields.io/badge/HDL-Verilog%20%7C%20VHDL-00599C?style=for-the-badge&logo=xilinx&logoColor=white)](#assignment-catalog)
  [![Designs](https://img.shields.io/badge/Designs-14%20Complete%20Modules-22D3EE?style=for-the-badge)](#assignment-catalog)
  [![Testbenches](https://img.shields.io/badge/Testbenches-18%2B%20Verified-34D399?style=for-the-badge)](#simulation--verification)
  [![Reports](https://img.shields.io/badge/Lab%20Reports-3%20PDFs%20Included-F59E0B?style=for-the-badge)](#pdf-reports)
  [![License](https://img.shields.io/badge/License-MIT-6366F1?style=for-the-badge)](LICENSE)

  <p><strong>English</strong> | <a href="README.fa.md">نسخه فارسی (مستندات کامل)</a></p>
</div>

---

## Table of Contents

1. [Overview](#overview)
2. [Assignment Catalog](#assignment-catalog)
   - [Taklif 1 — Combinational & Sequential Fundamentals](#taklif-1--combinational--sequential-fundamentals-q1q6)
   - [HW 2 — Datapaths, Statistics & Block RAM](#hw-2--datapaths-statistics--block-ram-q1q4)
   - [HW 3 — FSMs, FIFO & Control/Datapath Partitioning](#hw-3--fsms-fifo--controldatapath-partitioning-q1q4)
   - [Lab 1 — Zynq PS–PL Bring-Up](#lab-1--zynq-pspl-bring-up)
3. [Highlighted Architecture: Elevator Control + Datapath (HW3-Q4)](#highlighted-architecture-elevator-control--datapath-hw3-q4)
4. [PDF Lab Reports](#pdf-reports)
5. [Simulation & Verification](#simulation--verification)
6. [Repository Structure](#repository-structure)

---

## Overview

A comprehensive university **FPGA & Digital Systems Design** repository containing **14 complete Verilog/VHDL hardware designs**, **18+ dedicated testbenches**, Xilinx **Block Memory Generator / FIFO / Clocking Wizard** integrations, and **3 full PDF lab reports** from **Isfahan University of Technology (IUT)**.

The coursework progresses systematically from gate-level structural adders and comparators up to **Block RAM stacks**, **streaming variance engines**, **overlapping multi-sequence FSM detectors**, **FIFO-buffered moving-average pipelines**, and a **fully partitioned Elevator Control Unit + Datapath**.

---

## Assignment Catalog

### Taklif 1 — Combinational & Sequential Fundamentals (Q1–Q6)

| Q | Design / Top Module | Submodules & Hierarchy | Key Ports & Widths | Verification |
| :---: | --- | --- | --- | --- |
| **Q1** | **4-bit Hierarchical ALU** (`alu.v`) | `halfadder.v` → `fulladder.v` → `fulladder4.v`, `mux2x1.v` → `mux4x1.v` → `mux4x1_4b.v` | `A[3:0]`, `B[3:0]`, `s1`, `s0` → `OUT[3:0]` | `alu_tb.v` (102 lines) |
| **Q2** | **2-bit & 4-bit Comparators** (`comp_2bit.v`, `comp_4bit.v`) | Cascaded magnitude comparison | `X[3:0]`, `Y[3:0]` → `X_gt_Y`, `X_eq_Y`, `X_lt_Y` | `tb_comp_2bit.v`, `tb_comp_4bit.v` |
| **Q3** | **4-Number Sorting Network** (`sort_4_nums.v`) | Combinational compare-exchange network | `a,b,c,d[3:0]` → `out1..out4[3:0]` | `tb_sort_4_nums.v` |
| **Q4** | **ASCII Upper→Lower** (`UpperToLower.v`) | Range detection (`'A'..'Z'`) + `+32` offset | `char_in[7:0]` → `char_out[7:0]` | `tb_UpperToLower.v` |
| **Q5** | **Multi-Output Clock Divider** (`ClockDivider.v`) | Synchronous counters from `24 MHz` base | `clk_24M`, `rst` → `clk_12M`, `clk_2_4M`, `clk_9_6K` | `tb_ClockDivider.v` |
| **Q6** | **16-bit Hamming Distance** (`HammingDistance.v`) | Sequential bit-serial popcount with handshake | `clk`, `rst_n`, `start`, `Data1/2[15:0]` → `Out[4:0]`, `Done` | `tb_HammingDistance.v` (119 lines) |

---

### HW 2 — Datapaths, Statistics & Block RAM (Q1–Q4)

| Q | Design / Top Module | Key Architecture & Details | Ports | Verification |
| :---: | --- | --- | --- | --- |
| **Q1** | **16-Stage 8-bit Shift Register** (`shift_register16.v`) | Synchronous byte pipeline | `clk`, `data_in[7:0]` → `data_out[7:0]` | `tb_shift_register.v` |
| **Q2** | **Streaming Mean & Variance** (`stats_calculator.v`) | Real-time arithmetic accumulator computing integer average and variance | `clk`, `data_in[7:0]` → `average[7:0]`, `variance[13:0]` | `tb_stats_calculator.v` |
| **Q3** | **BRAM Max / Min / Sum Engine** (`top_max_min.v`) | Reads dataset from Block RAM initialized with `data.coe`, emits extrema and sum with `done` flag | `clk`, `reset` → `max_val[8:0]`, `min_val[8:0]`, `sum[16:0]`, `done` | `tb_top_max_min.v` |
| **Q4** | **Block RAM LIFO Stack Controller** (`stack_controller.v`) | Command-driven stack (`NOP=2'b00`, `PUSH=2'b01`, `POP`) with `full`, `empty`, `ok`, and `count[4:0]` + full VHDL `stack_ram_ex` reference suite | `clk`, `en`, `command[1:0]`, `din[7:0]` → `dout[7:0]`, `count[4:0]`, `full`, `empty`, `ok` | `tb_stack_controler.v` (136 lines) + VHDL `stack_ram_tb.vhd` |

---

### HW 3 — FSMs, FIFO & Control/Datapath Partitioning (Q1–Q4)

| Q | Design / Top Module | Key Architecture & Details | Ports | Verification |
| :---: | --- | --- | --- | --- |
| **Q1** | **Multi-Sequence Overlapping Detector** (`multi_sequence_detector.v` + `top_module.v`) | Simultaneously detects `11`, `111`, and `10101` with overlapping FSM states + `dcm_clk` wrapper | `clk`, `rst`, `din` → `out_11`, `out_111`, `out_10101` | `tb_fsm.v`, `tb_top_module.v` |
| **Q2** | **FIFO-Buffered Moving Average** (`moving_average.v` + `top_system.v`) | Clocking Wizard (`clk_wiz_0`) + Xilinx `fifo_generator_0` feeding a streaming moving-average filter | `IN_CLK`, `RESET`, `Data_in[7:0]`, `wr_en` → `Data_out[7:0]` | `tb_top_system.v` |
| **Q3** | **Vending Machine FSM** (`vending_machine.v`) | 5-state Moore/Mealy FSM (`S0, S5, S10, S15, S20`) handling `coin5`/`coin10` inputs, product dispense, and change return | `clk`, `rst`, `coin5`, `coin10` → `dispense`, `change` | `tb_vending_machine.v` |
| **Q4** | **Elevator Controller + Datapath** (`elevator_top.v`) | Cleanly partitioned `elevator_control_unit.v` (143 lines) + `elevator_datapath.v` (102 lines) supporting directional interception & door timer | `clk`, `rst`, `req_valid`, `target_floor[7:0]` → `current_floor[7:0]`, `motor_up`, `motor_down`, `door_open` | 3 testbenches: `tb_elevator_control_unit.v`, `tb_elevator_datapath.v`, `tb_elevator_top.v` |

---

### Lab 1 — Zynq PS–PL Bring-Up
- `lab1/` contains `CONDITIONS.xdc` and the Zynq-7000 Block Design wrapper (`design_1_wrapper.v`) connecting `processing_system7_0` over AXI to PL logic (`Op1_0`, `Op1_1`, `Res_0`, `gpio_rtl_0_tri_o`).

---

## Highlighted Architecture: Elevator Control + Datapath (HW3-Q4)

```mermaid
flowchart LR
    REQ["req_valid + target_floor[7:0]"] --> CU["elevator_control_unit.v<br/>(FSM Controller)"]
    REQ --> DP["elevator_datapath.v<br/>(Floor & Timer Registers)"]
    CU -- "ld_dest, inc/dec_floor,<br/>intercept_up/down,<br/>inc/clr_timer" --> DP
    DP -- "floor_match, timer_done,<br/>should_intercept_up/down,<br/>current_floor[7:0]" --> CU
    CU --> OUT["motor_up, motor_down, door_open"]
    DP --> FLR["current_floor[7:0]"]
```

---

## PDF Lab Reports

All original university reports are included directly in the repository:
- [`coursework/taklif1/Report.pdf`](coursework/taklif1/Report.pdf)
- [`coursework/hw2/report.pdf`](coursework/hw2/report.pdf)
- [`coursework/hw3/HW3FPGAReport.pdf`](coursework/hw3/HW3FPGAReport.pdf)

---

## Simulation & Verification

Every design includes a dedicated self-contained Verilog testbench under `sim_1/new/`:
1. Create a Vivado RTL project (any Artix-7 or Zynq-7000 part).
2. Add the target question's `sources_1/new/*.v` to **Design Sources** and `sim_1/new/*.v` to **Simulation Sources**.
3. Run **Behavioral Simulation** (`Run All`) to inspect waveforms and console assertions.

---

<div align="center">
  <strong>MohammadSadegh Ghasemi</strong> — Isfahan University of Technology (IUT)<br/>
  GitHub: <a href="https://github.com/mohammas3983">@mohammas3983</a>
</div>
