# 🔄 Serial-to-Parallel Converter

**Basic Verilog exercise** for converting serial data stream to parallel output.

## 📊 Module Description

The `serial_to_parallel` module converts incoming serial data to configurable-width parallel output.

### 🔌 Ports:
- `clk` - Clock signal
- `rst` - Reset signal (active high)
- `serial_in` - Serial data input
- `load` - Load enable signal
- `parallel_out[WIDTH-1:0]` - Parallel output (default 8-bit)
- `data_valid` - Output data valid flag

### ⚙️ Operation:

- Configurable WIDTH parameter (default 8)
- MSB_FIRST parameter selects bit order
- Serial data shifted into internal register when load is active
- `data_valid` goes high when WIDTH bits collected
- Counter tracks number of bits received

## 📁 Project Files

Ready for implementation:
- `serial_to_parallel.v` - Main module
- `serial_to_parallel_tb.v` - Testbench
- `waveforms/` - Simulation results

## 🚀 Simulation

This exercise is designed for Verilog simulators. Refer to your simulation environment documentation.

## ✅ Verification Features

- Serial data shifting verification
- Parallel output correctness
- Reset functionality testing
- Data ready flag validation

## 💡 Notes

- Developed for basic Verilog learning
- Demonstrates shift register concepts
- Includes timing verification
- For other exercises, see [Verilog Exercises](../README.md)
