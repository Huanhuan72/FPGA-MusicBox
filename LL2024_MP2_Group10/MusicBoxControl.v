module MusicBoxControl (
  input clk,
  input rst,
  input note_end,
  output trigger,
  output reg[7:0] addr
);

parameter Initial=2'd0, Trigger=2'd1,Play=2'd2;
reg [1:0]cs;
reg pre;
assign trigger=(cs==Trigger);

always @(posedge clk or posedge rst) begin

  if (rst) begin
        cs <= Initial;
         addr<=8'd0;
    end
  else if(cs==Initial)begin
        cs<=Trigger;
  end
  else if(note_end==1&& cs==2'd2)begin
        cs<=Trigger;
         addr<=addr+8'd1;
     end
  else
    cs<=Play;
end
endmodule
