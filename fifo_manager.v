module fifo_manager
#(parameter FIFO_DEPTH = 6)
(
    input wr_i,
    input rd_i,
    input clk_i,
    input reset_i,
    output reg [FIFO_DEPTH-1:0] wr_cnt_o,
    output reg [FIFO_DEPTH-1:0] rd_cnt_o,
    output reg fifo_full_o,
    output reg fifo_empty_o
);

reg [FIFO_DEPTH-1:0] no_of_elements;
reg fifo_full_aux;
reg fifo_empty_aux;


//write_count logic
always @(posedge clk_i or negedge reset_i) begin
    if(~reset_i) begin
        wr_cnt_o <= 3'b000;
    end else if (wr_i && (no_of_elements < FIFO_DEPTH)) begin
        wr_cnt_o <= (wr_cnt_o + 1'b1)% FIFO_DEPTH ;
    end else begin
        wr_cnt_o <= wr_cnt_o;
    end
end

//read_count logic
always @(posedge clk_i or negedge reset_i) begin
    if(~reset_i) begin
        rd_cnt_o <= 3'b000;
    end else if (rd_i && !fifo_empty_aux) begin
        rd_cnt_o <= (rd_cnt_o + 1'b1)%FIFO_DEPTH ;
    end else begin
        rd_cnt_o <= rd_cnt_o;
    end 
end

//no_of_elements logic
always @(posedge clk_i or negedge reset_i) begin
    if(~reset_i) begin
        no_of_elements <= 0;
    end else if (!rd_i && wr_i && (no_of_elements != FIFO_DEPTH)) begin // avem scriere valida, si nu avem citire valida
        no_of_elements <= no_of_elements + 1'b1;
    end else if (!wr_i && rd_i && (no_of_elements != 0)) begin // avem scriere invalida si citire valida
        no_of_elements <= no_of_elements - 1'b1;
    end else begin
        no_of_elements <= no_of_elements;
    end
end

//fifo_empty_aux logic
assign fifo_empty_aux = (no_of_elements == 0);

//fifo_empty logic
always @(posedge clk_i or negedge reset_i) begin
    if(~reset_i) begin
        fifo_empty_o <= 1'b1;
    end else
        fifo_empty_o <= fifo_empty_aux;
end

//fifo_full_aux logic
assign fifo_full_aux = (wr_cnt_o == rd_cnt_o) && (no_of_elements != 0);


//fifo_full logic
always @(posedge clk_i or negedge reset_i) begin
    if(~reset_i) begin
        fifo_full_o <= 1'b0;
    end else 
        fifo_full_o <= fifo_full_aux;
end

endmodule