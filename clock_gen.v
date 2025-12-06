module clock_gen(
    output reg clk_o,
    output reg rst_o,
    //interfata de intrare in dut
    output reg [9:0] data_o,
    output reg req_o,
    input ack_i,
    //interfetele de iesire in dut
    output reg [3:0] ack_o
);

task automatic generate_ack;
    input [1:0] index;
    integer timp_intre_tranzactii;
    begin
        wait (req_o == 1 && data_o[9:8] == index); //asteptam sa apara un request cu destinatia mentionata de index in generate_ack
        @(posedge clk_o);
        timp_intre_tranzactii = {$random} % 3 + 10; //generam un timp aleator intre 3 si 5 cicluri de ceas
        repeat (timp_intre_tranzactii) @(posedge clk_o);
        ack_o[index] = 1'b1; //trimitem ack pe canalul corespunzator
        @(posedge clk_o);
        ack_o[index] = 1'b0;
    end
endtask

initial begin 
    clk_o=0;
    rst_o=0;
    req_o = 0;
    data_o = 10'h000;
    ack_o = 4'b0000;
    #100 rst_o = 0;
    #100 rst_o = 1;
end    

//generare de semnale ack pentru fiecare canal
initial begin forever generate_ack(2'b00); end
initial begin forever generate_ack(2'b01); end
initial begin forever generate_ack(2'b10); end
initial begin forever generate_ack(2'b11); end

//generare de stimuli pentru DUT
initial begin
    #250;
    
    @(posedge clk_o);
    req_o = 1;
    data_o = 10'h123;
    @(posedge ack_i);
    @(posedge clk_o);
    req_o = 0;

    #500;
    
    @(posedge clk_o);
    req_o = 1;
    data_o = 10'h3AB;
    @(posedge ack_i);
    @(posedge clk_o);
    req_o = 0;

     #300;
     
    @(posedge clk_o);
    req_o = 1;
    data_o = 10'h2CD;
    @(posedge ack_i);
    @(posedge clk_o);
    req_o = 0;

     #100;
     
    @(posedge clk_o);
    req_o = 1;
    data_o = 10'h0EF;
    @(posedge ack_i);
    @(posedge clk_o);
    req_o = 0;

    #400;
    
    @(posedge clk_o);
    req_o = 1;
    data_o = 10'h1FF;
    @(posedge ack_i);
    @(posedge clk_o);
    req_o = 0;


    #1000;
    $stop();
end

always #10 clk_o = !clk_o;

endmodule