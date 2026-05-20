`define MINIMUM_BEAT 21'd1302084 // 120bpm, 1/48 beat
 //`define MINIMUM_BEAT 5 // Only used when running NoteTimer_tb

module Metronome (
  input clk,
  input rst,
  input trigger,
  input note_end,
  output basic_tempo
);
parameter IDLE=1'd0, Count=1'd1;
reg cs, ns;
reg [20:0] counter;
assign basic_tempo = (counter==`MINIMUM_BEAT);
always @(posedge clk or posedge rst) begin
    if (rst) begin
        cs <= IDLE;
    end else begin
        cs <= ns;
    end
end
always @(*) begin
    if (cs==IDLE) begin
        if (trigger==1'd1) ns = Count;
        else ns = IDLE;
    end else begin
        if (note_end==1'd1) ns = IDLE;
        else ns = Count;
    end
end
always @(posedge clk or posedge rst) begin // counter
    if (rst) begin
        counter <= 21'd0;
    end else if (cs==Count) begin
        counter <= (counter==`MINIMUM_BEAT) ? 21'd0 : counter + 21'd1;
    end
end
endmodule
