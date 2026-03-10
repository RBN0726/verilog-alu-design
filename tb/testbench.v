module testbench;

reg [3:0] A;
reg [3:0] B;
reg [2:0] opcode;

wire [3:0] result;
wire carry;
wire zero;
wire overflow;

ALU uut(
.A(A),
.B(B),
.opcode(opcode),
.result(result),
.carry(carry),
.zero(zero),
.overflow(overflow)
);

initial begin

$dumpfile("dump.vcd");
$dumpvars(0,testbench);

A = 4'b0101;
B = 4'b0011;

opcode = 3'b000; #10;
opcode = 3'b001; #10;
opcode = 3'b010; #10;
opcode = 3'b011; #10;
opcode = 3'b100; #10;
opcode = 3'b101; #10;
opcode = 3'b110; #10;

$finish;

end

endmodule

