

module digit_counter #(
    parameter p_max_value = 10,
    parameter p_bitwidth = $clog2(p_max_value) + 2
) 
( 
    input       i_clk       ,
    input       i_rstn      ,

    input       i_incr_ena   ,


    output [p_bitwidth-1:0] o_val  ,
    output reg              o_overflow,

    input [p_bitwidth - 1: 0] i_max_value

);

    parameter p_bitwith_internal = p_bitwidth + 1;
    localparam dig_value_2 = 7'b1011001;


    reg [7:0] r_sec_low_cnt[5];
    reg [7:0] r_sec_low_cnt1;



    reg [p_bitwith_internal1-1:0] r_sec_low_cnt2;
    reg [p_bitwith_internal2-1:0] r_sec_low_cnt3;

     always @(posedge i_clk or posedge i_rstn) begin
        if (i_rstn) begin
            r_sec_low_cnt <= 0;
            o_overflow <= 1;

        end
        else if (i_sec_det) begin
            o_overflow <= 0;

            if(r_sec_low_cnt == p_max_value) begin
                r_sec_low_cnt <= 0;
            end
            else begin
                r_sec_low_cnt <= r_sec_low_cnt + 1;
            end
        end
    end
    

endmodule


package clock_param_pkg;
    localparam p_high_sec_max_val = 5;
    localparam p_low_sec_max_val = 9;
endpackage

interface if_name ( input i_clk, input i_rstn );

    wire i_incr_ena   ,


    wire [p_bitwidth-1:0] o_val  ,
    wire             o_overflow,

    wire i_max_value

endinterface

//////

always begin
    a = 5;
end

/////


module tb;

    reg clk;
    reg rstn;

    wire sec_low = ;
    wire sec_high;
    wire sec_det;

    wire sec_low_val;
    wire sec_high_val;
    wire sec_low_ovf;

    import clock_param_pkg::*;
    `include "name_of_file.svh"
    `define LOW_SEC_MAX_VAL dfsdafd



    initial begin
        clk = 5;
        forever #5us clk = ~clk;
    end


    digit_counter #(
        .p_max_value    (p_low_sec_max_val)
    ) u_digit_seq_low (
        .i_clk          ( clk           ),
        .i_rstn         ( rstn          ),

        .i_incr_ena     ( sec_det       ),


        .o_val          ( sec_low_val   ),
        .o_overflow     ( sec_low_ovf   )
    );

    digit_counter #(
        .p_max_value    (p_high_sec_max_val)
    ) u_digit_seq_high (
        .i_clk          ( clk           ),
        .i_rstn         ( rstn          ),

        .i_incr_ena     ( sec_low_ovf   ),


        .o_val          ( sec_high_val   ),
        .o_overflow     ( sec_high_ovf   )
    );

    digit_counter #(
        .p_bitwidth(4)
    ) tmp (
        .i_clk          ( clk           ),
        .i_rstn         ( rstn          ),

        .i_max_value    ( max_value     ),

        .i_incr_ena     ( sec_low_ovf   ),

        .o_val          ( sec_high_val   ),
        .o_overflow     (                )
    );


    always begin
        
    end

endmodule








// Code your testbench here
// or browse Examples
module tb;
    
  reg clk;
  reg rstn;
  
  initial begin
    clk = 1;
    forever #1us clk = ~clk;
  end
  
  initial begin
    rstn = 1;
    #20us rstn = 0;
    #20us rstn = 1;
  end
  
  
  watch u_watch(i_clk, rstn);
  
endmodule

// Code your design here
module watch(input i_clk, input i_rstn)
  
  reg [4:0] tmp;
  
  always @(posedge i_clk or negedge i_rstn) begin
    if(~i_rstn) begin
        tmp <= tmp + 0;
    end
    else begin
        tmp <= tmp + 1;
    end
  end
  
endmodule 