module ALU(
input [3:0] A,
input [3:0] B,
input [2:0] opcode,
output reg [3:0] result,
output reg carry,
output reg zero,
output reg overflow
);

reg [4:0] temp;

always @(*) begin

carry = 0;
overflow = 0;

case(opcode)

3'b000: begin
temp = A + B;
result = temp[3:0];
carry = temp[4];
overflow = (A[3] == B[3]) && (result[3] != A[3]);
end

3'b001: begin
temp = A - B;
result = temp[3:0];
carry = temp[4];
overflow = (A[3] != B[3]) && (result[3] != A[3]);
end

3'b010: result = A & B;

3'b011: result = A | B;

3'b100: result = A ^ B;

3'b101: result = A << 1;

3'b110: result = A >> 1;

default: result = 4'b0000;

endcase

zero = (result == 4'b0000);

end

endmodule


