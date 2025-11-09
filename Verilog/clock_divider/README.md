# ⏰ Clock Divider

**Basic Verilog exercise** for clock frequency division using cascaded dividers.

## 📊 Module Description

Multiple clock divider modules: `clk_div_2`, `clk_div_8`, and `div_by_3` variants.

### 🔌 Ports:
- `clk` - Input clock signal
- `rst` - Reset signal (active high)
- `clk_out` - Divided clock output

### ⚙️ Operation:
- **clk_div_2**: Simple divide-by-2 using flip-flop
- **clk_div_8**: Cascaded three clk_div_2 modules (2³ = 8)
- **div_by_3**: More complex odd division
- **div_by_3_50**: 50% duty cycle divide-by-3
- Demonstrates both simple and advanced division techniques

## 📁 Project Files

Ready for implementation:
- `clock_divider.v` - Main module
- `clock_divider_tb.v` - Testbench
- `waveforms/` - Simulation results

## 🚀 Simulation

This exercise is designed for Verilog simulators. Refer to your simulation environment documentation.

## ✅ Verification Features

- Frequency division ratio verification
- Duty cycle measurement
- Phase relationship validation
- Reset functionality testing
- Multiple output synchronization

## 💡 Notes

- Developed for clock management concepts
- Demonstrates counter-based design
- Essential for multi-clock domain systems
- For other exercises, see [Verilog Exercises](../README.md)