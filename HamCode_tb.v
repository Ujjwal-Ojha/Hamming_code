module HamCode_tb();

    reg [3:0] data_in_encoder;
    wire [6:0] data_out_encoder;
    wire [2:0] syndrome;
    wire error;
    wire [6:0] corrected_code;
    wire [3:0] data_out_decoded;
    wire [6:0] data_temp;

    assign data_temp = data_out_encoder ^ 7'b0001000; // Introduce a single-bit error in the codeword

    HamCode_encoder dut (data_in_encoder, data_out_encoder);
    HamCode_decoder dut2 (data_temp, data_out_decoded, syndrome, error, corrected_code);

    initial begin
        data_in_encoder = 4'b1011;
        #5;
        $display("The value of data_out_encoder is %b", data_out_encoder);
        $display("The value of data_in_encoder is %b", data_in_encoder);
        $display("The value of syndrome is %b", syndrome);
        $display("The value of error is %b", error);
        $display("The value of corrected_code is %b", corrected_code);
        $display("The value of data_out_decoded is %b", data_out_decoded);
        $display("The value of data_temp is %b", data_temp);

    end
    
endmodule

