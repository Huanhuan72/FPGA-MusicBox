module top (
  input clk,
  input rst,
  output music_box_out
);

wire trigger,note_end;
wire [7:0] addr;
wire [2:0] note_length;
wire [4:0] pitch;

MusicBoxControl m1(
    .clk(clk),
    .rst(rst),
    .note_end(note_end),
    .addr(addr),
    .trigger(trigger)
);

SoundTrack m2(

    .addr(addr),
    .note_length(note_length),
    .pitch(pitch)
);

MusicBoxCore m3(
    .clk(clk),
    .rst(rst),
   .trigger(trigger),
   .note_length(note_length),
   .pitch(pitch),
   .note_end(note_end),
   .note_out(music_box_out)
);
endmodule
