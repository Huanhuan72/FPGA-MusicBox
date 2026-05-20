`define C4          24'd477782 // 00
`define C4_SHARP    24'd450966 // 01
`define D4          24'd425655 // 02
`define D4_SHARP    24'd410765 // 03
`define E4          24'd379216 // 04
`define F4          24'd357932 // 05
`define F4_SHARP    24'd337843 // 06
`define G4          24'd318881 // 07
`define G4_SHARP    24'd300984 // 08
`define A4          24'd284091 // 09
`define A4_SHARP    24'd268146 // 10
`define B4          24'd253096 // 11
`define C5          24'd238892 // 12
`define C5_SHARP    24'd225481 // 13
`define D5          24'd212828 // 14
`define D5_SHARP    24'd200834 // 15
`define E5          24'd189607 // 16
`define F5          24'd178965 // 17
`define F5_SHARP    24'd168921 // 18
`define G5          24'd159441 // 19
`define G5_SHARP    24'd150492 // 20
`define A5          24'd142045 // 21
`define A5_SHARP    24'd134073 // 22
`define B5          24'd126578 // 23
`define REST        24'd0      // 24

module PitchGenerator (
    input clk, rst,
    input [4:0] pitch,
    output pitch_wave
);
reg [23:0]counter,target_freq;
assign pitch_wave=(counter>(target_freq/2))?1'd1:1'd0;
always @(*) begin
     case(pitch) 
       5'd0:target_freq=`C4;
       5'd1:target_freq=`C4_SHARP;
       5'd2:target_freq=`D4;
       5'd3:target_freq=`D4_SHARP;
       5'd4:target_freq=`E4;
       5'd5:target_freq=`F4;
       5'd6:target_freq=`F4_SHARP;
       5'd7:target_freq=`G4;
       5'd8:target_freq=`G4_SHARP;
       5'd9:target_freq=`A4;
       5'd10:target_freq=`A4_SHARP;
       5'd11:target_freq=`B4;
       5'd12:target_freq=`C5;
       5'd13:target_freq=`C5_SHARP;
       5'd14:target_freq=`D5;
       5'd15:target_freq=`D5_SHARP;
       5'd16:target_freq=`E5;
       5'd17:target_freq=`F5;
       5'd18:target_freq=`F5_SHARP;
       5'd19:target_freq=`G5;
       5'd20:target_freq=`G5_SHARP;
       5'd21:target_freq=`A5;
       5'd22:target_freq=`A5_SHARP;
       5'd23:target_freq=`B5;
       5'd24:target_freq=`REST;
       default:target_freq=`REST;
    endcase
end
always @(posedge clk or posedge rst) begin
    if (rst||counter>=target_freq) begin
        counter <= 24'd0;
    end 
    else begin
        counter <= counter+24'd1;
    end
end
endmodule