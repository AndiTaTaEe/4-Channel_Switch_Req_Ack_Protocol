module testbench;

localparam FIFO_DEPTH = 8;
wire clk_i_wire;
wire rst_i_wire;
//interfata de intrare 
wire req_i_wire;
wire [9:0] data_i_wire;
wire ack_o_wire;
//interfetele de iesire 
wire [3:0] ack_i_wire;
wire [3:0] req_o_wire;
wire [3:0][9:0] data_o_wire;


clock_gen clk_gen_inst(
    .clk_o(clk_i_wire),
    .rst_o(rst_i_wire),
    .req_o(req_i_wire),  
    .data_o(data_i_wire), 
    .ack_i(ack_o_wire),   
    .ack_o(ack_i_wire)
);


switch_module #(FIFO_DEPTH) switch_module_inst(
    .clk_i(clk_i_wire),
    .rst_i(rst_i_wire),
    //interfata de intrare  
    .req_i(req_i_wire),
    .data_i(data_i_wire),
    .ack_o(ack_o_wire),
    //interfata de iesire
    .ack_i(ack_i_wire),
    .req_o(req_o_wire),
    .data_o(data_o_wire)
);

endmodule