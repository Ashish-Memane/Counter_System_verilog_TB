# Counter_System_verilog_TB
📖 File Description
File/Folder	Description
env/	Top-level verification environment
counter_env.sv	Connects all verification components
env_lib/	Library of reusable verification components
counter_gen.sv	Generates counter transactions/stimulus
counter_if.sv	Interface connecting DUT and testbench
counter_rd_mon.sv	Read monitor for DUT output observation
counter_rm.sv	Reference model for expected behavior
counter_sb.sv	Scoreboard for result comparison
counter_trans.sv	Transaction class definitions
counter_wr_drv.sv	Driver module to apply stimulus
counter_wr_mon.sv	Monitor for capturing write activity
rtl/	RTL source files of counter design
sim/	Simulation scripts and generated outputs
tb/	Top-level Verilog testbench
counter_tb.v	Main simulation testbench
test/	Testcase and package files
counter_pkg.sv	Package containing shared definitions
counter_test.sv	Testcase implementation
counter_top.sv	Top-level simulation wrapper
⚙️ Verification Architecture

The verification environment follows a modular architecture:

Generator → Driver → DUT → Monitor → Scoreboard
                     ↓
              Reference Model
Components
Generator
Creates randomized or directed transactions
Driver
Sends transactions to DUT through interface
Monitor
Observes DUT signals and captures activity
Reference Model
Predicts expected DUT behavior
Scoreboard
Compares expected vs actual outputs

Counter_System_verilog_TB/
│
├── env/
│   └── counter_env.sv
│
├── env_lib/
│   ├── counter_gen.sv
│   ├── counter_if.sv
│   ├── counter_rd_mon.sv
│   ├── counter_rm.sv
│   ├── counter_sb.sv
│   ├── counter_trans.sv
│   ├── counter_wr_drv.sv
│   └── counter_wr_mon.sv
│
├── rtl/
│
├── sim/
│
├── tb/
│   └── counter_tb.v
│
├── test/
│   ├── counter_pkg.sv
│   ├── counter_test.sv
│   └── counter_top.sv
│
└── README.md





