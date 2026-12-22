# Project 01: Timing Closure of a Pipelined MAC Datapath (Sky130)

## 1. Architecture Overview
- **Top Module:** `mac_top` (Signed 16x16 Multiply-Accumulate with 40-bit Accumulator + 8 Overflow Guard Bits)
- **I/O Interface:** 77 total pins (`clk`, `rst_n`, `en`, `clr_acc`, `a[15:0]`, `b[15:0]`, `mac_out[39:0]`, `valid_out`)
- **Technology / PDK:** SkyWater 130nm (`sky130A` / `sky130_fd_sc_hd`)
- **Macros:** 0 (Pure standard-cell datapath block)

## 2. Baseline vs. Improvement Comparison

| Metric | Baseline Run (`mac_baseline`) | Improvement Run (`mac_improved`) |
| :--- | :--- | :--- |
| **Pipeline Structure** | 3-Stage MAC (Single-cycle 16x16 multiplier) | 4-Stage Balanced MAC (Split partial-product multiplier) |
| **Clock Period / Freq** | `4.50 ns` (`222.2 MHz`) | `4.80 ns` (`208.3 MHz`) |
| **Setup WNS** | `-1.24 ns` (VIOLATED) | `0.00 ns` (`+0.03 ns` slack — MET) |
| **Setup TNS** | `-23.76 ns` (23 violating endpoints) | `0.00 ns` (0 violating endpoints — MET) |
| **Hold Slack** | `+0.33 ns` (MET) | `+0.30 ns` (MET) |
| **Design Area & Util.** | `18,802 um^2` (`64%`) | `20,348 um^2` (`68%`) |
| **Die Area (`X x Y`)** | `175.0 um x 175.0 um` | `185.235 um x 185.235 um` |
| **Power & IR Drop** | `0.01%` IR drop | `3.39 mW` (`0.03%` VDD / `0.02%` VSS drop) |
| **Sky130 DRC (`sky130A_mr.drc`)** | — | `0` DRC violations (Signoff Clean) |

## 3. Evidence Files Stored in Project Directory
- **RTL Sources:** `rtl/mac_top.v`, `rtl/mult_16x16.v`, `rtl/acc_40bit.v`
- **Testbench & Waveforms:** `tb/mac_tb.v`, `sim/mac_wave.vcd`
- **Configs & Constraints:** `synth/config.mk`, `synth/constraint.sdc`, `synth/config_improved.mk`, `synth/constraint_improved.sdc`
- **STA & PAR Reports:** `reports/baseline/6_finish.rpt`, `reports/improved/6_finish.rpt`
- **Physical Verification (DRC):** `reports/improved/mac_improved_drc.lyrdb` (`0` violations)
- **GDSII Layouts:** `gds/mac_baseline.gds`, `gds/mac_improved.gds`
