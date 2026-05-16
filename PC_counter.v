module PC_counter(PC_next,clk,rst,PC);
input rst;
input clk;
input [31:0]PC_next;
output reg [31:0]PC;



always@(posedge clk)
begin
  if(rst ==1'b0)
  begin
  PC <=32'h00000000;
  end

  else
  begin
  PC <= PC_next;
  end
end
endmodule












// module counter(in,count, clk,rst);
// input rst;
// input clk;
// input in;
// output reg [3:0]count ;


// always@(posedge clk)
// begin
// if(rst== 1'b1)
// begin
// count <=4'b0000;
// end


// else

//   begin
//     if(in)
//     begin
//         if( count == 4'b1111)
//         begin
//         count <= 4'b0000;
//         end

//         else
//         begin
//         count <= count+ 1'b1;
//         end

//     end
//   end
// end
// endmodule
