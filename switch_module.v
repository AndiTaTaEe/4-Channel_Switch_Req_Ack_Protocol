module switch_module (
    input clk_i,
    input rst_i,
    //interfata de intrare
    input req_i,
    input [9:0] data_i,
    output reg ack_o,
    //interfata de iesire
    output reg [3:0] req_o,
    output reg [3:0][9:0] data_o,
    input [3:0] ack_i
    //valid - req
    //ready - ack

);

parameter FIFO_DEPTH = 6;
wire wr_i;
wire rd_i;
wire [FIFO_DEPTH-1:0] wr_cnt_o;
wire [FIFO_DEPTH-1:0] rd_cnt_o;
wire fifo_full_o;
wire fifo_empty_o;


fifo_manager #(FIFO_DEPTH) fifo_inst (
    .wr_i(wr_i),
    .rd_i(rd_i),
    .clk_i(clk_i),
    .reset_i(rst_i),
    .wr_cnt_o(wr_cnt_o),
    .rd_cnt_o(rd_cnt_o),
    .fifo_full_o(fifo_full_o),
    .fifo_empty_o(fifo_empty_o)
); //instantiere fifo_manasger

reg [FIFO_DEPTH-1:0][9:0] memory; // FIFO_DEPTH locatii, fiecare cu 10 biti de date + 2 biti pentru destinatie

//logica de handshake pentru interfata de intrare
assign wr_i = req_i && ack_o;
assign ack_o = ~fifo_full_o;

//actualizarea semnalului de ack pentru interfata de iesire
always@(posedge clk_i or negedge rst_i) begin
    if(~rst_i) begin
        ack_o <= 1'b0;
    end else
    if (ack_o)
        ack_o <= 1'b0; // daca ack_o = 1, il resetam la 0 in urmatorul ciclu de ceas
        else
    if(req_i == 1 &&  !fifo_full_o) begin
       ack_o <= 1'b1; //daca avem request si fifo nu e plin, facem ack = 1
    end
end

assign rd_i = ack_i[0] | ack_i[1] | ack_i[2] | ack_i[3]; //citim daca oricare dintre canalele de iesire a facut ack

//logica de a scrie date in memorie
always@(posedge clk_i or negedge rst_i) begin
    if(wr_i && !fifo_full_o) begin 
        memory[wr_cnt_o] <= data_i; //daca avem scriere valida si fifo nu e plin, scriem datele in memorie
    end
end


//logica pentru semnalele de request pentru fiecare canal
always@(posedge clk_i or negedge rst_i) begin
    if(~rst_i) begin
        req_o[0] <= 1'b0; 
    end else begin
        if(memory[rd_cnt_o][9:8] == 2'b00 && !fifo_empty_o) begin
            req_o[0] <= 1'b1; //daca destinatia e 00 si fifo nu e gol, facem req pe canalul 0
        end else begin
            req_o[0] <= 1'b0; 
        end
    end
end



always@(posedge clk_i or negedge rst_i) begin
    if(~rst_i) begin
        req_o[1] <= 1'b0; 
    end else begin
        if(memory[rd_cnt_o][9:8] == 2'b01 && !fifo_empty_o) begin
            req_o[1] <= 1'b1; //daca destinatia e 01 si fifo nu e gol, facem req pe canalul 1
        end else begin
            req_o[1] <= 1'b0; 
        end
    end
end

always@(posedge clk_i or negedge rst_i) begin
    if(~rst_i) begin
        req_o[2] <= 1'b0; 
    end else begin
        if(memory[rd_cnt_o][9:8] == 2'b10 && !fifo_empty_o) begin
            req_o[2] <= 1'b1; //daca destinatia e 10 si fifo nu e gol, facem req pe canalul 2
        end else begin
            req_o[2] <= 1'b0; 
        end
    end
end

always@(posedge clk_i or negedge rst_i) begin
    if(~rst_i) begin
        req_o[3] <= 1'b0; 
    end else begin
        if(memory[rd_cnt_o][9:8] == 2'b11 && !fifo_empty_o) begin
            req_o[3] <= 1'b1; //daca destinatia e 11 si fifo nu e gol, facem req pe canalul 3
        end else begin
            req_o[3] <= 1'b0; 
        end
    end
end

//data logic
always@(posedge clk_i or negedge rst_i) begin
    if(~rst_i) begin
        data_o[0] <= 10'b0; 
    end else begin
        if(memory[rd_cnt_o][9:8] == 2'b00  && !fifo_empty_o) begin
            data_o[0] <= memory[rd_cnt_o][7:0]; //daca destinatia e 00 si fifo nu e gol, trimitem datele pe canalul 0
        end else begin
            data_o[0] <= 10'b0; 
        end
    end
end

always@(posedge clk_i or negedge rst_i) begin
    if(~rst_i) begin
        data_o[1] <= 10'b0; 
    end else begin
        if(memory[rd_cnt_o][9:8] == 2'b01  && !fifo_empty_o) begin
            data_o[1] <= memory[rd_cnt_o][7:0]; //daca destinatia e 01 si fifo nu e gol, trimitem datele pe canalul 1
        end else begin
            data_o[1] <= 10'b0; 
        end
    end
end

always@(posedge clk_i or negedge rst_i) begin
    if(~rst_i) begin
        data_o[2] <= 10'b0; 
    end else begin
        if(memory[rd_cnt_o][9:8] == 2'b10 && !fifo_empty_o) begin
            data_o[2] <= memory[rd_cnt_o][7:0]; //daca destinatia e 10 si fifo nu e gol, trimitem datele pe canalul 2
        end else begin
            data_o[2] <= 10'b0; 
        end
    end
end

always@(posedge clk_i or negedge rst_i) begin
    if(~rst_i) begin
        data_o[3] <= 10'b0; 
    end else begin
        if(memory[rd_cnt_o][9:8] == 2'b11 && !fifo_empty_o) begin
            data_o[3] <= memory[rd_cnt_o][7:0]; //daca destinatia e 11 si fifo nu e gol, trimitem datele pe canalul 3
        end else begin
            data_o[3] <= 10'b0; 
        end
    end
end

endmodule
