# 🔄 Parallel-to-Serial Converter Testbench

SystemVerilog verification exercise for a parallel-to-serial converter module.

## 📊 Module Description

The `parallel_to_serial` module converts parallel data (8-bit) to serial output.

### 🔌 Ports:
- `clk` - Clock signal
- `rstn` - Active low reset  
- `load` - Load new data signal
- `parallel_in[7:0]` - 8-bit parallel input
- `serial_out` - Serial output

### ⚙️ Operation:
- When `load` is active, parallel data is loaded into shift register
- Each clock cycle, data shifts right and LSB appears on `serial_out`

## 📁 Project Files

- `parallel_to_serial.sv` - Design Under Test (DUT)
- `intf_PTS.sv` - SystemVerilog interface with clocking blocks
- `my_classes.sv` - Testbench classes
- `tb.sv` - Main testbench

## 🚀 Simulation

This testbench is designed for SystemVerilog simulators. Refer to your specific simulation environment documentation for compilation and execution commands.

## ✅ Verification Features

- Basic parallel-to-serial conversion functionality
- Reset testing
- New data loading verification
- Clocking blocks for synchronization

## 📊 Waveform Results

Waveform screenshots are included to demonstrate expected simulation behavior and help verify correct implementation.

## 📋 Git Repository Notes

- Simulation log files are preserved to show test results
- Waveform databases may be included for reference
- No temporary simulation files are tracked

## 💡 Notes

- Developed and tested using Cadence tools
- Module uses internal shift register
- Output resets when `rstn` inactive
- Implementation includes comment about more standard approach