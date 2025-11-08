# 🚌 APB Protocol UVM Testbench

Advanced verification exercise for APB (Advanced Peripheral Bus) protocol using UVM methodology.

## 📊 Project Description

This project contains a complete verification environment for APB protocol including:
- UVM Agent with Master and Slave drivers
- Monitor for bus communication monitoring
- Sequencer and Sequences for test scenario generation
- Complete Environment with clock and reset handling

## 📂 Project Structure

### 📁 sv/ - UVM Files
- `apb_pkg.sv` - Main package
- `apb_if.sv` - APB interface
- `apb_packet.sv` - Transaction class
- `apb_monitor.sv` - Monitor component
- `apb_sequencer.sv` - Sequencer
- `apb_seq.sv` - Sequences
- `apb_master_driver.sv` - Master driver
- `apb_slave_driver.sv` - Slave driver
- `apb_agent.sv` - Agent component
- `apb_env.sv` - Environment

### 📁 clock_and_reset/ - Clock and Reset Management
- `sv/` - UVM files for clock and reset
- `tb/` - Testbench for clock and reset verification

### 📁 tb/ - Testbench
- `run.f` - Run file
- `tb_top.sv` - Top level testbench
- `hw_top.sv` - Hardware top
- `apb_slave.sv` - DUT slave
- `clkgen.sv` - Clock generator
- `apb_test_lib.sv` - Test library

## 🚀 Simulation

This testbench includes a `run.f` file for compilation. Refer to your simulation environment documentation for execution commands.

## ⚙️ Run Parameters

- `+UVM_TESTNAME=simple_test` - Test selection
- `+UVM_VERBOSITY=UVM_LOW` - Verbosity level
- `-64` - 64-bit mode

## ✅ Verification Features

- ✅ Complete APB protocol verification
- ✅ Master and Slave transactions
- ✅ Automatic bus monitoring
- ✅ Clock and reset management
- ✅ Full UVM methodology
- ✅ Configurable test environment

## 📜 APB Protocol

APB is a simple protocol for connecting peripherals in SoC systems:
- Address phase and Access phase
- Read/Write operations support
- Error handling
- Wait states support

## 📊 Waveform Results

Waveform screenshots and databases are included to demonstrate:
- APB protocol transactions
- Master-slave communication
- Clock and reset behavior
- Test sequence execution

## 📋 Git Repository Notes

- Simulation logs (*.log, *.history) are preserved to show test results
- Waveform databases (*.shm, *.trn) demonstrate successful runs
- Xcelium build directories contain compilation artifacts

## 💡 Notes

- Developed and tested using Cadence Xcelium simulator
- Project requires UVM library
- Configured for AWS labs environment (64-bit)
- Includes ready-to-run configuration files