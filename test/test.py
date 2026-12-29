import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

@cocotb.test()
async def test_cpu_program(dut):
    cocotb.start_soon(Clock(dut.clk, 100, unit="ns").start())

    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0

    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1

    await ClockCycles(dut.clk, 100)

    result = int(dut.uo_out.value)

    assert result == 28, (
        f"Expected halted=1 and out=12 (28), got {result}"
    )
