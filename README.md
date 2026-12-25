<div align="center">
  <img src="docs/banner.svg" alt="Verilog & Vivado FPGA Coursework Suite (14 Complete Designs)" width="100%" />

  <br/><br/>

  <a href="https://github.com/mohammas3983/Verilog-FPGA-Coursework"><img alt="Repo" src="https://img.shields.io/badge/Repository-Verilog--FPGA--Coursework-0ea5e9?style=for-the-badge" /></a>
  <a href="#complete-file-by-file-inventory"><img alt="Files" src="https://img.shields.io/badge/Tracked%20Files-92-34d399?style=for-the-badge" /></a>
  <a href="#exhaustive-module--interface-reference"><img alt="HDL" src="https://img.shields.io/badge/HDL%20Sources-58-a78bfa?style=for-the-badge" /></a>
  <a href="#constraints--xdc-reference"><img alt="Constraints" src="https://img.shields.io/badge/XDC%20Files-17-f59e0b?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>

  <p><strong>English</strong> | <a href="README.fa.md">نسخه فارسی (مستندات کامل)</a></p>
  
</div>

---

## Table of Contents

1. [Executive Engineering Summary](#executive-engineering-summary)
2. [Visual Gallery & Architecture Diagrams](#visual-gallery--architecture-diagrams)
3. [Repository Metrics & Composition](#repository-metrics--composition)
4. [Exhaustive Module & Interface Reference](#exhaustive-module--interface-reference)
5. [Constraints & XDC Reference](#constraints--xdc-reference)
6. [Memory / Filter Coefficient Analysis (`.coe` / `.mem`)](#memory--filter-coefficient-analysis-coe--mem)
7. [Scripts, Automation & Reports](#scripts-automation--reports)
8. [Complete File-by-File Inventory (with SHA-256)](#complete-file-by-file-inventory-with-sha-256)
9. [Simulation, Synthesis & Hardware Bring-Up Playbook](#simulation-synthesis--hardware-bring-up-playbook)
10. [Engineering Best Practices & Verification Checklist](#engineering-best-practices--verification-checklist)
11. [Troubleshooting Guide](#troubleshooting-guide)
12. [Author & License](#author--license)

---

## Executive Engineering Summary

Comprehensive Isfahan University of Technology FPGA coursework spanning combinational building blocks (`taklif1`: ALU, Comparators, Sorting Network, ASCII converter, Clock Divider, Hamming Distance), Block RAM datapaths (`hw2`: Shift Register, Streaming Mean/Variance, Max/Min/Sum, LIFO Stack), and FSM/FIFO/Control-Datapath architectures (`hw3`: Multi-Sequence Detector, FIFO Moving Average, Vending Machine, Elevator Controller + Datapath), plus Lab 1 and 3 full PDF reports.

Every module table, port width, constraint line, memory statistic, and SHA-256 digest in this README was **automatically extracted directly from the checked-in source files** so that documentation always matches the actual hardware implementation 1:1.

---

## Visual Gallery & Architecture Diagrams

---

## Repository Metrics & Composition

| Category | Count | Notes |
| --- | :---: | --- |
| **Total Tracked Source/Doc Files** | `92` | Excludes `.git/`, `.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/` |
| **Verilog / SystemVerilog Files** | `49` | `.v` / `.sv` RTL & testbench sources |
| **VHDL Files** | `9` | `.vhd` / `.vhdl` reference/IP sources |
| **XDC Constraint Files** | `17` | Clock, pinout, and I/O standard rules |
| **Memory / Coefficient Files** | `1` | `.coe` / `.mem` initialization vectors |
| **Python / TCL / MATLAB Scripts** | `2` | Asset builders, Vivado automation & prototypes |
| **PDF Reports** | `3` | Official lab & project documentation |
| **Total Code Lines (HDL + Scripts)** | `10,075` | Non-binary text lines |
| **Total Clean Repository Size** | `1138.0 KB` | Fast clone & GitHub browsing |

---

## Exhaustive Module & Interface Reference

### 1. Module `tb_shift_register` — [`coursework/hw2/Q1/prj1/prj1.srcs/sim_1/new/tb_shift_register.v`](coursework/hw2/Q1/prj1/prj1.srcs/sim_1/new/tb_shift_register.v)
- **Source Lines:** `88` | **SHA-256:** `412fc26f`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_shift_register(

    );
    
    
    reg clk;
    reg [7:0] data_in;
    wire [7:0] data_out;
    
    shift_register16 uut(
         .clk(clk),
        .data_in(data_in),
        .data_out(data_out));
        
        always #5 clk = ~clk;   //clk generatour
        
        initial begin
        clk = 0;
        data_in = 8'b00;


        
        #10 data_in = 8'h50;   
        #10 data_in = 8'h51;   
        #10 data_in = 8'h52;   
        #10 data_in = 8'h53;
```

</details>

### 2. Module `shift_register16` — [`coursework/hw2/Q1/prj1/prj1.srcs/sources_1/new/shift_register16.v`](coursework/hw2/Q1/prj1/prj1.srcs/sources_1/new/shift_register16.v)
- **Source Lines:** `61` | **SHA-256:** `2ab2c340`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `[7:0]` | `data_in` |
| `output` | `wire` | `[7:0]` | `data_out` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module shift_register16(
    input clk,
    input [7:0]data_in,
    output [7:0]data_out
    );
    
    reg [7:0] shift_reg[0:15];
    
    reg[7:0] last_data;     //this register saved the last input data for compute last data with new data in
    integer i;
     reg first_valid;
     assign data_out = shift_reg[15]; 

    
        initial begin   
        last_data   = 8'h00;
        first_valid = 1'b0;
        for (i = 0; i < 16; i = i + 1) begin
            shift_reg[i] = 8'h00;
        end
    end
    always @(posedge clk) begin
    
    if(data_in != last_data) 
        begin
        for(i=15;i>0;i=i-1)
```

</details>

### 3. Module `tb_stats_calculator` — [`coursework/hw2/Q2/project_1/project_1.srcs/sim_1/new/tb_stats_calculator.v`](coursework/hw2/Q2/project_1/project_1.srcs/sim_1/new/tb_stats_calculator.v)
- **Source Lines:** `72` | **SHA-256:** `2f03d133`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_stats_calculator(

    );
    
    reg clk;
    reg [7:0] data_in;

    wire [7:0] average;
    wire [13:0] variance;
    stats_calculator uut(
    .clk(clk),
    .data_in(data_in),
    .average(average),
    .variance(variance)
    );
    
    initial begin
        clk=0;
        forever #5 clk=~clk;
    
    end
    
    initial begin

    $display("                   Time  data  avg  var\n");

```

</details>

### 4. Module `stats_calculator` — [`coursework/hw2/Q2/project_1/project_1.srcs/sources_1/new/stats_calculator.v`](coursework/hw2/Q2/project_1/project_1.srcs/sources_1/new/stats_calculator.v)
- **Source Lines:** `83` | **SHA-256:** `ac8499a6`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `[7:0]` | `data_in` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module stats_calculator(
    input clk,
    input [7:0]data_in,
    output reg[7:0]average,
    output reg[13:0]variance
    );
    
reg [7:0] data [0:7];
reg [2:0] ptr=0;      //pointer variable
reg [3:0] count=0;
reg [15:0] sum=0;

integer diff;
integer i;

reg [7:0] mean_tmp;
reg [15:0] var_acc;

reg buffer_full_reg = 0; 
reg update_ready = 0; 
    initial begin
        for(i = 0; i < 8; i = i + 1)
            data[i] = 0;
        average = 0; variance = 0;
        sum = 0; ptr = 0; count = 0;
        buffer_full_reg = 0; update_ready = 0;
```

</details>

### 5. Module `tb_top_max_min` — [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sim_1/new/tb_top_max_min.v`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sim_1/new/tb_top_max_min.v)
- **Source Lines:** `72` | **SHA-256:** `a23d8a7e`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_top_max_min();
reg clk;
reg reset;
wire [8:0] max_val;
wire [8:0] min_val;
wire [16:0] sum;
wire done;


top_max_min uut (
    .clk(clk),
    .reset(reset),
    .max_val(max_val),
    .min_val(min_val),
    .sum(sum),
    .done(done)
);


always #5 clk = ~clk;   //clock

initial begin
    clk = 0;
    reset=1;
    #20;             
    reset = 0;       
```

</details>

### 6. Module `top_max_min` — [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/new/top_max_min.v`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/new/top_max_min.v)
- **Source Lines:** `94` | **SHA-256:** `344124c3`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `reset` |
| `output` | `wire` | `1-bit` | `done` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module top_max_min(
    input clk,
    input reset,
    output reg[8:0]max_val,
    output reg[8:0]min_val,
    output reg[16:0]sum,
    output done
);


wire [8:0] douta;
reg [7:0] addra;

data_memory u_data_memory (
    .clka(clk),
    .addra(addra),
    .douta(douta),
    .wea(1'b0),
    .dina(9'b0)
);


reg [7:0] counter;
reg [16:0] sum_reg;
reg [8:0] max_reg, min_reg;
reg done_reg;
```

</details>

### 7. Module `tb_stack_controler` — [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sim_1/new/tb_stack_controler.v`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sim_1/new/tb_stack_controler.v)
- **Source Lines:** `136` | **SHA-256:** `4faee974`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_stack_controler;
    reg clk;
    reg en;
    reg [1:0] command;
    reg [7:0] din;
    wire [7:0] dout;
    wire [4:0] count;
    wire full;
    wire empty;
    wire ok;
    
    stack_controller uut (
        .clk(clk),
        .en(en),
        .command(command),
        .din(din),
        .dout(dout),
        .count(count),
        .full(full),
        .empty(empty),
        .ok(ok)
    );
    
    always #5 clk = ~clk;
    
    task push(input [7:0] data);
```

</details>

### 8. Module `stack_controller` — [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/new/stack_controller.v`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/new/stack_controller.v)
- **Source Lines:** `118` | **SHA-256:** `c16ddaff`

**Parameters / Localparams:**

- `localparam NOP = 2'b00`
- `localparam PUSH = 2'b01`
- `localparam POP = 2'b10`
- `localparam CLEAR = 2'b11`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module stack_controller(
    input clk,
    input en,
    input [1:0] command,
    input [7:0] din,
    output reg [7:0] dout,
    output reg [4:0] count,
    output reg full,
    output reg empty,
    output reg ok
);
    
    localparam NOP = 2'b00;
    localparam PUSH = 2'b01;
    localparam POP = 2'b10;
    localparam CLEAR = 2'b11;
    
    reg [5:0] sp_reg;
    reg write_en;
    wire [7:0] data_from_ram;
    reg [4:0] read_addr;
    reg pop_pending;
    reg [7:0] pop_data;
    
    always @(*) begin
        if (sp_reg > 0)
```

</details>

### 9. Module `tb_fsm` — [`coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_fsm.v`](coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_fsm.v)
- **Source Lines:** `87` | **SHA-256:** `b9464d42`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_fsm(

    );
    
    reg clk;
    reg rst;
    reg din;
    
    wire out_11;
    wire out_111;
    wire out_10101;
    
multi_sequence_detector UUT (
        .clk(clk),
        .rst(rst),
        .din(din),
        .out_11(out_11),
        .out_111(out_111),
        .out_10101(out_10101)
    );
    
        
always #10 clk = ~clk;

    reg [0:29] input_seq = 30'b001010111010101110110110011110;
    
```

</details>

### 10. Module `tb_top_module` — [`coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_top_module.v`](coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_top_module.v)
- **Source Lines:** `85` | **SHA-256:** `6e1a5dcd`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_top_module(

    );
    
    reg tb_clk_100MHz;  
    reg tb_rst_btn;     
    reg tb_din_switch;
    
    wire tb_out_11_led;
    wire tb_out_111_led;
    wire tb_out_10101_led;
    top_module UUT (
        .clk_100MHz_in(tb_clk_100MHz),
        .rst_btn_in(tb_rst_btn),
        .din_switch(tb_din_switch),
        .out_11_led(tb_out_11_led),
        .out_111_led(tb_out_111_led),
        .out_10101_led(tb_out_10101_led)
    );
    always #5 tb_clk_100MHz = ~tb_clk_100MHz;
    
    initial begin
      
        tb_clk_100MHz = 0;
        tb_rst_btn = 1;    
        tb_din_switch = 0;
```

</details>

### 11. Module `multi_sequence_detector` — [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/multi_sequence_detector.v`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/multi_sequence_detector.v)
- **Source Lines:** `158` | **SHA-256:** `769d3bc6`

**Parameters / Localparams:**

- `localparam S_RESET=4'b0000,`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `1-bit` | `din` |
| `output` | `reg` | `1-bit` | `out_11` |
| `output` | `reg` | `1-bit` | `out_111` |
| `output` | `reg` | `1-bit` | `out_10101` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module multi_sequence_detector(
    input clk,
    input rst,
    input din,
    output reg out_11,
    output reg out_111,
    output reg out_10101

    );
    
    
    reg[3:0] present_state;
    reg[3:0] next_state;
     
    localparam S_RESET=4'b0000,
               S_1=4'b0001,
               S_11=4'b0010,
               S_111=4'b0011,
               S_MANY=4'b0100,
               S_10=4'b0101,
               S_101=4'b0110,
               S_1010=4'b0111,
               S_10101_OUT3=4'b1000,
               S_110_OUT2=4'b1001,
               S_1110_OUT3NES=4'b1010;
    
```

</details>

### 12. Module `top_module` — [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/top_module.v`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/top_module.v)
- **Source Lines:** `62` | **SHA-256:** `696c84ba`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk_100MHz_in` |
| `input` | `wire` | `1-bit` | `rst_btn_in` |
| `input` | `wire` | `1-bit` | `din_switch` |
| `output` | `wire` | `1-bit` | `out_11_led` |
| `output` | `wire` | `1-bit` | `out_111_led` |
| `output` | `wire` | `1-bit` | `out_10101_led` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module top_module(
    input clk_100MHz_in,
    input rst_btn_in,
    input din_switch,
    output out_11_led,
    output out_111_led,
    output out_10101_led

    );
    
    wire clk_50MHz;
    wire dcm_is_lock;
    wire system_rst;
    
    
    dcm_clk my_clock_manager(
        .clk_in1(clk_100MHz_in),
        .reset(rst_btn_in),
        .clk_out1(clk_50MHz),
        .locked(dcm_is_lock)
    );
    
    assign system_rst= rst_btn_in|(~dcm_is_lock);
    
    multi_sequence_detector my_FSM(
    .clk(clk_50MHz)
```

</details>

### 13. Module `tb_top_system` — [`coursework/hw3/Q2/Average_System/Average_System.srcs/sim_1/new/tb_top_system.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sim_1/new/tb_top_system.v)
- **Source Lines:** `79` | **SHA-256:** `4e8f2796`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_top_system(

    );
    
    
    
    reg IN_CLK;
    reg RESET;
    reg [7:0] Data_in;
    reg wr_en;
    wire [7:0] Data_out;
    
    top_system uut (
        .IN_CLK(IN_CLK),
        .RESET(RESET),
        .Data_in(Data_in),
        .wr_en(wr_en),
        .Data_out(Data_out)
    );
initial begin
        IN_CLK = 0;
        forever #3.225 IN_CLK = ~IN_CLK;
    end
    

    initial begin
```

</details>

### 14. Module `moving_average` — [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/moving_average.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/moving_average.v)
- **Source Lines:** `57` | **SHA-256:** `00fd4732`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `1-bit` | `valid_in` |
| `input` | `wire` | `[7:0]` | `data_in` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module moving_average(
    input clk,
    input rst,
    input valid_in,
    input [7:0] data_in,
    output reg[7:0] avg_out

    );
    
    reg [7:0] buffer [0:7];
    integer i;
    
    always @(posedge clk or posedge rst)
    begin
        if(rst)
        begin
            for(i=0;i<8;i=i+1)
                buffer[i]<=8'd0;
            avg_out<=8'd0;
        end
        else if(valid_in)
        begin
            buffer[0]<=data_in;
            for(i=1;i<8;i=i+1)
            begin
                buffer[i]<=buffer[i-1];
```

</details>

### 15. Module `top_system` — [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/top_system.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/top_system.v)
- **Source Lines:** `87` | **SHA-256:** `7d67a9a5`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `IN_CLK` |
| `input` | `wire` | `1-bit` | `RESET` |
| `input` | `wire` | `[7:0]` | `Data_in` |
| `input` | `wire` | `1-bit` | `wr_en` |
| `output` | `wire` | `[7:0]` | `Data_out` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module top_system(
    input IN_CLK,
    input RESET,
    input [7:0] Data_in,
    input wr_en,
    output [7:0] Data_out

    );
    
    
    wire clk_255,clk_55,locked;
    wire[7:0] fifo_dout;
    wire empty,full,rd_en;
    
    
    
    clk_wiz_0 dcm(
        .clk_in1(IN_CLK),
        .reset(RESET),
        .clk_out1(clk_255),
        .clk_out2(clk_55),
        .locked(locked)
    );
    
    reg [3:0] rst_sync = 4'b1111;
    always @(posedge clk_55 or negedge locked) begin
```

</details>

### 16. Module `tb_vending_machine` — [`coursework/hw3/Q3/prg/prg.srcs/sim_1/new/tb_vending_machine.v`](coursework/hw3/Q3/prg/prg.srcs/sim_1/new/tb_vending_machine.v)
- **Source Lines:** `95` | **SHA-256:** `bff0ffa9`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_vending_machine(

    );
    
    reg clk;
    reg rst;
    reg coin_5;
    reg coin_10;
    
    
    wire dispense;
    wire change;
    
vending_machine uut (
        .clk(clk), 
        .rst(rst), 
        .coin5(coin_5), 
        .coin10(coin_10), 
        .dispense(dispense), 
        .change(change)
    );   
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
```

</details>

### 17. Module `vending_machine` — [`coursework/hw3/Q3/prg/prg.srcs/sources_1/new/vending_machine.v`](coursework/hw3/Q3/prg/prg.srcs/sources_1/new/vending_machine.v)
- **Source Lines:** `100` | **SHA-256:** `225a811d`

**Parameters / Localparams:**

- `localparam S0=3'b000`
- `localparam S5=3'b001`
- `localparam S10=3'b010`
- `localparam S15=3'b011`
- `localparam S20=3'b100`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `1-bit` | `coin5` |
| `input` | `wire` | `1-bit` | `coin10` |
| `output` | `reg` | `1-bit` | `dispense` |
| `output` | `reg` | `1-bit` | `change` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module vending_machine(
    input clk,
    input rst,
    input coin5,
    input coin10,
    output reg dispense,
    output reg change
    );

    localparam S0=3'b000;
    localparam S5=3'b001;
    localparam S10=3'b010;
    localparam S15=3'b011;
    localparam S20=3'b100;

    reg [2:0]current_state,next_state;
    always @(posedge clk or posedge rst)    //sequentiolal always
    begin
        if(rst)
            current_state<=S0;
        else
            current_state<=next_state;
            
    
    end
    
```

</details>

### 18. Module `tb_elevator_control_unit` — [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_control_unit.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_control_unit.v)
- **Source Lines:** `82` | **SHA-256:** `76032d78`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_elevator_control_unit(

    );
    
    
    reg clk;
    reg rst;
    reg req_valid;
    reg [7:0] target_floor;
    reg [7:0] current_floor;
    reg floor_match;
    reg timer_done;
    reg should_intercept_up;
    reg should_intercept_down;

    wire ld_dest, intercept_up, intercept_down, inc_floor, dec_floor;
    wire inc_timer, clr_timer, motor_up, motor_down, door_open;

    elevator_control_unit uut (
        .clk(clk), .rst(rst), .req_valid(req_valid), .target_floor(target_floor),
        .current_floor(current_floor), .floor_match(floor_match), .timer_done(timer_done),
        .should_intercept_up(should_intercept_up), .should_intercept_down(should_intercept_down),
        .ld_dest(ld_dest), .intercept_up(intercept_up), .intercept_down(intercept_down),
        .inc_floor(inc_floor), .dec_floor(dec_floor), .inc_timer(inc_timer), .clr_timer(clr_timer),
        .motor_up(motor_up), .motor_down(motor_down), .door_open(door_open)
    );
```

</details>

### 19. Module `tb_elevator_datapath` — [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_datapath.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_datapath.v)
- **Source Lines:** `100` | **SHA-256:** `643f1b74`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_elevator_datapath();


    reg clk;
    reg rst;
    reg [7:0] target_floor;
    reg req_valid;
    reg ld_dest;
    reg intercept_up;
    reg intercept_down;
    reg inc_floor;
    reg dec_floor;
    reg inc_timer;
    reg clr_timer;


    wire [7:0] current_floor;
    wire [7:0] dest_floor;
    wire floor_match;
    wire timer_done;
    wire should_intercept_up;
    wire should_intercept_down;



    elevator_datapath uut (
```

</details>

### 20. Module `tb_elevator_top` — [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_top.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_top.v)
- **Source Lines:** `120` | **SHA-256:** `8762ae89`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_elevator_top(

    );

    reg clk;
    reg rst;
    reg req_valid;
    reg [7:0] target_floor;
    
    wire [7:0] current_floor;
    wire motor_up;
    wire motor_down;
    wire door_open;

    elevator_top uut (
        .clk(clk), 
        .rst(rst), 
        .req_valid(req_valid),
        .target_floor(target_floor), 
        .current_floor(current_floor),
        .motor_up(motor_up), 
        .motor_down(motor_down), 
        .door_open(door_open)
    );

    always #5 clk = ~clk;
```

</details>

### 21. Module `elevator_control_unit` — [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_control_unit.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_control_unit.v)
- **Source Lines:** `143` | **SHA-256:** `d4baff48`

**Parameters / Localparams:**

- `localparam S_IDLE=2'b00`
- `localparam S_MOVE_UP=2'b01`
- `localparam S_MOVE_DOWN=2'b10`
- `localparam S_DOOR_OPEN=2'b11`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module elevator_control_unit(
    input clk,
    input rst,
    input req_valid,
    input [7:0] target_floor,
    input [7:0] current_floor,
    input floor_match,
    input timer_done,
    input should_intercept_up,
    input should_intercept_down,
    output reg ld_dest,
    output reg intercept_up,
    output reg intercept_down,
    output reg inc_floor,
    output reg dec_floor,
    output reg inc_timer,
    output reg clr_timer,
    output reg motor_up,
    output reg motor_down,
    output reg door_open
    );
    
    localparam S_IDLE=2'b00;
    localparam S_MOVE_UP=2'b01;
    localparam S_MOVE_DOWN=2'b10;
    localparam S_DOOR_OPEN=2'b11;
```

</details>

### 22. Module `elevator_datapath` — [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_datapath.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_datapath.v)
- **Source Lines:** `102` | **SHA-256:** `e863a680`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module elevator_datapath(
    input clk,
    input rst,
    input [7:0] target_flour,
    input req_valid,
    input ld_dest,      //load destenation
    input intercept_up,
    input intercept_down,
    input inc_flour,
    input dec_flour,
    input inc_timer,
    input clr_timer,
    output reg[7:0] current_flour,
    output reg[7:0] dest_flour,
    output flour_match,
    output timer_done,
    output should_intercept_up,
    output should_intercept_down
    );
    
    
    
    reg [3:0]door_timer;
    
    assign flour_match=(current_flour==dest_flour);
    assign timer_done=(door_timer==4'd10);
```

</details>

### 23. Module `elevator_top` — [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_top.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_top.v)
- **Source Lines:** `79` | **SHA-256:** `d2900cc0`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst` |
| `input` | `wire` | `1-bit` | `req_valid` |
| `input` | `wire` | `[7:0]` | `target_floor` |
| `output` | `wire` | `[7:0]` | `current_floor` |
| `output` | `wire` | `1-bit` | `motor_up` |
| `output` | `wire` | `1-bit` | `motor_down` |
| `output` | `wire` | `1-bit` | `door_open` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module elevator_top(
    input clk,
    input rst,
    input req_valid,
    input [7:0] target_floor,
    output [7:0] current_floor,
    output motor_up,
    output motor_down,
    output door_open
    );
    wire [7:0] internal_dest;
    wire w_ld_dest, w_intercept_up, w_intercept_down, w_inc_floor, w_dec_floor;
    wire w_inc_timer, w_clr_timer, w_floor_match, w_timer_done;
    wire w_should_intercept_up, w_should_intercept_down;
    
    elevator_datapath datapath_inst (
        .clk(clk), .rst(rst), 
        .target_flour(target_floor), 
        .req_valid(req_valid),
        .ld_dest(w_ld_dest), 
        .intercept_up(w_intercept_up), 
        .intercept_down(w_intercept_down),
        .inc_flour(w_inc_floor), 
        .dec_flour(w_dec_floor), 
        .inc_timer(w_inc_timer), 
        .clr_timer(w_clr_timer),
```

</details>

### 24. Module `alu_tb` — [`coursework/taklif1/Q1/sim_1/new/alu_tb.v`](coursework/taklif1/Q1/sim_1/new/alu_tb.v)
- **Source Lines:** `102` | **SHA-256:** `0177a200`

<details><summary>View Source Header Excerpt</summary>

```verilog
module alu_tb(

       );
    reg [3:0] A;
    reg [3:0] B;
    reg s1;
    reg s0;
    
    wire [3:0] OUT;
    alu tb_alu(
        .A(A),
        .B(B),
        .s1(s1),
        .s0(s0),
        .OUT(OUT)
    );
    initial begin
     $display("Time(ns) | s1 s0 |  A  |  B  | OUT | Operation \n");
     $display("__________________________________________________");
     $display("%4t     |  %b  %b | %3d | %3d | %3d |  ", $time, s1, s0, A, B, OUT);
     
     s1=0;
     s0=0;
     A = 4'd5;  
     B = 4'd3;
     #10;
```

</details>

### 25. Module `alu` — [`coursework/taklif1/Q1/sources_1/new/alu.v`](coursework/taklif1/Q1/sources_1/new/alu.v)
- **Source Lines:** `63` | **SHA-256:** `73e893c2`

**Parameters / Localparams:**

- `parameter OneCompiliment = 4'b1111`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `A` |
| `input` | `wire` | `[3:0]` | `B` |
| `input` | `wire` | `1-bit` | `s1` |
| `input` | `wire` | `1-bit` | `s0` |
| `output` | `wire` | `[3:0]` | `OUT` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module alu(
    input [3:0]A,
    input [3:0]B,
    input s1,
    input s0,
    output [3:0]OUT

    );
    wire [3:0]r0;
    wire [3:0]r1;
    wire [3:0]r2;
    wire [3:0]r3;
    wire [3:0]NB;
    wire carry0,carry1,carry2,carry3;
    fulladder4 f1(A,B,1'b0,r0,carry0);    //A+B
    nor nor1 (NB[0] , B[0] , B[0] );
    nor nor2 (NB[1] , B[1] , B[1] );
    nor nor3 (NB[2] , B[2] , B[2] );
    nor nor4 (NB[3] , B[3] , B[3] );
     
     fulladder4 sb(A,NB,1'b1,r1,carry1);  //   A-B = A + B' +1
     fulladder4 f2(A,4'b0001,1'b0,r2,carry2);  //  A+1
     
    parameter OneCompiliment = 4'b1111;
    fulladder4 sub1 (A,OneCompiliment,1'b0,r3,carry3);   //A-1
    mux4x1_4b mux1(r0,r1,r2,r3,s1,s0,OUT);
```

</details>

### 26. Module `fulladderOneBit` — [`coursework/taklif1/Q1/sources_1/new/fulladder.v`](coursework/taklif1/Q1/sources_1/new/fulladder.v)
- **Source Lines:** `40` | **SHA-256:** `efc828f0`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `a` |
| `input` | `wire` | `1-bit` | `b` |
| `input` | `wire` | `1-bit` | `c_in` |
| `output` | `wire` | `1-bit` | `sum` |
| `output` | `wire` | `1-bit` | `c_out` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module fulladderOneBit(
    input a,
    input b,
    input c_in,
    output sum,
    output c_out
    ); 
    
    wire s1,c1,c2,c1pc2p;
    
    halfadder half1(a,b,s1,c1);
    halfadder half2(s1,c_in,sum,c2);
    
    nor nor1(c1pc2p,c1,c2);
    nor nor2(c_out,c1pc2p,c1pc2p);
    
    
endmodule
```

</details>

### 27. Module `fulladder4` — [`coursework/taklif1/Q1/sources_1/new/fulladder4.v`](coursework/taklif1/Q1/sources_1/new/fulladder4.v)
- **Source Lines:** `38` | **SHA-256:** `a039837c`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `a` |
| `input` | `wire` | `[3:0]` | `b` |
| `input` | `wire` | `1-bit` | `c_in` |
| `output` | `wire` | `[3:0]` | `sum` |
| `output` | `wire` | `1-bit` | `c_out` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module fulladder4(
    input [3:0]a,
    input [3:0]b,
    input c_in,
    output [3:0]sum,
    output c_out

    );
     wire c1,c2,c3;
     
     fulladderOneBit FA0 ( a[0] , b[0] , c_in , sum[0] , c1);
     fulladderOneBit FA1 ( a[1] , b[1] , c1 , sum[1] , c2);
     fulladderOneBit FA2 ( a[2] , b[2] , c2 , sum[2] , c3);
     fulladderOneBit FA3 ( a[3] , b[3] , c3 , sum[3] , c_out);
     
endmodule
```

</details>

### 28. Module `halfadder` — [`coursework/taklif1/Q1/sources_1/new/halfadder.v`](coursework/taklif1/Q1/sources_1/new/halfadder.v)
- **Source Lines:** `42` | **SHA-256:** `3483ca3f`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `a` |
| `input` | `wire` | `1-bit` | `b` |
| `output` | `wire` | `1-bit` | `sum` |
| `output` | `wire` | `1-bit` | `c_out` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module halfadder(
    input a,
    input b,
    output sum,
    output c_out
    );
    
    wire ap,bp,ab,apbp;
    nor nor1(ap,a,a);
    nor nor2(bp,b,b);
    nor nor3(ab,ap,bp);
    nor nor4(apbp,a,b);
    nor nor5(sum,ab,apbp); 
    
    nor nor6(c_out,ap,bp);  
        
    
    
endmodule
```

</details>

### 29. Module `mux2x1` — [`coursework/taklif1/Q1/sources_1/new/mux2x1.v`](coursework/taklif1/Q1/sources_1/new/mux2x1.v)
- **Source Lines:** `41` | **SHA-256:** `efb6b3da`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `a` |
| `input` | `wire` | `1-bit` | `b` |
| `input` | `wire` | `1-bit` | `s` |
| `output` | `wire` | `1-bit` | `out` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module mux2x1(
    input a,
    input b,
    input s,
    output out
    );
    wire ns,na,nb,nsa,sb,nout;
    
    nor nor1 (ns,s,s);   //s'
    nor nor2 (na , a ,a); //a'
    nor nor3 (nb, b,b); //b'
    nor nor4 (nsa,s,na);    //s'a
    nor nor5 (sb,ns,nb);    //sb
    nor nor6(nout , sb,nsa); //
    nor nor7(out,nout,nout);
    
    
endmodule
```

</details>

### 30. Module `mux4x1` — [`coursework/taklif1/Q1/sources_1/new/mux4x1.v`](coursework/taklif1/Q1/sources_1/new/mux4x1.v)
- **Source Lines:** `38` | **SHA-256:** `760a2a51`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `I0` |
| `input` | `wire` | `1-bit` | `I1` |
| `input` | `wire` | `1-bit` | `I2` |
| `input` | `wire` | `1-bit` | `I3` |
| `input` | `wire` | `1-bit` | `s1` |
| `input` | `wire` | `1-bit` | `s0` |
| `output` | `wire` | `1-bit` | `out` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module mux4x1(
	input I0,
	input I1,
	input I2,
	input I3,
	input s1,
	input s0,
	output out
	 );
	 wire w1,w2;
	mux2x1 u0 (I0,I1,s0,w1);
	mux2x1 u1 (I2,I3,s0,w2);
	mux2x1 u2 (w1,w2,s1,out);
	

endmodule
```

</details>

### 31. Module `mux4x1_4b` — [`coursework/taklif1/Q1/sources_1/new/mux4x1_4b.v`](coursework/taklif1/Q1/sources_1/new/mux4x1_4b.v)
- **Source Lines:** `36` | **SHA-256:** `f300191d`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `I0` |
| `input` | `wire` | `[3:0]` | `I1` |
| `input` | `wire` | `[3:0]` | `I2` |
| `input` | `wire` | `[3:0]` | `I3` |
| `input` | `wire` | `1-bit` | `s1` |
| `input` | `wire` | `1-bit` | `s0` |
| `output` | `wire` | `[3:0]` | `OUT` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module mux4x1_4b(
    input [3:0]I0,
    input [3:0]I1,
    input [3:0]I2,
    input [3:0]I3,
    input s1,
    input s0,
    output [3:0] OUT
    );
    mux4x1 m0 ( I0[0] , I1[0] , I2[0] , I3[0] ,s1 , s0 , OUT[0]);
    mux4x1 m1 ( I0[1] , I1[1] , I2[1] , I3[1] ,s1 , s0 , OUT[1]);
    mux4x1 m2 ( I0[2] , I1[2] , I2[2] , I3[2] ,s1 , s0 , OUT[2]);
    mux4x1 m3 ( I0[3] , I1[3] , I2[3] , I3[3] ,s1 , s0 , OUT[3]);
endmodule
```

</details>

### 32. Module `tb_comp_2bi` — [`coursework/taklif1/Q2/sim_1/new/tb_comp_2bit.v`](coursework/taklif1/Q2/sim_1/new/tb_comp_2bit.v)
- **Source Lines:** `98` | **SHA-256:** `827b3bc3`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_comp_2bi();

    reg [1:0] A;
    reg [1:0] B;
    
    wire A_gt_B;  //A>B
    wire A_eq_B;  //A==B
    wire A_lt_B;
    comp_2bit uut (
        .A(A), 
        .B(B), 
        .A_gt_B(A_gt_B), 
        .A_eq_B(A_eq_B), 
        .A_lt_B(A_lt_B)
    );
    initial begin
    
        $display("A  | B  || A>B | A==B | A<B");
        $display("---------------------------");
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        
        A=0;B=0;#10;        
        $display("%b | %b ||  %b  |   %b  |  %b", A, B, A_gt_B, A_eq_B, A_lt_B);
        #10;

            A=0;B=1;#10;        
```

</details>

### 33. Module `tb_comp_4bit` — [`coursework/taklif1/Q2/sim_1/new/tb_comp_4bit.v`](coursework/taklif1/Q2/sim_1/new/tb_comp_4bit.v)
- **Source Lines:** `55` | **SHA-256:** `764298ad`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_comp_4bit(

    );
    
    reg [3:0] X;
    reg [3:0] Y;
    
    wire X_gt_Y;
    wire X_eq_Y;
    wire X_lt_Y;
    integer i,j;
    
    comp_4bit copmTb(X,Y,X_gt_Y,X_eq_Y,X_lt_Y);
    initial begin
    
        $display(" X (Dec) | Y (Dec) || X > Y | X == Y | X < Y ");
        $display("-----------------------------------------------");
        
        for (i =0; i<16; i=i+1)
        begin
            for (j = 0;j<16;j=j+1)
            begin
            
            X=i;Y=j;
            #10;
            $display("   %2d    |   %2d    ||   %b   |    %b   |   %b   ", X,Y,X_gt_Y,X_eq_Y,X_lt_Y);
```

</details>

### 34. Module `comp_2bit` — [`coursework/taklif1/Q2/sources_1/new/comp_2bit.v`](coursework/taklif1/Q2/sources_1/new/comp_2bit.v)
- **Source Lines:** `35` | **SHA-256:** `8e8e8f29`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[1:0]` | `A` |
| `input` | `wire` | `[1:0]` | `B` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module comp_2bit(
    input [1:0] A,
    input [1:0] B,
    output A_gt_B,  //A>B
    output A_eq_B,  //A==B
    output A_lt_B   //A<B

    );
    
    assign A_gt_B = (A>B);
    assign A_eq_B = (A==B);
    assign A_lt_B = (A<B);
endmodule
```

</details>

### 35. Module `comp_4bit` — [`coursework/taklif1/Q2/sources_1/new/comp_4bit.v`](coursework/taklif1/Q2/sources_1/new/comp_4bit.v)
- **Source Lines:** `41` | **SHA-256:** `eb32bd4d`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `X` |
| `input` | `wire` | `[3:0]` | `Y` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module comp_4bit(
    input [3:0] X,
    input [3:0] Y,
    output X_gt_Y,  //X>Y
    output X_eq_Y,  // X== Y
    output X_lt_Y   // X<Y
    );
    
    wire gt_LSB,lt_LSB,eq_LSB;      //
    wire gt_MSB,lt_MSB,eq_MSB;
    
    comp_2bit c1 (X[3:2],Y[3:2],gt_MSB,eq_MSB,lt_MSB);
    comp_2bit c2 (X[1:0],Y[1:0],gt_LSB,eq_LSB,lt_LSB);
    
    assign X_gt_Y=gt_MSB|(eq_MSB & gt_LSB);
    assign X_eq_Y=eq_MSB&eq_LSB;
    assign X_lt_Y=lt_MSB|(eq_MSB & lt_LSB);
    
endmodule
```

</details>

### 36. Module `tb_sort_4_nums` — [`coursework/taklif1/Q3/sim_1/new/tb_sort_4_nums.v`](coursework/taklif1/Q3/sim_1/new/tb_sort_4_nums.v)
- **Source Lines:** `68` | **SHA-256:** `d1c4c5b8`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_sort_4_nums(

    );
    
    reg [3:0] a,b,c,d;
    wire [3:0] out1,out2,out3,out4;
    
    sort_4_nums TBSort(a,b,c,d,out1,out2,out3,out4);
    
    integer i;
    integer error_count;
    
        initial begin
        error_count=0;
        $display("---------------------------------------------------------");
        $display("Starting simulation for all 65,536 combinations...");
        $display("---------------------------------------------------------");
        for (i = 0; i < 65536; i = i + 1) begin
        {a, b, c, d} = i[15:0];
        #1;
        
        if (!(out1 >= out2 && out2 >= out3 && out3 >= out4)) begin
                $display("ERROR at time %0t ns!", $time);
                $display("Inputs : a=%d, b=%d, c=%d, d=%d", a, b, c, d);
                $display("Outputs: out1=%d, out2=%d, out3=%d, out4=%d", out1, out2, out3, out4);
                error_count = error_count + 1;
```

</details>

### 37. Module `sort_4_nums` — [`coursework/taklif1/Q3/sources_1/new/sort_4_nums.v`](coursework/taklif1/Q3/sources_1/new/sort_4_nums.v)
- **Source Lines:** `52` | **SHA-256:** `5aebeb0c`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[3:0]` | `a` |
| `input` | `wire` | `[3:0]` | `b` |
| `input` | `wire` | `[3:0]` | `c` |
| `input` | `wire` | `[3:0]` | `d` |
| `output` | `wire` | `[3:0]` | `out1` |
| `output` | `wire` | `[3:0]` | `out2` |
| `output` | `wire` | `[3:0]` | `out3` |
| `output` | `wire` | `[3:0]` | `out4` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module sort_4_nums(
    input [3:0] a,
    input [3:0] b,
    input [3:0] c,
    input [3:0] d,
    output [3:0]out1,
    output [3:0]out2,
    output [3:0]out3,
    output [3:0]out4

    );
    
    wire [3:0] max_ab,min_ab,max_cd,min_cd;
    wire [3:0] mid_h,mid_l;
    assign max_ab = (a>b)?a:b;
    assign min_ab =(a>b)?b:a;
    assign max_cd = (c>d)?c:d;
    assign min_cd =(c>d)?d:c;
    assign out1 = (max_ab>max_cd)? max_ab:max_cd;
    assign out4 = (min_ab<min_cd)? min_ab:min_cd;
    assign mid_h = (max_ab>max_cd)? max_cd:max_ab;
    assign mid_l =(min_ab>min_cd)? min_ab:min_cd;
    assign out2= (mid_h>mid_l)?mid_h:mid_l;
    assign out3= (mid_h>mid_l)?mid_l:mid_h;
    
endmodule
```

</details>

### 38. Module `tb_UpperToLower` — [`coursework/taklif1/Q4/sim_1/new/tb_UpperToLower.v`](coursework/taklif1/Q4/sim_1/new/tb_UpperToLower.v)
- **Source Lines:** `97` | **SHA-256:** `cae35388`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_UpperToLower(

    );
    
    reg [7:0] char_in;
    wire [7:0] char_out;
    UpperToLower uut (
        .char_in(char_in),
        .char_out(char_out)
    );
    
    initial begin
    
   $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="M";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="O";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
    
    char_in ="H";
    #10;
    $display("Time = %0t ns | Input = %c (ASCII: %0d) | Output = %c (ASCII: %0d)", $time, char_in, char_in, char_out, char_out);
```

</details>

### 39. Module `UpperToLower` — [`coursework/taklif1/Q4/sources_1/new/UpperToLower.v`](coursework/taklif1/Q4/sources_1/new/UpperToLower.v)
- **Source Lines:** `35` | **SHA-256:** `38a6d28d`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `[7:0]` | `char_in` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module UpperToLower(
    input [7:0]char_in,
    output reg[7:0] char_out

    );
    
    always @(*)
    begin
    
    char_out =char_in+ 8'd32;
    
    end
endmodule
```

</details>

### 40. Module `tb_ClockDivider` — [`coursework/taklif1/Q5/sim_1/new/tb_ClockDivider.v`](coursework/taklif1/Q5/sim_1/new/tb_ClockDivider.v)
- **Source Lines:** `57` | **SHA-256:** `544a8631`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_ClockDivider(

    );
    reg clk_24M;
    reg rst;
    
    wire clk_12M;
    wire clk_2_4M;
    wire clk_9_6K;
    
    ClockDivider uut (
        .clk_24M(clk_24M),
        .rst(rst),
        .clk_12M(clk_12M),
        .clk_2_4M(clk_2_4M),
        .clk_9_6K(clk_9_6K)
    );
    
    always #20.833 clk_24M = ~clk_24M;
    
    initial begin
        clk_24M = 1'b0;
        rst = 1'b1;
        #100;
        rst = 1'b0;
        
```

</details>

### 41. Module `ClockDivider` — [`coursework/taklif1/Q5/sources_1/new/ClockDivider.v`](coursework/taklif1/Q5/sources_1/new/ClockDivider.v)
- **Source Lines:** `73` | **SHA-256:** `9910b1ad`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk_24M` |
| `input` | `wire` | `1-bit` | `rst` |
| `output` | `reg` | `1-bit` | `clk_12M` |
| `output` | `reg` | `1-bit` | `clk_2_4M` |
| `output` | `reg` | `1-bit` | `clk_9_6K` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module ClockDivider(
    input clk_24M,
    input rst,
    output reg clk_12M,
    output reg clk_2_4M,
    output reg clk_9_6K

    );
    
    
  reg [2:0] cnt_2_4M;   //for 4 we need 3 bit
  reg [10:0] cnt_9_6K;  //for counting 11 we need 11 bit
  
  always @(posedge clk_24M or posedge rst) 
  begin
  
  if(rst)
    begin
        clk_12M  <= 1'b0;
            
        clk_2_4M<= 1'b0;
        cnt_2_4M<=3'd0;
            
        clk_9_6K <=1'b0;
        cnt_9_6K<=11'd0;
    end else 
```

</details>

### 42. Module `tb_HammingDistance` — [`coursework/taklif1/Q6/sim_1/new/tb_HammingDistance.v`](coursework/taklif1/Q6/sim_1/new/tb_HammingDistance.v)
- **Source Lines:** `119` | **SHA-256:** `492a16d6`

<details><summary>View Source Header Excerpt</summary>

```verilog
module tb_HammingDistance(

    );
    
    
    
    reg clk;
    reg rst_n;
    reg start;
    reg [15:0] Data1;
    reg [15:0] Data2;
    wire [4:0] Out;
    wire Done;
    
    HammingDistance uut 
    (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .Data1(Data1),
        .Data2(Data2),
        .Out(Out),
        .Done(Done));
    always #5 clk = ~clk;
    
    initial begin
```

</details>

### 43. Module `HammingDistance` — [`coursework/taklif1/Q6/sources_1/new/HammingDistance.v`](coursework/taklif1/Q6/sources_1/new/HammingDistance.v)
- **Source Lines:** `76` | **SHA-256:** `872936b8`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `rst_n` |
| `input` | `wire` | `1-bit` | `start` |
| `input` | `wire` | `[15:0]` | `Data1` |
| `input` | `wire` | `[15:0]` | `Data2` |
| `output` | `reg` | `1-bit` | `Done` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module HammingDistance(
    input clk,
    input rst_n,
    input start,
    input [15:0]Data1,
    input [15:0]Data2,
    output reg[4:0] Out,
    output reg Done
    
    );
    
    reg [15:0] xor_val; //register for save resual in each step
    reg [4:0]  bit_count;   //counter for checking each 16 bit
    
    always @(posedge clk or negedge rst_n) 
    begin
    if(!rst_n)      //checking rst active low input
        begin
            Out<= 5'b0;
            Done<= 1'b0;
            xor_val<= 16'b0;
            bit_count<= 5'b0; 
        
        end
    else 
        begin   
```

</details>

### 44. Module `design_1_wrapper` — [`lab1/sources_1/bd/design_1/hdl/design_1_wrapper.v`](lab1/sources_1/bd/design_1/hdl/design_1_wrapper.v)
- **Source Lines:** `116` | **SHA-256:** `fef8b0ee`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_wrapper
   (DDR_addr,
    DDR_ba,
    DDR_cas_n,
    DDR_ck_n,
    DDR_ck_p,
    DDR_cke,
    DDR_cs_n,
    DDR_dm,
    DDR_dq,
    DDR_dqs_n,
    DDR_dqs_p,
    DDR_odt,
    DDR_ras_n,
    DDR_reset_n,
    DDR_we_n,
    FIXED_IO_ddr_vrn,
    FIXED_IO_ddr_vrp,
    FIXED_IO_mio,
    FIXED_IO_ps_clk,
    FIXED_IO_ps_porb,
    FIXED_IO_ps_srstb,
    Op1_0,
    Op1_1,
    Res_0,
    gpio_rtl_0_tri_o);
```

</details>

### 45. Module `design_1_auto_pc_0` — [`lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv)
- **Source Lines:** `261` | **SHA-256:** `ed3d2ec7`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_auto_pc_0 (
  input bit_as_bool aclk,
  input bit_as_bool aresetn,
  input bit [11 : 0] s_axi_awid,
  input bit [31 : 0] s_axi_awaddr,
  input bit [3 : 0] s_axi_awlen,
  input bit [2 : 0] s_axi_awsize,
  input bit [1 : 0] s_axi_awburst,
  input bit [1 : 0] s_axi_awlock,
  input bit [3 : 0] s_axi_awcache,
  input bit [2 : 0] s_axi_awprot,
  input bit [3 : 0] s_axi_awqos,
  input bit_as_bool s_axi_awvalid,
  output bit_as_bool s_axi_awready,
  input bit [11 : 0] s_axi_wid,
  input bit [31 : 0] s_axi_wdata,
  input bit [3 : 0] s_axi_wstrb,
  input bit_as_bool s_axi_wlast,
  input bit_as_bool s_axi_wvalid,
  output bit_as_bool s_axi_wready,
  output bit [11 : 0] s_axi_bid,
  output bit [1 : 0] s_axi_bresp,
  output bit_as_bool s_axi_bvalid,
  input bit_as_bool s_axi_bready,
  input bit [11 : 0] s_axi_arid,
  input bit [31 : 0] s_axi_araddr,
```

</details>

### 46. Module `design_1_auto_pc_0` — [`lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv)
- **Source Lines:** `261` | **SHA-256:** `ed3d2ec7`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_auto_pc_0 (aclk,aresetn,s_axi_awid,s_axi_awaddr,s_axi_awlen,s_axi_awsize,s_axi_awburst,s_axi_awlock,s_axi_awcache,s_axi_awprot,s_axi_awqos,s_axi_awvalid,s_axi_awready,s_axi_wid,s_axi_wdata,s_axi_wstrb,s_axi_wlast,s_axi_wvalid,s_axi_wready,s_axi_bid,s_axi_bresp,s_axi_bvalid,s_axi_bready,s_axi_arid,s_axi_araddr,s_axi_arlen,s_axi_arsize,s_axi_arburst,s_axi_arlock,s_axi_arcache,s_axi_arprot,s_axi_arqos,s_axi_arvalid,s_axi_arready,s_axi_rid,s_axi_rdata,s_axi_rresp,s_axi_rlast,s_axi_rvalid,s_axi_rready,m_axi_awaddr,m_axi_awprot,m_axi_awvalid,m_axi_awready,m_axi_wdata,m_axi_wstrb,m_axi_wvalid,m_axi_wready,m_axi_bresp,m_axi_bvalid,m_axi_bready,m_axi_araddr,m_axi_arprot,m_axi_arvalid,m_axi_arready,m_axi_rdata,m_axi_rresp,m_axi_rvalid,m_axi_rready)
(* integer foreign = "SystemC";
*);
  input bit aclk;
  input bit aresetn;
  input bit [11 : 0] s_axi_awid;
  input bit [31 : 0] s_axi_awaddr;
  input bit [3 : 0] s_axi_awlen;
  input bit [2 : 0] s_axi_awsize;
  input bit [1 : 0] s_axi_awburst;
  input bit [1 : 0] s_axi_awlock;
  input bit [3 : 0] s_axi_awcache;
  input bit [2 : 0] s_axi_awprot;
  input bit [3 : 0] s_axi_awqos;
  input bit s_axi_awvalid;
  output wire s_axi_awready;
  input bit [11 : 0] s_axi_wid;
  input bit [31 : 0] s_axi_wdata;
  input bit [3 : 0] s_axi_wstrb;
  input bit s_axi_wlast;
  input bit s_axi_wvalid;
  output wire s_axi_wready;
  output wire [11 : 0] s_axi_bid;
  output wire [1 : 0] s_axi_bresp;
  output wire s_axi_bvalid;
  input bit s_axi_bready;
```

</details>

### 47. Module `design_1_auto_pc_0` — [`lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv)
- **Source Lines:** `261` | **SHA-256:** `ed3d2ec7`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_auto_pc_0 (aclk,aresetn,s_axi_awid,s_axi_awaddr,s_axi_awlen,s_axi_awsize,s_axi_awburst,s_axi_awlock,s_axi_awcache,s_axi_awprot,s_axi_awqos,s_axi_awvalid,s_axi_awready,s_axi_wid,s_axi_wdata,s_axi_wstrb,s_axi_wlast,s_axi_wvalid,s_axi_wready,s_axi_bid,s_axi_bresp,s_axi_bvalid,s_axi_bready,s_axi_arid,s_axi_araddr,s_axi_arlen,s_axi_arsize,s_axi_arburst,s_axi_arlock,s_axi_arcache,s_axi_arprot,s_axi_arqos,s_axi_arvalid,s_axi_arready,s_axi_rid,s_axi_rdata,s_axi_rresp,s_axi_rlast,s_axi_rvalid,s_axi_rready,m_axi_awaddr,m_axi_awprot,m_axi_awvalid,m_axi_awready,m_axi_wdata,m_axi_wstrb,m_axi_wvalid,m_axi_wready,m_axi_bresp,m_axi_bvalid,m_axi_bready,m_axi_araddr,m_axi_arprot,m_axi_arvalid,m_axi_arready,m_axi_rdata,m_axi_rresp,m_axi_rvalid,m_axi_rready)
  input bit aclk;
  input bit aresetn;
  input bit [11 : 0] s_axi_awid;
  input bit [31 : 0] s_axi_awaddr;
  input bit [3 : 0] s_axi_awlen;
  input bit [2 : 0] s_axi_awsize;
  input bit [1 : 0] s_axi_awburst;
  input bit [1 : 0] s_axi_awlock;
  input bit [3 : 0] s_axi_awcache;
  input bit [2 : 0] s_axi_awprot;
  input bit [3 : 0] s_axi_awqos;
  input bit s_axi_awvalid;
  output wire s_axi_awready;
  input bit [11 : 0] s_axi_wid;
  input bit [31 : 0] s_axi_wdata;
  input bit [3 : 0] s_axi_wstrb;
  input bit s_axi_wlast;
  input bit s_axi_wvalid;
  output wire s_axi_wready;
  output wire [11 : 0] s_axi_bid;
  output wire [1 : 0] s_axi_bresp;
  output wire s_axi_bvalid;
  input bit s_axi_bready;
  input bit [11 : 0] s_axi_arid;
  input bit [31 : 0] s_axi_araddr;
```

</details>

### `lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.sv` *(Vivado-generated wrapper, 1117 lines)*

### 48. Module `design_1_processing_system7_0_0` — [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv)
- **Source Lines:** `270` | **SHA-256:** `0e5cdc7e`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_processing_system7_0_0 (
  output bit_as_bool M_AXI_GP0_ARVALID,
  output bit_as_bool M_AXI_GP0_AWVALID,
  output bit_as_bool M_AXI_GP0_BREADY,
  output bit_as_bool M_AXI_GP0_RREADY,
  output bit_as_bool M_AXI_GP0_WLAST,
  output bit_as_bool M_AXI_GP0_WVALID,
  output bit [11 : 0] M_AXI_GP0_ARID,
  output bit [11 : 0] M_AXI_GP0_AWID,
  output bit [11 : 0] M_AXI_GP0_WID,
  output bit [1 : 0] M_AXI_GP0_ARBURST,
  output bit [1 : 0] M_AXI_GP0_ARLOCK,
  output bit [2 : 0] M_AXI_GP0_ARSIZE,
  output bit [1 : 0] M_AXI_GP0_AWBURST,
  output bit [1 : 0] M_AXI_GP0_AWLOCK,
  output bit [2 : 0] M_AXI_GP0_AWSIZE,
  output bit [2 : 0] M_AXI_GP0_ARPROT,
  output bit [2 : 0] M_AXI_GP0_AWPROT,
  output bit [31 : 0] M_AXI_GP0_ARADDR,
  output bit [31 : 0] M_AXI_GP0_AWADDR,
  output bit [31 : 0] M_AXI_GP0_WDATA,
  output bit [3 : 0] M_AXI_GP0_ARCACHE,
  output bit [3 : 0] M_AXI_GP0_ARLEN,
  output bit [3 : 0] M_AXI_GP0_ARQOS,
  output bit [3 : 0] M_AXI_GP0_AWCACHE,
  output bit [3 : 0] M_AXI_GP0_AWLEN,
```

</details>

### 49. Module `design_1_processing_system7_0_0` — [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv)
- **Source Lines:** `270` | **SHA-256:** `0e5cdc7e`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_processing_system7_0_0 (M_AXI_GP0_ARVALID,M_AXI_GP0_AWVALID,M_AXI_GP0_BREADY,M_AXI_GP0_RREADY,M_AXI_GP0_WLAST,M_AXI_GP0_WVALID,M_AXI_GP0_ARID,M_AXI_GP0_AWID,M_AXI_GP0_WID,M_AXI_GP0_ARBURST,M_AXI_GP0_ARLOCK,M_AXI_GP0_ARSIZE,M_AXI_GP0_AWBURST,M_AXI_GP0_AWLOCK,M_AXI_GP0_AWSIZE,M_AXI_GP0_ARPROT,M_AXI_GP0_AWPROT,M_AXI_GP0_ARADDR,M_AXI_GP0_AWADDR,M_AXI_GP0_WDATA,M_AXI_GP0_ARCACHE,M_AXI_GP0_ARLEN,M_AXI_GP0_ARQOS,M_AXI_GP0_AWCACHE,M_AXI_GP0_AWLEN,M_AXI_GP0_AWQOS,M_AXI_GP0_WSTRB,M_AXI_GP0_ACLK,M_AXI_GP0_ARREADY,M_AXI_GP0_AWREADY,M_AXI_GP0_BVALID,M_AXI_GP0_RLAST,M_AXI_GP0_RVALID,M_AXI_GP0_WREADY,M_AXI_GP0_BID,M_AXI_GP0_RID,M_AXI_GP0_BRESP,M_AXI_GP0_RRESP,M_AXI_GP0_RDATA,FCLK_CLK0,FCLK_RESET0_N,MIO,DDR_CAS_n,DDR_CKE,DDR_Clk_n,DDR_Clk,DDR_CS_n,DDR_DRSTB,DDR_ODT,DDR_RAS_n,DDR_WEB,DDR_BankAddr,DDR_Addr,DDR_VRN,DDR_VRP,DDR_DM,DDR_DQ,DDR_DQS_n,DDR_DQS,PS_SRSTB,PS_CLK,PS_PORB)
(* integer foreign = "SystemC";
*);
  output wire M_AXI_GP0_ARVALID;
  output wire M_AXI_GP0_AWVALID;
  output wire M_AXI_GP0_BREADY;
  output wire M_AXI_GP0_RREADY;
  output wire M_AXI_GP0_WLAST;
  output wire M_AXI_GP0_WVALID;
  output wire [11 : 0] M_AXI_GP0_ARID;
  output wire [11 : 0] M_AXI_GP0_AWID;
  output wire [11 : 0] M_AXI_GP0_WID;
  output wire [1 : 0] M_AXI_GP0_ARBURST;
  output wire [1 : 0] M_AXI_GP0_ARLOCK;
  output wire [2 : 0] M_AXI_GP0_ARSIZE;
  output wire [1 : 0] M_AXI_GP0_AWBURST;
  output wire [1 : 0] M_AXI_GP0_AWLOCK;
  output wire [2 : 0] M_AXI_GP0_AWSIZE;
  output wire [2 : 0] M_AXI_GP0_ARPROT;
  output wire [2 : 0] M_AXI_GP0_AWPROT;
  output wire [31 : 0] M_AXI_GP0_ARADDR;
  output wire [31 : 0] M_AXI_GP0_AWADDR;
  output wire [31 : 0] M_AXI_GP0_WDATA;
  output wire [3 : 0] M_AXI_GP0_ARCACHE;
  output wire [3 : 0] M_AXI_GP0_ARLEN;
  output wire [3 : 0] M_AXI_GP0_ARQOS;
```

</details>

### 50. Module `design_1_processing_system7_0_0` — [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv)
- **Source Lines:** `270` | **SHA-256:** `0e5cdc7e`

| Direction | Type | Width | Signal(s) |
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

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_processing_system7_0_0 (M_AXI_GP0_ARVALID,M_AXI_GP0_AWVALID,M_AXI_GP0_BREADY,M_AXI_GP0_RREADY,M_AXI_GP0_WLAST,M_AXI_GP0_WVALID,M_AXI_GP0_ARID,M_AXI_GP0_AWID,M_AXI_GP0_WID,M_AXI_GP0_ARBURST,M_AXI_GP0_ARLOCK,M_AXI_GP0_ARSIZE,M_AXI_GP0_AWBURST,M_AXI_GP0_AWLOCK,M_AXI_GP0_AWSIZE,M_AXI_GP0_ARPROT,M_AXI_GP0_AWPROT,M_AXI_GP0_ARADDR,M_AXI_GP0_AWADDR,M_AXI_GP0_WDATA,M_AXI_GP0_ARCACHE,M_AXI_GP0_ARLEN,M_AXI_GP0_ARQOS,M_AXI_GP0_AWCACHE,M_AXI_GP0_AWLEN,M_AXI_GP0_AWQOS,M_AXI_GP0_WSTRB,M_AXI_GP0_ACLK,M_AXI_GP0_ARREADY,M_AXI_GP0_AWREADY,M_AXI_GP0_BVALID,M_AXI_GP0_RLAST,M_AXI_GP0_RVALID,M_AXI_GP0_WREADY,M_AXI_GP0_BID,M_AXI_GP0_RID,M_AXI_GP0_BRESP,M_AXI_GP0_RRESP,M_AXI_GP0_RDATA,FCLK_CLK0,FCLK_RESET0_N,MIO,DDR_CAS_n,DDR_CKE,DDR_Clk_n,DDR_Clk,DDR_CS_n,DDR_DRSTB,DDR_ODT,DDR_RAS_n,DDR_WEB,DDR_BankAddr,DDR_Addr,DDR_VRN,DDR_VRP,DDR_DM,DDR_DQ,DDR_DQS_n,DDR_DQS,PS_SRSTB,PS_CLK,PS_PORB)
  output wire M_AXI_GP0_ARVALID;
  output wire M_AXI_GP0_AWVALID;
  output wire M_AXI_GP0_BREADY;
  output wire M_AXI_GP0_RREADY;
  output wire M_AXI_GP0_WLAST;
  output wire M_AXI_GP0_WVALID;
  output wire [11 : 0] M_AXI_GP0_ARID;
  output wire [11 : 0] M_AXI_GP0_AWID;
  output wire [11 : 0] M_AXI_GP0_WID;
  output wire [1 : 0] M_AXI_GP0_ARBURST;
  output wire [1 : 0] M_AXI_GP0_ARLOCK;
  output wire [2 : 0] M_AXI_GP0_ARSIZE;
  output wire [1 : 0] M_AXI_GP0_AWBURST;
  output wire [1 : 0] M_AXI_GP0_AWLOCK;
  output wire [2 : 0] M_AXI_GP0_AWSIZE;
  output wire [2 : 0] M_AXI_GP0_ARPROT;
  output wire [2 : 0] M_AXI_GP0_AWPROT;
  output wire [31 : 0] M_AXI_GP0_ARADDR;
  output wire [31 : 0] M_AXI_GP0_AWADDR;
  output wire [31 : 0] M_AXI_GP0_WDATA;
  output wire [3 : 0] M_AXI_GP0_ARCACHE;
  output wire [3 : 0] M_AXI_GP0_ARLEN;
  output wire [3 : 0] M_AXI_GP0_ARQOS;
  output wire [3 : 0] M_AXI_GP0_AWCACHE;
  output wire [3 : 0] M_AXI_GP0_AWLEN;
```

</details>

### `lab1/sources_1/bd/design_1/sim/design_1.v` *(Vivado-generated wrapper, 927 lines)*

### `lab1/sources_1/bd/design_1/synth/design_1.v` *(Vivado-generated wrapper, 927 lines)*

---

## Constraints & XDC Reference

### [`coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.xdc`](coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.xdc) (4 active directives)
```tcl
create_clock -name "TS_CLKA" -period 20.0 [ get_ports CLK_IN ]
create_clock -name "TS_CLKB" -period 20.0 [ get_ports CLKB_IN ]
set_false_path -from [get_clocks TS_CLKA] -to [get_clocks TS_CLKB]
set_false_path -from [get_clocks TS_CLKB] -to [get_clocks TS_CLKA]
```

### [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk.xdc`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk.xdc) (3 active directives)
```tcl
create_clock -period 10.000 [get_ports clk_in1]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.1
set_property PHASESHIFT_MODE WAVEFORM [get_cells -hierarchical *adv*]
```

### [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc) (3 active directives)
```tcl
create_clock -period 6.452 [get_ports clk_in1]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.06450999999999998
set_property PHASESHIFT_MODE WAVEFORM [get_cells -hierarchical *adv*]
```

### [`coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc`](coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc) (3 active directives)
```tcl
create_clock -period 41.667 [get_ports clk_in1]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.41666
set_property PHASESHIFT_MODE WAVEFORM [get_cells -hierarchical *adv*]
```

### [`lab1/constrs_1/new/CONDITIONS.xdc`](lab1/constrs_1/new/CONDITIONS.xdc) (8 active directives)
```tcl
set_property PACKAGE_PIN M14 [get_ports {Op1_0[0]}]
set_property PACKAGE_PIN M15 [get_ports {Op1_1[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Op1_1[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Op1_0[0]}]
set_property PACKAGE_PIN J14 [get_ports {gpio_rtl_0_tri_o[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {gpio_rtl_0_tri_o[0]}]
set_property PACKAGE_PIN K14 [get_ports {Res_0[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Res_0[0]}]
```

### [`lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc`](lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc) (35 active directives)
```tcl
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer*/din_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer*/dout_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_in_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_in_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_in_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_in_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_out_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_out_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_out_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_out_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/iscnt_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/iwcnt_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_7/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_7/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_7/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/U_CDONE/I_YESLUT6.I_YES_OREG.O_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/U_NS0/I_YESLUT6.I_YES_OREG.O_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/U_NS1/I_YESLUT6.I_YES_OREG.O_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/icap_wr_en_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/itrigger_out_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_15/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/use_probe_debug_circuit_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_15/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/en_adv_trigger_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/en_adv_trigger_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/capture_qual_ctrl_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_stream_ffd/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/debug_data_in_sync1_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/*.cfg_data_vec_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/cfg_data_vec_sync1_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/s_dclk_flag_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_regs/s_dclk_flag_sync1_reg*" && IS_SEQUENTIAL} ]
```

### [`lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc`](lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc) (14 active directives)
```tcl
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_pins -filter {REF_PIN_NAME=~D*} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/I_IS_TERMINATION_SLICE_W_OUTPUT_REG.DOUT_O_reg*"}]]
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp/allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp/allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp/allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*" && IS_SEQUENTIAL } ]
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_CDONE/I_YESLUT6.U_SRL32_*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_CDONE/I_YESLUT6.I_YES_OREG.O_reg_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS1/I_YESLUT6.U_SRL32_*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS1/I_YESLUT6.I_YES_OREG.O_reg_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS0/I_YESLUT6.U_SRL32_*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS0/I_YESLUT6.I_YES_OREG.O_reg_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/U_WCE/I_YESLUT6.U_SRLC16E*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/iwcnt_reg[*]*"}]] -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/U_SCE/I_YESLUT6.U_SRLC16E*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/iscnt_reg[*]*"}]] -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/U_SCMPCE/I_YESLUT6.U_SRL32*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/U_WHCMPCE/I_YESLUT6.U_SRL32*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/U_WLCMPCE/I_YESLUT6.U_SRL32*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-10 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/I_IS_TERMINATION_SLICE_W_OUTPUT_REG.DOUT_O_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-10 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/U_SCE/I_YESLUT6.U_SRLC16E*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/icap_wr_en_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
```

### [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0.xdc`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0.xdc) (35 active directives)
```tcl
create_clock -name clk_fpga_0 -period "20" [get_pins "PS7_i/FCLKCLK[0]"]
set_input_jitter clk_fpga_0 0.6
set_property iostandard "LVCMOS33" [get_ports "MIO[49]"]
set_property PACKAGE_PIN "C12" [get_ports "MIO[49]"]
set_property slew "slow" [get_ports "MIO[49]"]
set_property drive "8" [get_ports "MIO[49]"]
set_property pullup "TRUE" [get_ports "MIO[49]"]
set_property PIO_DIRECTION "INPUT" [get_ports "MIO[49]"]
set_property iostandard "LVCMOS33" [get_ports "MIO[48]"]
set_property PACKAGE_PIN "B12" [get_ports "MIO[48]"]
set_property slew "slow" [get_ports "MIO[48]"]
set_property drive "8" [get_ports "MIO[48]"]
set_property pullup "TRUE" [get_ports "MIO[48]"]
set_property PIO_DIRECTION "OUTPUT" [get_ports "MIO[48]"]
set_property iostandard "SSTL15_T_DCI" [get_ports "DDR_VRP"]
set_property PACKAGE_PIN "H5" [get_ports "DDR_VRP"]
set_property slew "FAST" [get_ports "DDR_VRP"]
set_property PIO_DIRECTION "BIDIR" [get_ports "DDR_VRP"]
set_property iostandard "SSTL15_T_DCI" [get_ports "DDR_VRN"]
set_property PACKAGE_PIN "G5" [get_ports "DDR_VRN"]
set_property slew "FAST" [get_ports "DDR_VRN"]
set_property PIO_DIRECTION "BIDIR" [get_ports "DDR_VRN"]
set_property iostandard "SSTL15" [get_ports "DDR_WEB"]
set_property PACKAGE_PIN "M5" [get_ports "DDR_WEB"]
set_property slew "SLOW" [get_ports "DDR_WEB"]
```

### [`lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0.xdc`](lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0.xdc) (1 active directives)
```tcl
set_false_path -to [get_pins -hier *cdc_to*/D]
```

---

## Memory / Filter Coefficient Analysis (`.coe` / `.mem`)

| File | Radix | Word Count | Min | Max | Mean | Sample Head |
| --- | :---: | :---: | :---: | :---: | :---: | --- |
| [`coursework/hw2/Q3/max_min_avg_project/data.coe`](coursework/hw2/Q3/max_min_avg_project/data.coe) | `10` | `200` | `2` | `511` | `248.1` | `263, 319, 163, 504, 334` |

---

## Scripts, Automation & Reports

| Artifact | Type | Lines / Size | Link |
| --- | :---: | :---: | :---: |
| `design_1_bd.tcl` | `.tcl` | `365` lines | [`lab1/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl`](lab1/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl) |
| `ps7_init.tcl` | `.tcl` | `643` lines | [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/ps7_init.tcl`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/ps7_init.tcl) |
| `report.pdf` | `PDF` | `187.6 KB` | [`coursework/hw2/report.pdf`](coursework/hw2/report.pdf) |
| `HW3FPGAReport.pdf` | `PDF` | `121.8 KB` | [`coursework/hw3/HW3FPGAReport.pdf`](coursework/hw3/HW3FPGAReport.pdf) |
| `Report.pdf` | `PDF` | `349.6 KB` | [`coursework/taklif1/Report.pdf`](coursework/taklif1/Report.pdf) |

---

## Complete File-by-File Inventory (with SHA-256)

| # | Relative Path | Type | Size | Lines | SHA-256 (8) |
| :---: | --- | :---: | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | 0.5 KB | bin | `bad346e4` |
| 2 | [`coursework/hw2/Q1/prj1/prj1.srcs/sim_1/new/tb_shift_register.v`](coursework/hw2/Q1/prj1/prj1.srcs/sim_1/new/tb_shift_register.v) | `.v` | 1.8 KB | 88 | `412fc26f` |
| 3 | [`coursework/hw2/Q1/prj1/prj1.srcs/sources_1/new/shift_register16.v`](coursework/hw2/Q1/prj1/prj1.srcs/sources_1/new/shift_register16.v) | `.v` | 1.3 KB | 61 | `2ab2c340` |
| 4 | [`coursework/hw2/Q2/project_1/project_1.srcs/sim_1/new/tb_stats_calculator.v`](coursework/hw2/Q2/project_1/project_1.srcs/sim_1/new/tb_stats_calculator.v) | `.v` | 1.3 KB | 72 | `2f03d133` |
| 5 | [`coursework/hw2/Q2/project_1/project_1.srcs/sources_1/new/stats_calculator.v`](coursework/hw2/Q2/project_1/project_1.srcs/sources_1/new/stats_calculator.v) | `.v` | 1.8 KB | 83 | `ac8499a6` |
| 6 | [`coursework/hw2/Q3/max_min_avg_project/data.coe`](coursework/hw2/Q3/max_min_avg_project/data.coe) | `.coe` | 1.2 KB | 202 | `4f5e1ee9` |
| 7 | [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sim_1/new/tb_top_max_min.v`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sim_1/new/tb_top_max_min.v) | `.v` | 1.2 KB | 72 | `a23d8a7e` |
| 8 | [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/ip/data_memory/doc/blk_mem_gen_v8_4_changelog.txt`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/ip/data_memory/doc/blk_mem_gen_v8_4_changelog.txt) | `.txt` | 7.5 KB | 219 | `dc4e6046` |
| 9 | [`coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/new/top_max_min.v`](coursework/hw2/Q3/max_min_avg_project/max_min_avg_project.srcs/sources_1/new/top_max_min.v) | `.v` | 1.8 KB | 94 | `344124c3` |
| 10 | [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sim_1/new/tb_stack_controler.v`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sim_1/new/tb_stack_controler.v) | `.v` | 3.0 KB | 136 | `4faee974` |
| 11 | [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/ip/stack_ram/doc/blk_mem_gen_v8_4_changelog.txt`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/ip/stack_ram/doc/blk_mem_gen_v8_4_changelog.txt) | `.txt` | 7.5 KB | 219 | `dc4e6046` |
| 12 | [`coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/new/stack_controller.v`](coursework/hw2/Q4/Stack_Project/Stack_Project.srcs/sources_1/new/stack_controller.v) | `.v` | 2.8 KB | 118 | `c16ddaff` |
| 13 | [`coursework/hw2/Q4/stack_ram_ex/imports/addr_gen.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/addr_gen.vhd) | `.vhd` | 4.4 KB | 121 | `c42ec3bd` |
| 14 | [`coursework/hw2/Q4/stack_ram_ex/imports/bmg_stim_gen.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/bmg_stim_gen.vhd) | `.vhd` | 15.5 KB | 551 | `76055132` |
| 15 | [`coursework/hw2/Q4/stack_ram_ex/imports/bmg_tb_pkg.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/bmg_tb_pkg.vhd) | `.vhd` | 5.9 KB | 200 | `e68c0de9` |
| 16 | [`coursework/hw2/Q4/stack_ram_ex/imports/checker.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/checker.vhd) | `.vhd` | 6.2 KB | 188 | `1aaddfa2` |
| 17 | [`coursework/hw2/Q4/stack_ram_ex/imports/data_gen.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/data_gen.vhd) | `.vhd` | 5.3 KB | 157 | `da9526a8` |
| 18 | [`coursework/hw2/Q4/stack_ram_ex/imports/random.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/random.vhd) | `.vhd` | 4.1 KB | 116 | `d9b0f031` |
| 19 | [`coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.vhd) | `.vhd` | 10.7 KB | 414 | `262350f1` |
| 20 | [`coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.xdc`](coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_exdes.xdc) | `.xdc` | 2.7 KB | 66 | `015fe2eb` |
| 21 | [`coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_tb.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_tb.vhd) | `.vhd` | 4.6 KB | 149 | `559ad85f` |
| 22 | [`coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_wrapper.vhd`](coursework/hw2/Q4/stack_ram_ex/imports/stack_ram_wrapper.vhd) | `.vhd` | 5.0 KB | 187 | `c1affcea` |
| 23 | [`coursework/hw2/Q4/stack_ram_ex/stack_ram_ex.srcs/sources_1/ip/stack_ram/doc/blk_mem_gen_v8_4_changelog.txt`](coursework/hw2/Q4/stack_ram_ex/stack_ram_ex.srcs/sources_1/ip/stack_ram/doc/blk_mem_gen_v8_4_changelog.txt) | `.txt` | 7.5 KB | 219 | `dc4e6046` |
| 24 | [`coursework/hw2/report.pdf`](coursework/hw2/report.pdf) | `.pdf` | 187.6 KB | bin | `316384ac` |
| 25 | [`coursework/hw3/HW3FPGAReport.pdf`](coursework/hw3/HW3FPGAReport.pdf) | `.pdf` | 121.8 KB | bin | `af579ead` |
| 26 | [`coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_fsm.v`](coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_fsm.v) | `.v` | 1.7 KB | 87 | `b9464d42` |
| 27 | [`coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_top_module.v`](coursework/hw3/Q1/project_1/project_1.srcs/sim_1/new/tb_top_module.v) | `.v` | 1.8 KB | 85 | `6e1a5dcd` |
| 28 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk.xdc`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk.xdc) | `.xdc` | 2.6 KB | 60 | `1e0b0097` |
| 29 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk_board.xdc`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/dcm_clk_board.xdc) | `.xdc` | 0.1 KB | 2 | `7ad209b6` |
| 30 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/doc/clk_wiz_v6_0_changelog.txt`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/ip/dcm_clk/doc/clk_wiz_v6_0_changelog.txt) | `.txt` | 8.3 KB | 224 | `ffeae0f1` |
| 31 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/multi_sequence_detector.v`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/multi_sequence_detector.v) | `.v` | 3.2 KB | 158 | `769d3bc6` |
| 32 | [`coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/top_module.v`](coursework/hw3/Q1/project_1/project_1.srcs/sources_1/new/top_module.v) | `.v` | 1.1 KB | 62 | `696c84ba` |
| 33 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sim_1/new/tb_top_system.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sim_1/new/tb_top_system.v) | `.v` | 2.1 KB | 79 | `4e8f2796` |
| 34 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc) | `.xdc` | 2.7 KB | 60 | `d111a348` |
| 35 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0_board.xdc`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0_board.xdc) | `.xdc` | 0.1 KB | 2 | `7ad209b6` |
| 36 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/doc/clk_wiz_v6_0_changelog.txt`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/clk_wiz_0/doc/clk_wiz_v6_0_changelog.txt) | `.txt` | 8.3 KB | 224 | `ffeae0f1` |
| 37 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/doc/fifo_generator_v13_2_changelog.txt`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/doc/fifo_generator_v13_2_changelog.txt) | `.txt` | 11.5 KB | 246 | `740480de` |
| 38 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/fifo_generator_0.xdc`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/fifo_generator_0.xdc) | `.xdc` | 2.6 KB | 64 | `994e4d88` |
| 39 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/fifo_generator_0_clocks.xdc`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/ip/fifo_generator_0/fifo_generator_0_clocks.xdc) | `.xdc` | 4.5 KB | 69 | `2bf7568b` |
| 40 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/moving_average.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/moving_average.v) | `.v` | 1.2 KB | 57 | `00fd4732` |
| 41 | [`coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/top_system.v`](coursework/hw3/Q2/Average_System/Average_System.srcs/sources_1/new/top_system.v) | `.v` | 1.7 KB | 87 | `7d67a9a5` |
| 42 | [`coursework/hw3/Q3/prg/prg.srcs/sim_1/new/tb_vending_machine.v`](coursework/hw3/Q3/prg/prg.srcs/sim_1/new/tb_vending_machine.v) | `.v` | 2.2 KB | 95 | `bff0ffa9` |
| 43 | [`coursework/hw3/Q3/prg/prg.srcs/sources_1/new/vending_machine.v`](coursework/hw3/Q3/prg/prg.srcs/sources_1/new/vending_machine.v) | `.v` | 2.0 KB | 100 | `225a811d` |
| 44 | [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_control_unit.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_control_unit.v) | `.v` | 2.4 KB | 82 | `76032d78` |
| 45 | [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_datapath.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_datapath.v) | `.v` | 2.5 KB | 100 | `643f1b74` |
| 46 | [`coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_top.v`](coursework/hw3/Q4/Question4/Question4.srcs/sim_1/new/tb_elevator_top.v) | `.v` | 3.7 KB | 120 | `8762ae89` |
| 47 | [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_control_unit.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_control_unit.v) | `.v` | 3.5 KB | 143 | `d4baff48` |
| 48 | [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_datapath.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_datapath.v) | `.v` | 2.4 KB | 102 | `e863a680` |
| 49 | [`coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_top.v`](coursework/hw3/Q4/Question4/Question4.srcs/sources_1/new/elevator_top.v) | `.v` | 2.3 KB | 79 | `d2900cc0` |
| 50 | [`coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc`](coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0.xdc) | `.xdc` | 2.7 KB | 60 | `74ea2e94` |
| 51 | [`coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0_board.xdc`](coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/clk_wiz_0_board.xdc) | `.xdc` | 0.1 KB | 2 | `7ad209b6` |
| 52 | [`coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/doc/clk_wiz_v6_0_changelog.txt`](coursework/hw3/Q4/s12/s12.srcs/sources_1/ip/clk_wiz_0/doc/clk_wiz_v6_0_changelog.txt) | `.txt` | 8.3 KB | 224 | `ffeae0f1` |
| 53 | [`coursework/taklif1/Q1/sim_1/new/alu_tb.v`](coursework/taklif1/Q1/sim_1/new/alu_tb.v) | `.v` | 2.3 KB | 102 | `0177a200` |
| 54 | [`coursework/taklif1/Q1/sources_1/new/alu.v`](coursework/taklif1/Q1/sources_1/new/alu.v) | `.v` | 1.5 KB | 63 | `73e893c2` |
| 55 | [`coursework/taklif1/Q1/sources_1/new/fulladder.v`](coursework/taklif1/Q1/sources_1/new/fulladder.v) | `.v` | 0.8 KB | 40 | `efc828f0` |
| 56 | [`coursework/taklif1/Q1/sources_1/new/fulladder4.v`](coursework/taklif1/Q1/sources_1/new/fulladder4.v) | `.v` | 0.9 KB | 38 | `a039837c` |
| 57 | [`coursework/taklif1/Q1/sources_1/new/halfadder.v`](coursework/taklif1/Q1/sources_1/new/halfadder.v) | `.v` | 0.8 KB | 42 | `3483ca3f` |
| 58 | [`coursework/taklif1/Q1/sources_1/new/mux2x1.v`](coursework/taklif1/Q1/sources_1/new/mux2x1.v) | `.v` | 0.8 KB | 41 | `efb6b3da` |
| 59 | [`coursework/taklif1/Q1/sources_1/new/mux4x1.v`](coursework/taklif1/Q1/sources_1/new/mux4x1.v) | `.v` | 0.7 KB | 38 | `760a2a51` |
| 60 | [`coursework/taklif1/Q1/sources_1/new/mux4x1_4b.v`](coursework/taklif1/Q1/sources_1/new/mux4x1_4b.v) | `.v` | 0.9 KB | 36 | `f300191d` |
| 61 | [`coursework/taklif1/Q2/sim_1/new/tb_comp_2bit.v`](coursework/taklif1/Q2/sim_1/new/tb_comp_2bit.v) | `.v` | 3.0 KB | 98 | `827b3bc3` |
| 62 | [`coursework/taklif1/Q2/sim_1/new/tb_comp_4bit.v`](coursework/taklif1/Q2/sim_1/new/tb_comp_4bit.v) | `.v` | 1.2 KB | 55 | `764298ad` |
| 63 | [`coursework/taklif1/Q2/sources_1/new/comp_2bit.v`](coursework/taklif1/Q2/sources_1/new/comp_2bit.v) | `.v` | 0.7 KB | 35 | `8e8e8f29` |
| 64 | [`coursework/taklif1/Q2/sources_1/new/comp_4bit.v`](coursework/taklif1/Q2/sources_1/new/comp_4bit.v) | `.v` | 0.9 KB | 41 | `eb32bd4d` |
| 65 | [`coursework/taklif1/Q3/sim_1/new/tb_sort_4_nums.v`](coursework/taklif1/Q3/sim_1/new/tb_sort_4_nums.v) | `.v` | 2.0 KB | 68 | `d1c4c5b8` |
| 66 | [`coursework/taklif1/Q3/sources_1/new/sort_4_nums.v`](coursework/taklif1/Q3/sources_1/new/sort_4_nums.v) | `.v` | 1.3 KB | 52 | `5aebeb0c` |
| 67 | [`coursework/taklif1/Q4/sim_1/new/tb_UpperToLower.v`](coursework/taklif1/Q4/sim_1/new/tb_UpperToLower.v) | `.v` | 3.0 KB | 97 | `cae35388` |
| 68 | [`coursework/taklif1/Q4/sources_1/new/UpperToLower.v`](coursework/taklif1/Q4/sources_1/new/UpperToLower.v) | `.v` | 0.6 KB | 35 | `38a6d28d` |
| 69 | [`coursework/taklif1/Q5/sim_1/new/tb_ClockDivider.v`](coursework/taklif1/Q5/sim_1/new/tb_ClockDivider.v) | `.v` | 1.1 KB | 57 | `544a8631` |
| 70 | [`coursework/taklif1/Q5/sources_1/new/ClockDivider.v`](coursework/taklif1/Q5/sources_1/new/ClockDivider.v) | `.v` | 1.5 KB | 73 | `9910b1ad` |
| 71 | [`coursework/taklif1/Q6/sim_1/new/tb_HammingDistance.v`](coursework/taklif1/Q6/sim_1/new/tb_HammingDistance.v) | `.v` | 2.5 KB | 119 | `492a16d6` |
| 72 | [`coursework/taklif1/Q6/sources_1/new/HammingDistance.v`](coursework/taklif1/Q6/sources_1/new/HammingDistance.v) | `.v` | 1.9 KB | 76 | `872936b8` |
| 73 | [`coursework/taklif1/Report.pdf`](coursework/taklif1/Report.pdf) | `.pdf` | 349.6 KB | bin | `b8be328d` |
| 74 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | 3.3 KB | 55 | `90d301f1` |
| 75 | [`lab1/constrs_1/new/CONDITIONS.xdc`](lab1/constrs_1/new/CONDITIONS.xdc) | `.xdc` | 0.5 KB | 8 | `5f18e6f7` |
| 76 | [`lab1/sources_1/bd/design_1/design_1.bd`](lab1/sources_1/bd/design_1/design_1.bd) | `.bd` | 19.3 KB | bin | `2f041628` |
| 77 | [`lab1/sources_1/bd/design_1/hdl/design_1_wrapper.v`](lab1/sources_1/bd/design_1/hdl/design_1_wrapper.v) | `.v` | 2.8 KB | 116 | `fef8b0ee` |
| 78 | [`lab1/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl`](lab1/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl) | `.tcl` | 16.8 KB | 365 | `f4a1773e` |
| 79 | [`lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_auto_pc_0/sim/design_1_auto_pc_0_stub.sv) | `.sv` | 10.0 KB | 261 | `ed3d2ec7` |
| 80 | [`lab1/sources_1/bd/design_1/ip/design_1_axi_gpio_0_0/design_1_axi_gpio_0_0.xdc`](lab1/sources_1/bd/design_1/ip/design_1_axi_gpio_0_0/design_1_axi_gpio_0_0.xdc) | `.xdc` | 2.1 KB | 47 | `5e9e5e5d` |
| 81 | [`lab1/sources_1/bd/design_1/ip/design_1_axi_gpio_0_0/design_1_axi_gpio_0_0_board.xdc`](lab1/sources_1/bd/design_1/ip/design_1_axi_gpio_0_0/design_1_axi_gpio_0_0_board.xdc) | `.xdc` | 0.1 KB | 2 | `7ad209b6` |
| 82 | [`lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc`](lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila.xdc) | `.xdc` | 21.8 KB | 103 | `9444516b` |
| 83 | [`lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc`](lab1/sources_1/bd/design_1/ip/design_1_ila_0_0/ila_v6_2/constraints/ila_impl.xdc) | `.xdc` | 7.4 KB | 30 | `2fb4f5ac` |
| 84 | [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0.xdc`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0.xdc) | `.xdc` | 18.7 KB | 344 | `d725443b` |
| 85 | [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/ps7_init.tcl`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/ps7_init.tcl) | `.tcl` | 26.0 KB | 643 | `c693f68d` |
| 86 | [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.sv) | `.sv` | 36.9 KB | 1117 | `50cef778` |
| 87 | [`lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv`](lab1/sources_1/bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0_stub.sv) | `.sv` | 10.8 KB | 270 | `0e5cdc7e` |
| 88 | [`lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0.xdc`](lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0.xdc) | `.xdc` | 2.2 KB | 49 | `39846179` |
| 89 | [`lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0_board.xdc`](lab1/sources_1/bd/design_1/ip/design_1_rst_ps7_0_50M_0/design_1_rst_ps7_0_50M_0_board.xdc) | `.xdc` | 0.1 KB | 2 | `7ad209b6` |
| 90 | [`lab1/sources_1/bd/design_1/sim/design_1.v`](lab1/sources_1/bd/design_1/sim/design_1.v) | `.v` | 40.9 KB | 927 | `076e8632` |
| 91 | [`lab1/sources_1/bd/design_1/synth/design_1.v`](lab1/sources_1/bd/design_1/synth/design_1.v) | `.v` | 40.9 KB | 927 | `076e8632` |
| 92 | [`LICENSE`](LICENSE) | `—` | 1.1 KB | bin | `866df8cf` |

---

## Simulation, Synthesis & Hardware Bring-Up Playbook

### Behavioral Simulation (Vivado `xsim`)
```tcl
# 1. Create project targeting your Xilinx device (e.g., xc7z020clg400-2)
create_project sim_work ./sim_work -part xc7z020clg400-2 -force

# 2. Add design sources, testbenches, and constraints from this repository
# 3. Set the desired testbench module as top in sim_1
update_compile_order -fileset sim_1

# 4. Launch behavioral simulation and run to completion
launch_simulation
run all
```

### Synthesis, Implementation & Bitstream Flow
```tcl
launch_runs synth_1 -jobs 4
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
open_run impl_1
report_timing_summary -file timing_summary.rpt
report_drc -file drc_report.rpt
report_utilization -file utilization.rpt
```

### Engineering Best Practices & Verification Checklist
- [x] Auto-generated Vivado build folders (`.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/`) excluded via `.gitignore`.
- [x] Clock constraints (`create_clock`) and I/O standards (`LVCMOS33` / `TMDS_33`) separated cleanly in `.xdc` files.
- [x] Testbenches kept alongside RTL designs for repeatable behavioral verification.
- [x] SHA-256 digests recorded for every tracked artifact for reproducibility and integrity audits.

### Troubleshooting Guide
| Symptom | Likely Root Cause | Resolution |
| --- | --- | --- |
| `ZPS7-1` DRC warning | Pure-PL Zynq-7000 design without ARM PS7 block | Safe to ignore for JTAG-only PL programming; instantiate PS7 if booting from SD/QSPI. |
| Missing IP core warning | Third-party IP (e.g., Digilent `rgb2dvi`) not bundled | Add the licensed IP repository path in **Project Settings → IP → Repository**. |
| Simulation timeout / flat output | `LOCKED` or active-low reset not released | Verify reset polarity and PLL lock wait window in the testbench. |
| Timing slack negative | High fanout or unpipelined combinational path | Inspect failing paths with `report_timing -npaths 10` and add pipeline registers. |

---

## Author & License

**MohammadSadegh Ghasemi** — Isfahan University of Technology (IUT)  
GitHub: [`@mohammas3983`](https://github.com/mohammas3983) • Licensed under the [MIT License](LICENSE).
