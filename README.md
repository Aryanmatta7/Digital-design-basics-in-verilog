# Digital Design Basics in Verilog

A collection of Verilog circuits and testbenches exploring how digital hardware is built from smaller blocks. The examples range from a gate-level 2:1 multiplexer to a hierarchical 16-bit adder, with switch-level CMOS models and a cross-coupled NAND latch. Simulations use **Icarus Verilog** and **GTKWave**.

## Design guide

| Topic | Source files | What to look for |
| --- | --- | --- |
| Hierarchical multiplexers | [2:1 mux](mux2to1.v) · [4:1 mux](mux4to1.v) · [16:1 mux](lec10_example1.v) | The 2:1 mux uses NOT, AND, and OR gates. Five 4:1 instances form the 16:1 mux. |
| Arithmetic | [Full-adder cell](ripple_carry_adder2bit.v) · [4-bit adder](adder4_bit.v) · [16-bit adder](16-bit-adder.v) | Follow the carry connections and compare the zero, carry, sign, even-parity, and signed-overflow flags. |
| Sequential logic | [SR latch](SRlatch.v) · [Testbench](SRlatch_tb.v) | Two cross-coupled NAND gates hold one bit. Watch how feedback preserves the output when both inputs return high. |
| Switch-level logic | [CMOS inverter](Cmos_inverter.v) · [NAND](Cmos_NAND.v) · [XOR](Cmos_XOR.v) · [Pseudo-NMOS NOR](Pseudo_NMOS_NOR.v) | Trace which transistor paths conduct for each input combination. |
| CMOS data routing and arithmetic | [2:1 mux](Cmos_2x1mux.v) · [4:1 mux / 1:4 demux](Cmos_4x1mux_1x4demux.v) · [Full adder](Cmos_fa.v) | Compare switch-based signal routing with a full adder split into [sum](Cmos_fa_sum.v) and [carry](Cmos_fa_carry.v) modules. |

## Run the 16:1 multiplexer

From the repository root, run these commands with Icarus Verilog and GTKWave on your PATH. The top-level source includes the smaller mux modules, so these two source files are sufficient.

```sh
iverilog -s muxtest -o mux_demo.vvp lec10_example1.v lec10_example1_tb.v
vvp mux_demo.vvp
gtkwave mux16to1.vcd
```

In GTKWave, add `A`, `S`, and `F` from `muxtest`. The [testbench](lec10_example1_tb.v) holds `A` at `16'h3F0A` and changes the select input every 5 ns. The output follows the selected bit, `F = A[S]`.

| Time | Select | Selected bit | Output |
| --- | --- | --- | --- |
| 5 ns | `0` | `A[0]` | 0 |
| 10 ns | `1` | `A[1]` | 1 |
| 15 ns | `6` | `A[6]` | 0 |
| 20 ns | `C` (12) | `A[12]` | 1 |

The same transitions are visible in the [committed waveform](mux16to1.vcd).

## A carry-propagation case to explore

The [16-bit adder testbench](16-bit-adder-tb.v) includes `16'hFFFE + 16'h0002`. The expected 16-bit sum is `16'h0000` with carry-out `1`. In the current [4-bit block](adder4_bit.v), the first full-adder cell takes a fixed carry-in of `1'b0`, so each group of four bits ignores the carry from the previous group. Inspecting this vector shows exactly where the expected and implemented sums diverge.

```sh
iverilog -s alutest -o adder_demo.vvp 16-bit-adder.v 16-bit-adder-tb.v
vvp adder_demo.vvp
gtkwave adder16_bit.vcd
```
