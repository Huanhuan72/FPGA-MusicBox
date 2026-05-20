module NoteTimer (
  input clk,
  input rst,
  input trigger,
  input basic_tempo,
  input [2:0] note_length,
  output note_end,
  output note_enable
);

parameter Idle=2'd0, CountDuration=2'd1,UnitRest=2'd2,NotifyEnd=2'd3;
reg [1:0]cs, ns;
reg [7:0]count, NoteDuration ;
assign note_end = (cs==2'd3);
assign note_enable = (cs==2'd1);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        cs <= Idle;
        //ns<= CountDuration;
    end else begin
        cs <= ns;
    end
end

always @(posedge clk or posedge rst) begin
    if (rst||cs==Idle) begin
        count <= 8'd0 ;
        ns<= CountDuration;
    end
    else if (cs==CountDuration) begin
        if(basic_tempo==1'd1&& (count+8'd1)<NoteDuration)begin
        count <=  count + 8'd1;
        ns<= ns;
        end
        else if(basic_tempo==1'd1&& (count+ 8'd1)>=NoteDuration) begin
        ns<=UnitRest;

        end
        else begin
        count <=  count;
        ns<= ns;
        end
    end
    else if (cs==UnitRest) begin
        count <= 8'd0 ;
        if(basic_tempo==1)
        ns<=NotifyEnd;
        else
        ns<=ns;
    end
    else if (cs==NotifyEnd) begin
        ns<=Idle;
    end
    
end
always @(*) begin
     case(note_length)
    3'd0:NoteDuration=8'd11;
    3'd1:NoteDuration=8'd15;
    3'd2:NoteDuration=8'd23;
    3'd3:NoteDuration=8'd47;
    3'd4:NoteDuration=8'd71;
    3'd5:NoteDuration=8'd95;
    3'd6:NoteDuration=8'd143;
    3'd7:NoteDuration=8'd191;
    default:NoteDuration=8'd191;
    endcase
end
endmodule
