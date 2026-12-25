<div dir="rtl">

<div align="center">
  <img src="docs/banner.svg" alt="بنر مجموعه تمرین‌های Verilog و FPGA" width="100%" />

  <br/><br/>

  [![Designs](https://img.shields.io/badge/Designs-14%20Complete%20Modules-22D3EE?style=for-the-badge)](#فهرست-کامل-تمرین‌ها)
  [![Testbenches](https://img.shields.io/badge/Testbenches-18%2B%20Verified-34D399?style=for-the-badge)](#گزارش‌های-pdf)
  [![License](https://img.shields.io/badge/License-MIT-6366F1?style=for-the-badge)](LICENSE)

  <p><strong>فارسی</strong> | <a href="README.md">English Documentation</a></p>
</div>

---

## معرفی جامع

این مخزن مجموعهٔ کامل **۱۴ طراحی سخت‌افزاری مستقل با Verilog و VHDL**، بیش از **۱۸ تست‌بنچ شبیه‌سازی**، ادغام هسته‌های **Block RAM / FIFO / Clocking Wizard** و **۳ گزارش رسمی PDF** از درس و آزمایشگاه FPGA **دانشگاه صنعتی اصفهان** است.

---

## فهرست کامل تمرین‌ها

### سری اول (`taklif1` — مدارهای ترکیبی و ترتیبی)
| سؤال | طراحی | توضیحات فنی و ماژول‌ها | تست‌بنچ |
| :---: | --- | --- | --- |
| **Q1** | **ALU سلسله‌مراتبی ۴بیتی** | ساخته‌شده از `halfadder` → `fulladder` → `fulladder4` و `mux2x1` → `mux4x1` → `mux4x1_4b` | `alu_tb.v` |
| **Q2** | **مقایسه‌گر ۲ و ۴بیتی** | خروجی‌های `gt`، `eq` و `lt` به‌صورت سلسله‌مراتبی | `tb_comp_2bit.v`، `tb_comp_4bit.v` |
| **Q3** | **شبکه مرتب‌ساز ۴ عدد** | مرتب‌سازی ترکیبی ۴ ورودی ۴بیتی | `tb_sort_4_nums.v` |
| **Q4** | **تبدیل حروف بزرگ به کوچک ASCII** | تشخیص بازه و افزودن آفست `+32` | `tb_UpperToLower.v` |
| **Q5** | **مقسم کلاک سه‌خروجی** | تبدیل `24 MHz` به `12 MHz`، `2.4 MHz` و `9.6 kHz` | `tb_ClockDivider.v` |
| **Q6** | **محاسبه‌گر فاصله همینگ ۱۶بیتی** | پیاده‌سازی ترتیبی با دست‌دهی `start/Done` | `tb_HammingDistance.v` |

### سری دوم (`hw2` — مسیر داده، آمار و Block RAM)
| سؤال | طراحی | توضیحات فنی | تست‌بنچ |
| :---: | --- | --- | --- |
| **Q1** | **شیفت‌رجیستر ۱۶مرحله‌ای ۸بیتی** | پایپ‌لاین همگام با کلاک (`shift_register16.v`) | `tb_shift_register.v` |
| **Q2** | **محاسبه‌گر میانگین و واریانس** | خروجی `average[7:0]` و `variance[13:0]` (`stats_calculator.v`) | `tb_stats_calculator.v` |
| **Q3** | **استخراج Max / Min / Sum از BRAM** | خواندن از `data.coe` و اعلام پایان با `done` (`top_max_min.v`) | `tb_top_max_min.v` |
| **Q4** | **کنترل‌گر پشته (Stack) روی Block RAM** | دستورات `NOP/PUSH/POP` با فلگ‌های `full/empty/ok` + مجموعه VHDL (`stack_ram_ex`) | `tb_stack_controler.v` + `stack_ram_tb.vhd` |

### سری سوم (`hw3` — FSM، FIFO و تفکیک Control/Datapath)
| سؤال | طراحی | توضیحات فنی | تست‌بنچ |
| :---: | --- | --- | --- |
| **Q1** | **تشخیص‌دهنده هم‌زمان ۳ الگو** | تشخیص هم‌پوشان `11`، `111` و `10101` با `dcm_clk` | `tb_fsm.v`، `tb_top_module.v` |
| **Q2** | **میانگین متحرک مبتنی بر FIFO** | استفاده از `fifo_generator_0` و `clk_wiz_0` | `tb_top_system.v` |
| **Q3** | **ماشین فروش خودکار (Vending Machine)** | FSM پنج‌حالته (`S0..S20`) برای سکه‌های ۵ و ۱۰ با خروجی `dispense/change` | `tb_vending_machine.v` |
| **Q4** | **سیستم کامل آسانسور (Control + Datapath)** | جداسازی تمیز واحد کنترل و مسیر داده با رهگیری درخواست بین‌راهی و تایمر درب | ۳ تست‌بنچ مجزا |

### آزمایش اول (`lab1`)
- راه‌اندازی اولیه PS–PL روی Zynq-7000 (`CONDITIONS.xdc` و `design_1_wrapper.v`).

---

## گزارش‌های PDF

- [`coursework/taklif1/Report.pdf`](coursework/taklif1/Report.pdf)
- [`coursework/hw2/report.pdf`](coursework/hw2/report.pdf)
- [`coursework/hw3/HW3FPGAReport.pdf`](coursework/hw3/HW3FPGAReport.pdf)

---

<div align="center">
  <strong>محمدصادق قاسمی</strong> — دانشگاه صنعتی اصفهان | گیت‌هاب: <a href="https://github.com/mohammas3983">@mohammas3983</a>
</div>

</div>
