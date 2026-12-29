module cpu(input wire clk, input wire rst,
           output reg [3:0] out, output reg halted);
  reg [3:0]  pc;
  reg [3:0]  r [0:3];
  reg        zflag;
  reg [11:0] ins;

  // program: 3 x 4
  always @* case (pc)
    0: ins = 12'h800;  // LDI r0,0
    1: ins = 12'h843;  // LDI r1,3
    2: ins = 12'h884;  // LDI r2,4
    3: ins = 12'h8C1;  // LDI r3,1
    4: ins = 12'h010;  // ADD r0,r1
    5: ins = 12'h1B0;  // SUB r2,r3
    6: ins = 12'h904;  // JNZ 4
    7: ins = 12'hA00;  // OUT r0
    default: ins = 12'hF00;  // HLT
  endcase

  wire [3:0] op = ins[11:8], imm = ins[3:0];
  wire [1:0] rd = ins[7:6],  rs  = ins[5:4];
  wire [3:0] y;
  wire c, z;

  alu4 alu(.A(r[rd]), .B(r[rs]), .ALU_Sel(op[2:0]),
           .Result(y), .Carry(c), .Zero(z));

  always @(posedge clk) begin
    if (rst) begin
      pc <= 0; zflag <= 0; out <= 0; halted <= 0;
    end else if (!halted) begin
      pc <= pc + 1;
      if (!op[3]) begin r[rd] <= y; zflag <= z; end
      else case (op)
        4'h8: r[rd] <= imm;
        4'h9: if (!zflag) pc <= imm;
        4'hA: out <= r[rd];
        4'hF: begin halted <= 1; pc <= pc; end
        default: ;
      endcase
    end
  end
endmodule
