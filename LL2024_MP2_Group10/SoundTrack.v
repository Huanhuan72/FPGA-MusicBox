module SoundTrack (
  input [7:0] addr,
  output [4:0] pitch,
  output [2:0] note_length
);
reg [7:0]data;
assign note_length[2]=data[7];
assign note_length[1]=data[6];
assign note_length[0]=data[5];
assign pitch[4]=data[4];
assign pitch[3]=data[3];
assign pitch[2]=data[2];
assign pitch[1]=data[1];
assign pitch[0]=data[0];
// Nokia 3310
always @(*) begin
/*
  case(addr % 13)
    8'd0:    data = 8'h30;
    8'd1:    data = 8'h2E;
    8'd2:    data = 8'h46;
    8'd3:    data = 8'h48;
    8'd4:    data = 8'h2D;
    8'd5:    data = 8'h2B;
    8'd6:    data = 8'h42;
    8'd7:    data = 8'h44;
    8'd8:    data = 8'h2B;
    8'd9:    data = 8'h29;
    8'd10:   data = 8'h41;
    8'd11:   data = 8'h44;
    8'd12:   data = 8'hC9;
    default: data = 0;
  endcase
  */
  case(addr % 42)
    8'd0:    data = 8'h60;
    8'd1:    data = 8'h60;
    8'd2:    data = 8'h67;
    8'd3:    data = 8'h67;
    8'd4:    data = 8'h69;
    8'd5:    data = 8'h69;
    8'd6:    data = 8'hA7;
    8'd7:    data = 8'h65;
    8'd8:    data = 8'h65;
    8'd9:    data = 8'h64;
    8'd10:   data = 8'h64;
    8'd11:   data = 8'h62;
    8'd12:   data = 8'h62;
    8'd13:   data = 8'hA0;
    8'd14:    data = 8'h67;
    8'd15:    data = 8'h67;
    8'd16:    data = 8'h65;
    8'd17:    data = 8'h65;
    8'd18:    data = 8'h64;
    8'd19:    data = 8'h64;
    8'd20:    data = 8'hA2;
    8'd21:    data = 8'h67;
    8'd22:    data = 8'h67;
    8'd23:    data = 8'h65;
    8'd24:   data = 8'h65;
    8'd25:   data = 8'h64;
    8'd26:   data = 8'h64;
    8'd27:   data = 8'hA2;
    8'd28:    data = 8'h60;
    8'd29:    data = 8'h60;
    8'd30:    data = 8'h67;
    8'd31:    data = 8'h67;
    8'd32:    data = 8'h69;
    8'd33:    data = 8'h69;
    8'd34:    data = 8'hA7;
    8'd35:    data = 8'h65;
    8'd36:    data = 8'h65;
    8'd37:    data = 8'h64;
    8'd38:   data = 8'h64;
    8'd39:   data = 8'h62;
    8'd40:   data = 8'h62;
    8'd41:   data = 8'hA0;
    default: data = 0;
  endcase
end

endmodule