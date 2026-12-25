<div dir="rtl">

<div align="center">
  <img src="docs/banner.svg" alt="مجموعه کامل تمرین‌ها و آزمایش‌های Verilog و Vivado (۱۴ طراحی مستقل)" width="100%" />
  <br/><br/>
  <a href="#فهرست-کامل-فایل‌ها"><img alt="Files" src="https://img.shields.io/badge/Files-92-34d399?style=for-the-badge" /></a>
  <a href="#مرجع-ماژول‌های-rtl"><img alt="HDL" src="https://img.shields.io/badge/HDL-58-a78bfa?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>
  <p><strong>فارسی</strong> | <a href="README.md">English Documentation (مستندات کامل)</a></p>

</div>

---

## معرفی جامع پروژه

مجموعه جامع تمرین‌های FPGA دانشگاه صنعتی اصفهان شامل ۱۴ طراحی کامل در سری‌های `taklif1`، `hw2`، `hw3` و `lab1` به همراه بیش از ۱۸ تست‌بنچ و ۳ گزارش رسمی PDF.

تمام جداول ماژول‌ها، پورت‌ها، پارامترها، قیدهای `.xdc`، آمار فایل‌های `.coe/.mem` و هش‌های SHA-256 **مستقیماً از سورس واقعی داخل مخزن استخراج شده‌اند**.

---

## آمار و ساختار مخزن

| شاخص | مقدار |
| --- | :---: |
| **کل فایل‌های تمیز** | `92` |
| **فایل‌های Verilog / SystemVerilog** | `49` |
| **فایل‌های VHDL** | `9` |
| **فایل‌های قید XDC** | `17` |
| **فایل‌های حافظه/ضریب (`.coe/.mem`)** | `1` |
| **اسکریپت‌های Python / TCL / MATLAB** | `2` |
| **گزارش‌های PDF** | `3` |
| **مجموع خطوط کد (HDL + اسکریپت)** | `10,075` |
| **حجم کل مخزن** | `1138.0 KB` |

---

## مرجع ماژول‌های RTL

### 1. ماژول `tb_shift_register` — [`coursework/hw2/Q1/prj1/prj1.srcs/sim_1/new/tb_shift_register.v`](coursework/hw2/Q1/prj1/prj1.srcs/sim_1/new/tb_shift_register.v) (`88` خط | SHA-256: `412fc26f`)

### 2. ماژول `shift_register16` — [`coursework/hw2/Q1/prj1/prj1.srcs/sources_1/new/shift_register16.v`](coursework/hw2/Q1/prj1/prj1.srcs/sources_1/new/shift_register16.v) (`61` خط | SHA-256: `2ab2c340`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `[7:0]` | `data_in` |
| `output` | `wire` | `[7:0]` | `data_out` |

### 3. ماژول `tb_stats_calculator` — [`coursework/hw2/Q2/project_1/project_1.srcs/sim_1/new/tb_stats_calculator.v`](coursework/hw2/Q2/project_1/project_1.srcs/sim_1/new/tb_stats_calculator.v) (`72` خط | SHA-256: `2f03d133`)

### 4. ماژول `stats_calculator` — [`coursework/hw2/Q2/project_1/project_1.srcs/sources_1/new/stats_calculator.v`](coursework/hw2/Q2/project_1/project_1.srcs/sources_1/new/stats_calculator.v) (`83` خط | SHA-256: `ac8499a6`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `[7:0]` | `data_in` |

### 5. ماژول `tb_top_max_min` — [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sim_1/new/tb_top_max_min.v`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sim_1/new/tb_top_max_min.v) (`72` خط | SHA-256: `a23d8a7e`)

### 6. ماژول `top_max_min` — [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/new/top_max_min.v`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/new/top_max_min.v) (`94` خط | SHA-256: `344124c3`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `reset` |
| `output` | `wire` | `1-bit` | `done` |

### 7. ماژول `tb_stack_controler` — [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sim_1/new/tb_stack_controler.v`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sim_1/new/tb_stack_controler.v) (`136` خط | SHA-256: `4faee974`)

### 8. ماژول `stack_controller` — [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/new/stack_controller.v`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/new/stack_controller.v) (`118` خط | SHA-256: `c16ddaff`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `en` |
| `input` | `wire` | `[1:0]` | `command` |
| `input` | `wire` | `[7:0]` | `din` |
| `output` | `reg` | `[7:0]` | `dout` |
| `output` | `reg` | `[4:0]` | `count` |
| `output` | `reg` | `1-bit` | `full` |
| `output` | `reg` | `1-bit` | `empty` |
| `output` | `reg` | `1-bit` | `ok` |

### 9. ماژول `tb_fsm` — [`coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_fsm.v`](coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_fsm.v) (`87` خط | SHA-256: `b9464d42`)

### 10. ماژول `tb_top_module` — [`coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_top_module.v`](coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_top_module.v) (`85` خط | SHA-256: `6e1a5dcd`)

### 11. ماژول `multi_sequence_detector` — [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/multi_sequence_detector.v`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/multi_sequence_detector.v) (`158` خط | SHA-256: `769d3bc6`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `1-bit` | `din` |
| `output` | `reg` | `1-bit` | `out_11` |
| `output` | `reg` | `1-bit` | `out_111` |
| `output` | `reg` | `1-bit` | `out_10101` |

### 12. ماژول `top_module` — [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/top_module.v`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/top_module.v) (`62` خط | SHA-256: `696c84ba`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk_100MHz_in` |
| `input` | `wire` | `1-bit` | `rst_btn_in` |
| `input` | `wire` | `1-bit` | `din_switch` |
| `output` | `wire` | `1-bit` | `out_11_led` |
| `output` | `wire` | `1-bit` | `out_111_led` |
| `output` | `wire` | `1-bit` | `out_10101_led` |

### 13. ماژول `tb_top_system` — [`coursework/hw3/Q2/Average_System/Average_System.srcs/sim_1/new/tb_top_system.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sim_1/new/tb_top_system.v) (`79` خط | SHA-256: `4e8f2796`)

### 14. ماژول `moving_average` — [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/moving_average.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/moving_average.v) (`57` خط | SHA-256: `00fd4732`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `1-bit` | `valid_in` |
| `input` | `wire` | `[7:0]` | `data_in` |

### 15. ماژول `top_system` — [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/top_system.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/top_system.v) (`87` خط | SHA-256: `7d67a9a5`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `IN_CLK` |
| `input` | `wire` | `1-bit` | `RESET` |
| `input` | `wire` | `[7:0]` | `Data_in` |
| `input` | `wire` | `1-bit` | `wr_en` |
| `output` | `wire` | `[7:0]` | `Data_out` |

### 16. ماژول `tb_vending_machine` — [`coursework/hw3/Q3/prg/prg.srcs/sim_1/new/tb_vending_machine.v`](coursework/hw3/Q3/prg/prg.srcs/sim_1/new/tb_vending_machine.v) (`95` خط | SHA-256: `bff0ffa9`)

### 17. ماژول `vending_machine` — [`coursework/hw3/Q3/prg/prg.srcs/sources_1/new/vending_machine.v`](coursework/hw3/Q3/prg/prg.srcs/sources_1/new/vending_machine.v) (`100` خط | SHA-256: `225a811d`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `1-bit` | `coin5` |
| `input` | `wire` | `1-bit` | `coin10` |
| `output` | `reg` | `1-bit` | `dispense` |
| `output` | `reg` | `1-bit` | `change` |

### 18. ماژول `tb_elevator_control_unit` — [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_control_unit.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_control_unit.v) (`82` خط | SHA-256: `76032d78`)

### 19. ماژول `tb_elevator_datapath` — [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_datapath.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_datapath.v) (`100` خط | SHA-256: `643f1b74`)

### 20. ماژول `tb_elevator_top` — [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_top.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_top.v) (`120` خط | SHA-256: `8762ae89`)

### 21. ماژول `elevator_control_unit` — [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_control_unit.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_control_unit.v) (`143` خط | SHA-256: `d4baff48`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `1-bit` | `req_valid` |
| `input` | `wire` | `[7:0]` | `target_floor` |
| `input` | `wire` | `[7:0]` | `current_floor` |
| `input` | `wire` | `1-bit` | `floor_match` |
| `input` | `wire` | `1-bit` | `timer_done` |
| `input` | `wire` | `1-bit` | `should_intercept_up` |
| `input` | `wire` | `1-bit` | `should_intercept_down` |
| `output` | `reg` | `1-bit` | `ld_dest` |
| `output` | `reg` | `1-bit` | `intercept_up` |
| `output` | `reg` | `1-bit` | `intercept_down` |
| `output` | `reg` | `1-bit` | `inc_floor` |
| `output` | `reg` | `1-bit` | `dec_floor` |
| `output` | `reg` | `1-bit` | `inc_timer` |
| `output` | `reg` | `1-bit` | `clr_timer` |
| `output` | `reg` | `1-bit` | `motor_up` |
| `output` | `reg` | `1-bit` | `motor_down` |
| `output` | `reg` | `1-bit` | `door_open` |

### 22. ماژول `elevator_datapath` — [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_datapath.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_datapath.v) (`102` خط | SHA-256: `e863a680`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `[7:0]` | `target_flour` |
| `input` | `wire` | `1-bit` | `req_valid` |
| `input` | `wire` | `1-bit` | `intercept_up` |
| `input` | `wire` | `1-bit` | `intercept_down` |
| `input` | `wire` | `1-bit` | `inc_flour` |
| `input` | `wire` | `1-bit` | `dec_flour` |
| `input` | `wire` | `1-bit` | `inc_timer` |
| `input` | `wire` | `1-bit` | `clr_timer` |
| `output` | `wire` | `1-bit` | `flour_match` |
| `output` | `wire` | `1-bit` | `timer_done` |
| `output` | `wire` | `1-bit` | `should_intercept_up` |
| `output` | `wire` | `1-bit` | `should_intercept_down` |

### 23. ماژول `elevator_top` — [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_top.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_top.v) (`79` خط | SHA-256: `d2900cc0`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `1-bit` | `req_valid` |
| `input` | `wire` | `[7:0]` | `target_floor` |
| `output` | `wire` | `[7:0]` | `current_floor` |
| `output` | `wire` | `1-bit` | `motor_up` |
| `output` | `wire` | `1-bit` | `motor_down` |
| `output` | `wire` | `1-bit` | `door_open` |

### 24. ماژول `alu_tb` — [`coursework/taklif1/Q1/sim_1/new/alu_tb.v`](coursework/taklif1/Q1/sim_1/new/alu_tb.v) (`102` خط | SHA-256: `0177a200`)

### 25. ماژول `alu` — [`coursework/taklif1/Q1/sources_1/new/alu.v`](coursework/taklif1/Q1/sources_1/new/alu.v) (`63` خط | SHA-256: `73e893c2`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `A` |
| `input` | `wire` | `[3:0]` | `B` |
| `input` | `wire` | `1-bit` | `s1` |
| `input` | `wire` | `1-bit` | `s0` |
| `output` | `wire` | `[3:0]` | `OUT` |

### 26. ماژول `fulladderOneBit` — [`coursework/taklif1/Q1/sources_1/new/fulladder.v`](coursework/taklif1/Q1/sources_1/new/fulladder.v) (`40` خط | SHA-256: `efc828f0`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `a` |
| `input` | `wire` | `1-bit` | `b` |
| `input` | `wire` | `1-bit` | `c_in` |
| `output` | `wire` | `1-bit` | `sum` |
| `output` | `wire` | `1-bit` | `c_out` |

### 27. ماژول `fulladder4` — [`coursework/taklif1/Q1/sources_1/new/fulladder4.v`](coursework/taklif1/Q1/sources_1/new/fulladder4.v) (`38` خط | SHA-256: `a039837c`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `a` |
| `input` | `wire` | `[3:0]` | `b` |
| `input` | `wire` | `1-bit` | `c_in` |
| `output` | `wire` | `[3:0]` | `sum` |
| `output` | `wire` | `1-bit` | `c_out` |

### 28. ماژول `halfadder` — [`coursework/taklif1/Q1/sources_1/new/halfadder.v`](coursework/taklif1/Q1/sources_1/new/halfadder.v) (`42` خط | SHA-256: `3483ca3f`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `a` |
| `input` | `wire` | `1-bit` | `b` |
| `output` | `wire` | `1-bit` | `sum` |
| `output` | `wire` | `1-bit` | `c_out` |

### 29. ماژول `mux2x1` — [`coursework/taklif1/Q1/sources_1/new/mux2x1.v`](coursework/taklif1/Q1/sources_1/new/mux2x1.v) (`41` خط | SHA-256: `efb6b3da`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `a` |
| `input` | `wire` | `1-bit` | `b` |
| `input` | `wire` | `1-bit` | `s` |
| `output` | `wire` | `1-bit` | `out` |

### 30. ماژول `mux4x1` — [`coursework/taklif1/Q1/sources_1/new/mux4x1.v`](coursework/taklif1/Q1/sources_1/new/mux4x1.v) (`38` خط | SHA-256: `760a2a51`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `I0` |
| `input` | `wire` | `1-bit` | `I1` |
| `input` | `wire` | `1-bit` | `I2` |
| `input` | `wire` | `1-bit` | `I3` |
| `input` | `wire` | `1-bit` | `s1` |
| `input` | `wire` | `1-bit` | `s0` |
| `output` | `wire` | `1-bit` | `out` |

### 31. ماژول `mux4x1_4b` — [`coursework/taklif1/Q1/sources_1/new/mux4x1_4b.v`](coursework/taklif1/Q1/sources_1/new/mux4x1_4b.v) (`36` خط | SHA-256: `f300191d`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `I0` |
| `input` | `wire` | `[3:0]` | `I1` |
| `input` | `wire` | `[3:0]` | `I2` |
| `input` | `wire` | `[3:0]` | `I3` |
| `input` | `wire` | `1-bit` | `s1` |
| `input` | `wire` | `1-bit` | `s0` |
| `output` | `wire` | `[3:0]` | `OUT` |

### 32. ماژول `tb_comp_2bi` — [`coursework/taklif1/Q2/sim_1/new/tb_comp_2bit.v`](coursework/taklif1/Q2/sim_1/new/tb_comp_2bit.v) (`98` خط | SHA-256: `827b3bc3`)

### 33. ماژول `tb_comp_4bit` — [`coursework/taklif1/Q2/sim_1/new/tb_comp_4bit.v`](coursework/taklif1/Q2/sim_1/new/tb_comp_4bit.v) (`55` خط | SHA-256: `764298ad`)

### 34. ماژول `comp_2bit` — [`coursework/taklif1/Q2/sources_1/new/comp_2bit.v`](coursework/taklif1/Q2/sources_1/new/comp_2bit.v) (`35` خط | SHA-256: `8e8e8f29`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[1:0]` | `A` |
| `input` | `wire` | `[1:0]` | `B` |

### 35. ماژول `comp_4bit` — [`coursework/taklif1/Q2/sources_1/new/comp_4bit.v`](coursework/taklif1/Q2/sources_1/new/comp_4bit.v) (`41` خط | SHA-256: `eb32bd4d`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `X` |
| `input` | `wire` | `[3:0]` | `Y` |

### 36. ماژول `tb_sort_4_nums` — [`coursework/taklif1/Q3/sim_1/new/tb_sort_4_nums.v`](coursework/taklif1/Q3/sim_1/new/tb_sort_4_nums.v) (`68` خط | SHA-256: `d1c4c5b8`)

### 37. ماژول `sort_4_nums` — [`coursework/taklif1/Q3/sources_1/new/sort_4_nums.v`](coursework/taklif1/Q3/sources_1/new/sort_4_nums.v) (`52` خط | SHA-256: `5aebeb0c`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `a` |
| `input` | `wire` | `[3:0]` | `b` |
| `input` | `wire` | `[3:0]` | `c` |
| `input` | `wire` | `[3:0]` | `d` |
| `output` | `wire` | `[3:0]` | `out1` |
| `output` | `wire` | `[3:0]` | `out2` |
| `output` | `wire` | `[3:0]` | `out3` |
| `output` | `wire` | `[3:0]` | `out4` |

### 38. ماژول `tb_UpperToLower` — [`coursework/taklif1/Q4/sim_1/new/tb_UpperToLower.v`](coursework/taklif1/Q4/sim_1/new/tb_UpperToLower.v) (`97` خط | SHA-256: `cae35388`)

### 39. ماژول `UpperToLower` — [`coursework/taklif1/Q4/sources_1/new/UpperToLower.v`](coursework/taklif1/Q4/sources_1/new/UpperToLower.v) (`35` خط | SHA-256: `38a6d28d`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[7:0]` | `char_in` |

### 40. ماژول `tb_ClockDivider` — [`coursework/taklif1/Q5/sim_1/new/tb_ClockDivider.v`](coursework/taklif1/Q5/sim_1/new/tb_ClockDivider.v) (`57` خط | SHA-256: `544a8631`)

### 41. ماژول `ClockDivider` — [`coursework/taklif1/Q5/sources_1/new/ClockDivider.v`](coursework/taklif1/Q5/sources_1/new/ClockDivider.v) (`73` خط | SHA-256: `9910b1ad`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk_24M` |
| `input` | `wire` | `1-bit` | `rst` |
| `output` | `reg` | `1-bit` | `clk_12M` |
| `output` | `reg` | `1-bit` | `clk_2_4M` |
| `output` | `reg` | `1-bit` | `clk_9_6K` |

### 42. ماژول `tb_HammingDistance` — [`coursework/taklif1/Q6/sim_1/new/tb_HammingDistance.v`](coursework/taklif1/Q6/sim_1/new/tb_HammingDistance.v) (`119` خط | SHA-256: `492a16d6`)

### 43. ماژول `HammingDistance` — [`coursework/taklif1/Q6/sources_1/new/HammingDistance.v`](coursework/taklif1/Q6/sources_1/new/HammingDistance.v) (`76` خط | SHA-256: `872936b8`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst_n` |
| `input` | `wire` | `1-bit` | `start` |
| `input` | `wire` | `[15:0]` | `Data1` |
| `input` | `wire` | `[15:0]` | `Data2` |
| `output` | `reg` | `1-bit` | `Done` |

### 44. ماژول `design_1_wrapper` — [`lab1/sources_1/bd/design_1/hdl/design_1_wrapper.v`](lab1/sources_1/bd/design_1/hdl/design_1_wrapper.v) (`116` خط | SHA-256: `fef8b0ee`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `inout` | `wire` | `[14:0]` | `DDR_addr` |
| `inout` | `wire` | `[2:0]` | `DDR_ba` |
| `inout` | `wire` | `1-bit` | `DDR_cas_n` |
| `inout` | `wire` | `1-bit` | `DDR_ck_n` |
| `inout` | `wire` | `1-bit` | `DDR_ck_p` |
| `inout` | `wire` | `1-bit` | `DDR_cke` |
| `inout` | `wire` | `1-bit` | `DDR_cs_n` |
| `inout` | `wire` | `[3:0]` | `DDR_dm` |
| `inout` | `wire` | `[31:0]` | `DDR_dq` |
| `inout` | `wire` | `[3:0]` | `DDR_dqs_n` |
| `inout` | `wire` | `[3:0]` | `DDR_dqs_p` |
| `inout` | `wire` | `1-bit` | `DDR_odt` |
| `inout` | `wire` | `1-bit` | `DDR_ras_n` |
| `inout` | `wire` | `1-bit` | `DDR_reset_n` |
| `inout` | `wire` | `1-bit` | `DDR_we_n` |
| `inout` | `wire` | `1-bit` | `FIXED_IO_ddr_vrn` |
| `inout` | `wire` | `1-bit` | `FIXED_IO_ddr_vrp` |
| `inout` | `wire` | `[53:0]` | `FIXED_IO_mio` |
| `inout` | `wire` | `1-bit` | `FIXED_IO_ps_clk` |
| `inout` | `wire` | `1-bit` | `FIXED_IO_ps_porb` |
| `inout` | `wire` | `1-bit` | `FIXED_IO_ps_srstb` |
| `input` | `wire` | `[0:0]` | `Op1_0` |
| `input` | `wire` | `[0:0]` | `Op1_1` |
| `output` | `wire` | `[0:0]` | `Res_0` |
| `output` | `wire` | `[0:0]` | `gpio_rtl_0_tri_o` |

### 45. ماژول `design_1_auto_pc_0` — [`lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv) (`261` خط | SHA-256: `ed3d2ec7`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `bit_as_bool aclk` |
| `input` | `wire` | `1-bit` | `bit_as_bool aresetn` |
| `input` | `wire` | `1-bit` | `bit_as_bool s_axi_awvalid` |
| `output` | `wire` | `1-bit` | `bit_as_bool s_axi_awready` |
| `input` | `wire` | `1-bit` | `bit_as_bool s_axi_wlast` |
| `input` | `wire` | `1-bit` | `bit_as_bool s_axi_wvalid` |
| `output` | `wire` | `1-bit` | `bit_as_bool s_axi_wready` |
| `output` | `wire` | `1-bit` | `bit_as_bool s_axi_bvalid` |
| `input` | `wire` | `1-bit` | `bit_as_bool s_axi_bready` |
| `input` | `wire` | `1-bit` | `bit_as_bool s_axi_arvalid` |
| `output` | `wire` | `1-bit` | `bit_as_bool s_axi_arready` |
| `output` | `wire` | `1-bit` | `bit_as_bool s_axi_rlast` |
| `output` | `wire` | `1-bit` | `bit_as_bool s_axi_rvalid` |
| `input` | `wire` | `1-bit` | `bit_as_bool s_axi_rready` |
| `output` | `wire` | `1-bit` | `bit_as_bool m_axi_awvalid` |
| `input` | `wire` | `1-bit` | `bit_as_bool m_axi_awready` |
| `output` | `wire` | `1-bit` | `bit_as_bool m_axi_wvalid` |
| `input` | `wire` | `1-bit` | `bit_as_bool m_axi_wready` |
| `input` | `wire` | `1-bit` | `bit_as_bool m_axi_bvalid` |
| `output` | `wire` | `1-bit` | `bit_as_bool m_axi_bready` |
| `output` | `wire` | `1-bit` | `bit_as_bool m_axi_arvalid` |
| `input` | `wire` | `1-bit` | `bit_as_bool m_axi_arready` |
| `input` | `wire` | `1-bit` | `bit_as_bool m_axi_rvalid` |
| `output` | `wire` | `1-bit` | `bit_as_bool m_axi_rready` |

### 46. ماژول `design_1_auto_pc_0` — [`lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv) (`261` خط | SHA-256: `ed3d2ec7`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `bit aclk` |
| `input` | `wire` | `1-bit` | `bit aresetn` |
| `input` | `wire` | `1-bit` | `bit s_axi_awvalid` |
| `output` | `wire` | `1-bit` | `s_axi_awready` |
| `input` | `wire` | `1-bit` | `bit s_axi_wlast` |
| `input` | `wire` | `1-bit` | `bit s_axi_wvalid` |
| `output` | `wire` | `1-bit` | `s_axi_wready` |
| `output` | `wire` | `[11 : 0]` | `s_axi_bid` |
| `output` | `wire` | `[1 : 0]` | `s_axi_bresp` |
| `output` | `wire` | `1-bit` | `s_axi_bvalid` |
| `input` | `wire` | `1-bit` | `bit s_axi_bready` |
| `input` | `wire` | `1-bit` | `bit s_axi_arvalid` |
| `output` | `wire` | `1-bit` | `s_axi_arready` |
| `output` | `wire` | `[11 : 0]` | `s_axi_rid` |
| `output` | `wire` | `[31 : 0]` | `s_axi_rdata` |
| `output` | `wire` | `[1 : 0]` | `s_axi_rresp` |
| `output` | `wire` | `1-bit` | `s_axi_rlast` |
| `output` | `wire` | `1-bit` | `s_axi_rvalid` |
| `input` | `wire` | `1-bit` | `bit s_axi_rready` |
| `output` | `wire` | `[31 : 0]` | `m_axi_awaddr` |
| `output` | `wire` | `[2 : 0]` | `m_axi_awprot` |
| `output` | `wire` | `1-bit` | `m_axi_awvalid` |
| `input` | `wire` | `1-bit` | `bit m_axi_awready` |
| `output` | `wire` | `[31 : 0]` | `m_axi_wdata` |
| `output` | `wire` | `[3 : 0]` | `m_axi_wstrb` |
| `output` | `wire` | `1-bit` | `m_axi_wvalid` |
| `input` | `wire` | `1-bit` | `bit m_axi_wready` |
| `input` | `wire` | `1-bit` | `bit m_axi_bvalid` |

### 47. ماژول `design_1_auto_pc_0` — [`lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv) (`261` خط | SHA-256: `ed3d2ec7`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `bit aclk` |
| `input` | `wire` | `1-bit` | `bit aresetn` |
| `input` | `wire` | `1-bit` | `bit s_axi_awvalid` |
| `output` | `wire` | `1-bit` | `s_axi_awready` |
| `input` | `wire` | `1-bit` | `bit s_axi_wlast` |
| `input` | `wire` | `1-bit` | `bit s_axi_wvalid` |
| `output` | `wire` | `1-bit` | `s_axi_wready` |
| `output` | `wire` | `[11 : 0]` | `s_axi_bid` |
| `output` | `wire` | `[1 : 0]` | `s_axi_bresp` |
| `output` | `wire` | `1-bit` | `s_axi_bvalid` |
| `input` | `wire` | `1-bit` | `bit s_axi_bready` |
| `input` | `wire` | `1-bit` | `bit s_axi_arvalid` |
| `output` | `wire` | `1-bit` | `s_axi_arready` |
| `output` | `wire` | `[11 : 0]` | `s_axi_rid` |
| `output` | `wire` | `[31 : 0]` | `s_axi_rdata` |
| `output` | `wire` | `[1 : 0]` | `s_axi_rresp` |
| `output` | `wire` | `1-bit` | `s_axi_rlast` |
| `output` | `wire` | `1-bit` | `s_axi_rvalid` |
| `input` | `wire` | `1-bit` | `bit s_axi_rready` |
| `output` | `wire` | `[31 : 0]` | `m_axi_awaddr` |
| `output` | `wire` | `[2 : 0]` | `m_axi_awprot` |
| `output` | `wire` | `1-bit` | `m_axi_awvalid` |
| `input` | `wire` | `1-bit` | `bit m_axi_awready` |
| `output` | `wire` | `[31 : 0]` | `m_axi_wdata` |
| `output` | `wire` | `[3 : 0]` | `m_axi_wstrb` |
| `output` | `wire` | `1-bit` | `m_axi_wvalid` |
| `input` | `wire` | `1-bit` | `bit m_axi_wready` |
| `input` | `wire` | `1-bit` | `bit m_axi_bvalid` |

### 48. ماژول `design_1_processing_system7_0_0` — [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv) (`270` خط | SHA-256: `0e5cdc7e`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `output` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_ARVALID` |
| `output` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_AWVALID` |
| `output` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_BREADY` |
| `output` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_RREADY` |
| `output` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_WLAST` |
| `output` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_WVALID` |
| `input` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_ACLK` |
| `input` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_ARREADY` |
| `input` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_AWREADY` |
| `input` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_BVALID` |
| `input` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_RLAST` |
| `input` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_RVALID` |
| `input` | `wire` | `1-bit` | `bit_as_bool M_AXI_GP0_WREADY` |
| `output` | `wire` | `1-bit` | `bit_as_bool FCLK_CLK0` |
| `output` | `wire` | `1-bit` | `bit_as_bool FCLK_RESET0_N` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_CAS_n` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_CKE` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_Clk_n` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_Clk` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_CS_n` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_DRSTB` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_ODT` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_RAS_n` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_WEB` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_VRN` |
| `output` | `wire` | `1-bit` | `bit_as_bool DDR_VRP` |
| `output` | `wire` | `1-bit` | `bit_as_bool PS_SRSTB` |
| `output` | `wire` | `1-bit` | `bit_as_bool PS_CLK` |

### 49. ماژول `design_1_processing_system7_0_0` — [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv) (`270` خط | SHA-256: `0e5cdc7e`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_ARVALID` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_AWVALID` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_BREADY` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_RREADY` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_WLAST` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_WVALID` |
| `output` | `wire` | `[11 : 0]` | `M_AXI_GP0_ARID` |
| `output` | `wire` | `[11 : 0]` | `M_AXI_GP0_AWID` |
| `output` | `wire` | `[11 : 0]` | `M_AXI_GP0_WID` |
| `output` | `wire` | `[1 : 0]` | `M_AXI_GP0_ARBURST` |
| `output` | `wire` | `[1 : 0]` | `M_AXI_GP0_ARLOCK` |
| `output` | `wire` | `[2 : 0]` | `M_AXI_GP0_ARSIZE` |
| `output` | `wire` | `[1 : 0]` | `M_AXI_GP0_AWBURST` |
| `output` | `wire` | `[1 : 0]` | `M_AXI_GP0_AWLOCK` |
| `output` | `wire` | `[2 : 0]` | `M_AXI_GP0_AWSIZE` |
| `output` | `wire` | `[2 : 0]` | `M_AXI_GP0_ARPROT` |
| `output` | `wire` | `[2 : 0]` | `M_AXI_GP0_AWPROT` |
| `output` | `wire` | `[31 : 0]` | `M_AXI_GP0_ARADDR` |
| `output` | `wire` | `[31 : 0]` | `M_AXI_GP0_AWADDR` |
| `output` | `wire` | `[31 : 0]` | `M_AXI_GP0_WDATA` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_ARCACHE` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_ARLEN` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_ARQOS` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_AWCACHE` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_AWLEN` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_AWQOS` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_WSTRB` |
| `input` | `wire` | `1-bit` | `bit M_AXI_GP0_ACLK` |

### 50. ماژول `design_1_processing_system7_0_0` — [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv) (`270` خط | SHA-256: `0e5cdc7e`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_ARVALID` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_AWVALID` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_BREADY` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_RREADY` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_WLAST` |
| `output` | `wire` | `1-bit` | `M_AXI_GP0_WVALID` |
| `output` | `wire` | `[11 : 0]` | `M_AXI_GP0_ARID` |
| `output` | `wire` | `[11 : 0]` | `M_AXI_GP0_AWID` |
| `output` | `wire` | `[11 : 0]` | `M_AXI_GP0_WID` |
| `output` | `wire` | `[1 : 0]` | `M_AXI_GP0_ARBURST` |
| `output` | `wire` | `[1 : 0]` | `M_AXI_GP0_ARLOCK` |
| `output` | `wire` | `[2 : 0]` | `M_AXI_GP0_ARSIZE` |
| `output` | `wire` | `[1 : 0]` | `M_AXI_GP0_AWBURST` |
| `output` | `wire` | `[1 : 0]` | `M_AXI_GP0_AWLOCK` |
| `output` | `wire` | `[2 : 0]` | `M_AXI_GP0_AWSIZE` |
| `output` | `wire` | `[2 : 0]` | `M_AXI_GP0_ARPROT` |
| `output` | `wire` | `[2 : 0]` | `M_AXI_GP0_AWPROT` |
| `output` | `wire` | `[31 : 0]` | `M_AXI_GP0_ARADDR` |
| `output` | `wire` | `[31 : 0]` | `M_AXI_GP0_AWADDR` |
| `output` | `wire` | `[31 : 0]` | `M_AXI_GP0_WDATA` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_ARCACHE` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_ARLEN` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_ARQOS` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_AWCACHE` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_AWLEN` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_AWQOS` |
| `output` | `wire` | `[3 : 0]` | `M_AXI_GP0_WSTRB` |
| `input` | `wire` | `1-bit` | `bit M_AXI_GP0_ACLK` |

---

## فهرست کامل فایل‌ها

| # | مسیر فایل | نوع | حجم | SHA-256 |
| :---: | --- | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | `0.5 KB` | `bad346e4` |
| 2 | [`coursework/hw2/Q1/prj1/prj1.srcs/sim_1/new/tb_shift_register.v`](coursework/hw2/Q1/prj1/prj1.srcs/sim_1/new/tb_shift_register.v) | `.v` | `1.8 KB` | `412fc26f` |
| 3 | [`coursework/hw2/Q1/prj1/prj1.srcs/sources_1/new/shift_register16.v`](coursework/hw2/Q1/prj1/prj1.srcs/sources_1/new/shift_register16.v) | `.v` | `1.3 KB` | `2ab2c340` |
| 4 | [`coursework/hw2/Q2/project_1/project_1.srcs/sim_1/new/tb_stats_calculator.v`](coursework/hw2/Q2/project_1/project_1.srcs/sim_1/new/tb_stats_calculator.v) | `.v` | `1.3 KB` | `2f03d133` |
| 5 | [`coursework/hw2/Q2/project_1/project_1.srcs/sources_1/new/stats_calculator.v`](coursework/hw2/Q2/project_1/project_1.srcs/sources_1/new/stats_calculator.v) | `.v` | `1.8 KB` | `ac8499a6` |
| 6 | [`coursework/hw2/Q3/max_min_avg_project/data.coe`](coursework/hw2/Q3/max_min_avg_project/data.coe) | `.coe` | `1.2 KB` | `4f5e1ee9` |
| 7 | [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sim_1/new/tb_top_max_min.v`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sim_1/new/tb_top_max_min.v) | `.v` | `1.2 KB` | `a23d8a7e` |
| 8 | [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/ip/data_memory/doc/blk_mem_gen_v8_4_changelog.txt`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/ip/data_memory/doc/blk_mem_gen_v8_4_changelog.txt) | `.txt` | `7.5 KB` | `dc4e6046` |
| 9 | [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/new/top_max_min.v`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/new/top_max_min.v) | `.v` | `1.8 KB` | `344124c3` |
| 10 | [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sim_1/new/tb_stack_controler.v`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sim_1/new/tb_stack_controler.v) | `.v` | `3.0 KB` | `4faee974` |
| 11 | [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/ip/stack_ram/doc/blk_mem_gen_v8_4_changelog.txt`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/ip/stack_ram/doc/blk_mem_gen_v8_4_changelog.txt) | `.txt` | `7.5 KB` | `dc4e6046` |
| 12 | [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/new/stack_controller.v`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/new/stack_controller.v) | `.v` | `2.8 KB` | `c16ddaff` |
| 13 | [`coursework/hw2/Q4/stack_ram_ex/imports/addr_gen.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/addr_gen.vhd) | `.vhd` | `4.4 KB` | `c42ec3bd` |
| 14 | [`coursework/hw2/Q4/stack_ram_ex/imports/bmg_stim_gen.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/bmg_stim_gen.vhd) | `.vhd` | `15.5 KB` | `76055132` |
| 15 | [`coursework/hw2/Q4/stack_ram_ex/imports/bmg_tb_pkg.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/bmg_tb_pkg.vhd) | `.vhd` | `5.9 KB` | `e68c0de9` |
| 16 | [`coursework/hw2/Q4/stack_ram_ex/imports/checker.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/checker.vhd) | `.vhd` | `6.2 KB` | `1aaddfa2` |
| 17 | [`coursework/hw2/Q4/stack_ram_ex/imports/data_gen.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/data_gen.vhd) | `.vhd` | `5.3 KB` | `da9526a8` |
| 18 | [`coursework/hw2/Q4/stack_ram_ex/imports/random.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/random.vhd) | `.vhd` | `4.1 KB` | `d9b0f031` |
| 19 | [`coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.vhd) | `.vhd` | `10.7 KB` | `262350f1` |
| 20 | [`coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.xdc`](coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.xdc) | `.xdc` | `2.7 KB` | `015fe2eb` |
| 21 | [`coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_tb.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_tb.vhd) | `.vhd` | `4.6 KB` | `559ad85f` |
| 22 | [`coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_wrapper.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_wrapper.vhd) | `.vhd` | `5.0 KB` | `c1affcea` |
| 23 | [`coursework/hw2/Q4/stack_ram_ex/stack_ram_ex.srcs/sources_1/ip/stack_ram/doc/blk_mem_gen_v8_4_changelog.txt`](coursework/hw2/Q4/stack_ram_ex/stack_ram_ex.srcs/sources_1/ip/stack_ram/doc/blk_mem_gen_v8_4_changelog.txt) | `.txt` | `7.5 KB` | `dc4e6046` |
| 24 | [`coursework/hw2/report.pdf`](coursework/hw2/report.pdf) | `.pdf` | `187.6 KB` | `316384ac` |
| 25 | [`coursework/hw3/HW3FPGAReport.pdf`](coursework/hw3/HW3FPGAReport.pdf) | `.pdf` | `121.8 KB` | `af579ead` |
| 26 | [`coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_fsm.v`](coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_fsm.v) | `.v` | `1.7 KB` | `b9464d42` |
| 27 | [`coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_top_module.v`](coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_top_module.v) | `.v` | `1.8 KB` | `6e1a5dcd` |
| 28 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk.xdc`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk.xdc) | `.xdc` | `2.6 KB` | `1e0b0097` |
| 29 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk_board.xdc`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk_board.xdc) | `.xdc` | `0.1 KB` | `7ad209b6` |
| 30 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/doc/clk_wiz_v6_0_changelog.txt`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/doc/clk_wiz_v6_0_changelog.txt) | `.txt` | `8.3 KB` | `ffeae0f1` |
| 31 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/multi_sequence_detector.v`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/multi_sequence_detector.v) | `.v` | `3.2 KB` | `769d3bc6` |
| 32 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/top_module.v`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/top_module.v) | `.v` | `1.1 KB` | `696c84ba` |
| 33 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sim_1/new/tb_top_system.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sim_1/new/tb_top_system.v) | `.v` | `2.1 KB` | `4e8f2796` |
| 34 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc) | `.xdc` | `2.7 KB` | `d111a348` |
| 35 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0_board.xdc`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0_board.xdc) | `.xdc` | `0.1 KB` | `7ad209b6` |
| 36 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/doc/clk_wiz_v6_0_changelog.txt`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/doc/clk_wiz_v6_0_changelog.txt) | `.txt` | `8.3 KB` | `ffeae0f1` |
| 37 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/doc/fifo_generator_v13_2_changelog.txt`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/doc/fifo_generator_v13_2_changelog.txt) | `.txt` | `11.5 KB` | `740480de` |
| 38 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/fifo_generator_0.xdc`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/fifo_generator_0.xdc) | `.xdc` | `2.6 KB` | `994e4d88` |
| 39 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/fifo_generator_0_clocks.xdc`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/fifo_generator_0_clocks.xdc) | `.xdc` | `4.5 KB` | `2bf7568b` |
| 40 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/moving_average.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/moving_average.v) | `.v` | `1.2 KB` | `00fd4732` |
| 41 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/top_system.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/top_system.v) | `.v` | `1.7 KB` | `7d67a9a5` |
| 42 | [`coursework/hw3/Q3/prg/prg.srcs/sim_1/new/tb_vending_machine.v`](coursework/hw3/Q3/prg/prg.srcs/sim_1/new/tb_vending_machine.v) | `.v` | `2.2 KB` | `bff0ffa9` |
| 43 | [`coursework/hw3/Q3/prg/prg.srcs/sources_1/new/vending_machine.v`](coursework/hw3/Q3/prg/prg.srcs/sources_1/new/vending_machine.v) | `.v` | `2.0 KB` | `225a811d` |
| 44 | [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_control_unit.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_control_unit.v) | `.v` | `2.4 KB` | `76032d78` |
| 45 | [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_datapath.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_datapath.v) | `.v` | `2.5 KB` | `643f1b74` |
| 46 | [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_top.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_top.v) | `.v` | `3.7 KB` | `8762ae89` |
| 47 | [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_control_unit.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_control_unit.v) | `.v` | `3.5 KB` | `d4baff48` |
| 48 | [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_datapath.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_datapath.v) | `.v` | `2.4 KB` | `e863a680` |
| 49 | [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_top.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_top.v) | `.v` | `2.3 KB` | `d2900cc0` |
| 50 | [`coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc`](coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc) | `.xdc` | `2.7 KB` | `74ea2e94` |
| 51 | [`coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0_board.xdc`](coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0_board.xdc) | `.xdc` | `0.1 KB` | `7ad209b6` |
| 52 | [`coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/doc/clk_wiz_v6_0_changelog.txt`](coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/doc/clk_wiz_v6_0_changelog.txt) | `.txt` | `8.3 KB` | `ffeae0f1` |
| 53 | [`coursework/taklif1/Q1/sim_1/new/alu_tb.v`](coursework/taklif1/Q1/sim_1/new/alu_tb.v) | `.v` | `2.3 KB` | `0177a200` |
| 54 | [`coursework/taklif1/Q1/sources_1/new/alu.v`](coursework/taklif1/Q1/sources_1/new/alu.v) | `.v` | `1.5 KB` | `73e893c2` |
| 55 | [`coursework/taklif1/Q1/sources_1/new/fulladder.v`](coursework/taklif1/Q1/sources_1/new/fulladder.v) | `.v` | `0.8 KB` | `efc828f0` |
| 56 | [`coursework/taklif1/Q1/sources_1/new/fulladder4.v`](coursework/taklif1/Q1/sources_1/new/fulladder4.v) | `.v` | `0.9 KB` | `a039837c` |
| 57 | [`coursework/taklif1/Q1/sources_1/new/halfadder.v`](coursework/taklif1/Q1/sources_1/new/halfadder.v) | `.v` | `0.8 KB` | `3483ca3f` |
| 58 | [`coursework/taklif1/Q1/sources_1/new/mux2x1.v`](coursework/taklif1/Q1/sources_1/new/mux2x1.v) | `.v` | `0.8 KB` | `efb6b3da` |
| 59 | [`coursework/taklif1/Q1/sources_1/new/mux4x1.v`](coursework/taklif1/Q1/sources_1/new/mux4x1.v) | `.v` | `0.7 KB` | `760a2a51` |
| 60 | [`coursework/taklif1/Q1/sources_1/new/mux4x1_4b.v`](coursework/taklif1/Q1/sources_1/new/mux4x1_4b.v) | `.v` | `0.9 KB` | `f300191d` |
| 61 | [`coursework/taklif1/Q2/sim_1/new/tb_comp_2bit.v`](coursework/taklif1/Q2/sim_1/new/tb_comp_2bit.v) | `.v` | `3.0 KB` | `827b3bc3` |
| 62 | [`coursework/taklif1/Q2/sim_1/new/tb_comp_4bit.v`](coursework/taklif1/Q2/sim_1/new/tb_comp_4bit.v) | `.v` | `1.2 KB` | `764298ad` |
| 63 | [`coursework/taklif1/Q2/sources_1/new/comp_2bit.v`](coursework/taklif1/Q2/sources_1/new/comp_2bit.v) | `.v` | `0.7 KB` | `8e8e8f29` |
| 64 | [`coursework/taklif1/Q2/sources_1/new/comp_4bit.v`](coursework/taklif1/Q2/sources_1/new/comp_4bit.v) | `.v` | `0.9 KB` | `eb32bd4d` |
| 65 | [`coursework/taklif1/Q3/sim_1/new/tb_sort_4_nums.v`](coursework/taklif1/Q3/sim_1/new/tb_sort_4_nums.v) | `.v` | `2.0 KB` | `d1c4c5b8` |
| 66 | [`coursework/taklif1/Q3/sources_1/new/sort_4_nums.v`](coursework/taklif1/Q3/sources_1/new/sort_4_nums.v) | `.v` | `1.3 KB` | `5aebeb0c` |
| 67 | [`coursework/taklif1/Q4/sim_1/new/tb_UpperToLower.v`](coursework/taklif1/Q4/sim_1/new/tb_UpperToLower.v) | `.v` | `3.0 KB` | `cae35388` |
| 68 | [`coursework/taklif1/Q4/sources_1/new/UpperToLower.v`](coursework/taklif1/Q4/sources_1/new/UpperToLower.v) | `.v` | `0.6 KB` | `38a6d28d` |
| 69 | [`coursework/taklif1/Q5/sim_1/new/tb_ClockDivider.v`](coursework/taklif1/Q5/sim_1/new/tb_ClockDivider.v) | `.v` | `1.1 KB` | `544a8631` |
| 70 | [`coursework/taklif1/Q5/sources_1/new/ClockDivider.v`](coursework/taklif1/Q5/sources_1/new/ClockDivider.v) | `.v` | `1.5 KB` | `9910b1ad` |
| 71 | [`coursework/taklif1/Q6/sim_1/new/tb_HammingDistance.v`](coursework/taklif1/Q6/sim_1/new/tb_HammingDistance.v) | `.v` | `2.5 KB` | `492a16d6` |
| 72 | [`coursework/taklif1/Q6/sources_1/new/HammingDistance.v`](coursework/taklif1/Q6/sources_1/new/HammingDistance.v) | `.v` | `1.9 KB` | `872936b8` |
| 73 | [`coursework/taklif1/Report.pdf`](coursework/taklif1/Report.pdf) | `.pdf` | `349.6 KB` | `b8be328d` |
| 74 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | `3.3 KB` | `90d301f1` |
| 75 | [`lab1/constrs_1/new/CONDITIONS.xdc`](lab1/constrs_1/new/CONDITIONS.xdc) | `.xdc` | `0.5 KB` | `5f18e6f7` |
| 76 | [`lab1/sources_1/bd/design_1/design_1.bd`](lab1/sources_1/bd/design_1/design_1.bd) | `.bd` | `19.3 KB` | `2f041628` |
| 77 | [`lab1/sources_1/bd/design_1/hdl/design_1_wrapper.v`](lab1/sources_1/bd/design_1/hdl/design_1_wrapper.v) | `.v` | `2.8 KB` | `fef8b0ee` |
| 78 | [`lab1/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl`](lab1/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl) | `.tcl` | `16.8 KB` | `f4a1773e` |
| 79 | [`lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv) | `.sv` | `10.0 KB` | `ed3d2ec7` |
| 80 | [`lab1/sources_1/bd/design_1/ip/design_1_axi_gpio_0_0/design_1_axi_gpio_0_0.xdc`](lab1/sources_1/bd/design_1/ip/design_1_axi_gpio_0_0/design_1_axi_gpio_0_0.xdc) | `.xdc` | `2.1 KB` | `5e9e5e5d` |
| 81 | [`lab1/sources_1/bd/design_1/ip/design_1_axi_gpio_0_0/design_1_axi_gpio_0_0_board.xdc`](lab1/sources_1/bd/design_1/ip/design_1_axi_gpio_0_0/design_1_axi_gpio_0_0_board.xdc) | `.xdc` | `0.1 KB` | `7ad209b6` |
| 82 | [`lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc`](lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc) | `.xdc` | `21.8 KB` | `9444516b` |
| 83 | [`lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc`](lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc) | `.xdc` | `7.4 KB` | `2fb4f5ac` |
| 84 | [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0.xdc`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0.xdc) | `.xdc` | `18.7 KB` | `d725443b` |
| 85 | [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/ps7_init.tcl`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/ps7_init.tcl) | `.tcl` | `26.0 KB` | `c693f68d` |
| 86 | [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.sv) | `.sv` | `36.9 KB` | `50cef778` |
| 87 | [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv) | `.sv` | `10.8 KB` | `0e5cdc7e` |
| 88 | [`lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0.xdc`](lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0.xdc) | `.xdc` | `2.2 KB` | `39846179` |
| 89 | [`lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0_board.xdc`](lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0_board.xdc) | `.xdc` | `0.1 KB` | `7ad209b6` |
| 90 | [`lab1/sources_1/bd/design_1/sim/design_1.v`](lab1/sources_1/bd/design_1/sim/design_1.v) | `.v` | `40.9 KB` | `076e8632` |
| 91 | [`lab1/sources_1/bd/design_1/synth/design_1.v`](lab1/sources_1/bd/design_1/synth/design_1.v) | `.v` | `40.9 KB` | `076e8632` |
| 92 | [`LICENSE`](LICENSE) | `—` | `1.1 KB` | `866df8cf` |

---

## راهنمای اجرا و عیب‌یابی

- فایل‌های RTL و تست‌بنچ‌ها را در یک پروژه Vivado هدف قرار داده و `Behavioral Simulation` یا `Synthesis → Implementation → Bitstream` را اجرا کنید.
- هشدار `ZPS7-1` در طراحی‌های تمام-PL روی Zynq-7000 طبیعی است و مانع پروگرم کردن از طریق JTAG نیست.
- تمام پوشه‌های بیلد سنگین Vivado و `ipshared/` توسط `.gitignore` حذف شده‌اند.

---

<div align="center"><strong>محمدصادق قاسمی</strong> — دانشگاه صنعتی اصفهان | گیت‌هاب: <a href="https://github.com/mohammas3983">@mohammas3983</a> | لایسنس MIT</div>
</div>