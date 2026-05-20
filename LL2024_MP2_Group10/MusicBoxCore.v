module MusicBoxCore (
  input clk,
  input rst,
  input trigger,
  input [4:0] pitch,
  input [2:0] note_length,
  output note_out,
  output note_end
);

wire basic_tempo,pitch_wave,note_enable,note_end;
assign note_out=(pitch_wave&&note_enable);

PitchGenerator m1(
    .clk(clk),
    .rst(rst),
    .pitch(pitch),
    .pitch_wave(pitch_wave)
);

Metronome m2(
    .clk(clk),
    .rst(rst),
    .trigger(trigger),
    .basic_tempo(basic_tempo),
    .note_end(note_end)
);

NoteTimer m3(
    .clk(clk),
    .rst(rst),
   .trigger(trigger),
   .note_length(note_length),
    .basic_tempo(basic_tempo),
    .note_end(note_end),
    .note_enable(note_enable)
);
endmodule