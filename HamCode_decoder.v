module HamCode_decoder (
	input [6:0] data_in,
	output [3:0] data_out,
	output [2:0] syndrome,
	output error_detected,
	output [6:0] corrected_code
);

	wire s1, s2, s3;
	wire d1, d2, d3, d4, p1, p2, p3;

	reg [6:0] corrected;
	assign {d4,d3,d2,p3,d1,p2,p1} = data_in;

	assign s1 = data_in[0] ^ data_in[2] ^ data_in[4] ^ data_in[6];
	assign s2 = data_in[1] ^ data_in[2] ^ data_in[5] ^ data_in[6];
	assign s3 = data_in[3] ^ data_in[4] ^ data_in[5] ^ data_in[6];

	assign syndrome = {s3, s2, s1};

	always @(* ) begin
		corrected = data_in;
		case (syndrome)
			3'b001: corrected[0] = data_in[0] ^ 7'b0000001;
			3'b010: corrected[1] = data_in[1] ^ 7'b0000010;
			3'b011: corrected[2] = data_in[2] ^ 7'b0000100;
			3'b100: corrected[3] = data_in[3] ^ 7'b0001000;
			3'b101: corrected[4] = data_in[4] ^ 7'b0010000;
			3'b110: corrected[5] = data_in[5] ^ 7'b0100000;
			3'b111: corrected[6] = data_in[6] ^ 7'b1000000;
			default: corrected = data_in;
		endcase
	end

	assign corrected_code = corrected;
	assign data_out = {corrected[6], corrected[5], corrected[4], corrected[2]};
	assign error_detected = |syndrome;

endmodule

// // Hamming (7,4) decoder.
// // Bit 0 is codeword position 1 and bit 6 is codeword position 7.
// module HamCode_decoder (
// 	input  wire [6:0] codeword,
// 	output wire [3:0] data,
//     output reg [2:0] syndrome,
// 	output wire error
// );
// 	reg [6:0] corrected;

// 	always @* begin
// 		syndrome[0] = codeword[0] ^ codeword[2] ^ codeword[4] ^ codeword[6];
// 		syndrome[1] = codeword[1] ^ codeword[2] ^ codeword[5] ^ codeword[6];
// 		syndrome[2] = codeword[3] ^ codeword[4] ^ codeword[5] ^ codeword[6];

// 		corrected = codeword;
// 		if (syndrome != 3'b000)
// 			corrected[syndrome - 3'b001] = ~corrected[syndrome - 3'b001];
// 	end

// 	assign data  = {corrected[6], corrected[5], corrected[4], corrected[2]};
// 	assign error = |syndrome;

// endmodule
