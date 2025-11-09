# ⚡ Edge Detector

**Basic Verilog exercise** for detecting signal edges with configurable edge type.

## 📊 Module Description

The `edge_detector` module detects either rising or falling edges based on parameter.

### 🔌 Ports:
- `clk` - Clock signal
- `rst` - Reset signal (active high)
- `signal` - Input signal to monitor
- `pulse` - Edge detected output pulse

### ⚙️ Operation:
- EDGE_TYPE parameter: 1 for rising edge, 0 for falling edge
- Uses previous signal state for comparison
- Generates single clock pulse when edge detected
- Simple and efficient edge detection logic

## 📁 Project Files

Ready for implementation:
- `edge_detector.v` - Main module
- `edge_detector_tb.v` - Testbench
- `waveforms/` - Simulation results

## 🚀 Simulation

This exercise is designed for Verilog simulators. Refer to your simulation environment documentation.

## ✅ Verification Features

- Rising edge detection verification
- Falling edge detection verification
- Pulse width validation (single clock)
- Reset functionality testing
- Multiple edge scenarios

## 💡 Notes

- Developed for digital signal processing concepts
- Demonstrates synchronous edge detection
- Important for control logic applications
- For other exercises, see [Verilog Exercises](../README.md)
