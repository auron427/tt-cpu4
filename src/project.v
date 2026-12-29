module tt_um_auron427_cpu4 (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire ena,
    input  wire clk,
    input  wire rst_n
);

wire [3:0] out;
wire halted;

cpu core (
    .clk(clk),
    .rst(~rst_n),
    .out(out),
    .halted(halted)
);

assign uo_out  = {3'b000, halted, out};
assign uio_out = 8'b0;
assign uio_oe  = 8'b0;

wire _unused = &{ena, ui_in, uio_in, 1'b0};

endmodule
