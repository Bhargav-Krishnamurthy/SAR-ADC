`timescale 1ns / 1ps

// 6 bit sar adc logic

module sarlogic(
    input clk,
    input rst,
    input greater, // it is greater if the Vin > Vguess(input from the comparator in the circuit)
    output reg [5:0] V_guess, // this is just a temp register used in the calculation of the final value
    output reg [5:0] V_found, // this is the final value of V(digital value)
    output reg found
);  

    reg [2:0] cyclecount = 3'd5; // bit 5 is the MSB
    
    
    always @(posedge clk or posedge rst) begin
    // after 6 cycles, the final Guessed Voltage is the actual Voltage
    
        if(rst) begin
            V_guess = 6'b100000;
            cyclecount <= 3'd5;
            found <= 0;
        end
        else if(found == 0) begin
            if(greater) begin
                V_guess[cyclecount] <= 1;
            end
            else begin
                V_guess[cyclecount] <= 0;
            end
            
            
            if(cyclecount == 0) begin
                V_found <= greater ? {V_guess[5:1], 1'b1} : {V_guess[5:1], 1'b0};
                found <= 1;  
            end
            else begin
                V_guess[cyclecount - 1] <= 1;
                cyclecount <= cyclecount - 1;
            end
        
        end
    end
    
    
endmodule


// testbench

`timescale 1ns / 1ps

module tb_sarlogic;

    reg clk;
    reg rst;
    reg greater;
    wire [5:0] V_guess;
    wire [5:0] V_found;
    wire found;

    reg [5:0] Vin_code;

    sarlogic uut (.clk(clk), .rst(rst), .greater(greater), .V_guess(V_guess), .V_found(V_found), .found(found));

    always #5 clk = ~clk;

    always @(*) begin
        greater = (Vin_code >= V_guess) ? 1 : 0;
    end

    initial begin
        clk = 0;
        rst = 1;
        Vin_code = 6'd36;
        #12;
        rst = 0;

        #61;
        $display("Vin_code = %d, V_found = %b", Vin_code, V_found);

        rst = 1;
        #12;
        rst = 0;
        Vin_code = 6'd9;

        
        #61;
        $display("Vin_code = %d, V_found = %b", Vin_code, V_found);

        `timescale 1ns / 1ps

// 6 bit sar adc logic

module sarlogic(
    input clk,
    input rst,
    input greater, // it is greater if the Vin > Vguess(input from the comparator in the circuit)
    output reg [5:0] V_guess, // this is just a temp register used in the calculation of the final value
    output reg [5:0] V_found, // this is the final value of V(digital value)
    output reg found
);  

    reg [2:0] cyclecount = 3'd5; // bit 5 is the MSB
    
    
    always @(posedge clk or posedge rst) begin
    // after 6 cycles, the final Guessed Voltage is the actual Voltage
    
        if(rst) begin
            V_guess = 6'b100000;
            cyclecount <= 3'd5;
            found <= 0;
        end
        else if(found == 0) begin
            if(greater) begin
                V_guess[cyclecount] <= 1;
            end
            else begin
                V_guess[cyclecount] <= 0;
            end
            
            
            if(cyclecount == 0) begin
                V_found <= greater ? {V_guess[5:1], 1'b1} : {V_guess[5:1], 1'b0};
                found <= 1;  
            end
            else begin
                V_guess[cyclecount - 1] <= 1;
                cyclecount <= cyclecount - 1;
            end
        
        end
    end
    
    
endmodule


// testbench

`timescale 1ns / 1ps

module tb_sarlogic;

    reg clk;
    reg rst;
    reg greater;
    wire [5:0] V_guess;
    wire [5:0] V_found;
    wire found;

    reg [5:0] Vin_code;

    sarlogic uut (.clk(clk), .rst(rst), .greater(greater), .V_guess(V_guess), .V_found(V_found), .found(found));

    always #5 clk = ~clk;

    always @(*) begin
        greater = (Vin_code >= V_guess) ? 1 : 0;
    end

    initial begin
        clk = 0;
        rst = 1;
        Vin_code = 6'd36;
        #12;
        rst = 0;

        #61;
        $display("Vin_code = %d, V_found = %b", Vin_code, V_found);

        rst = 1;
        #12;
        rst = 0;
        Vin_code = 6'd9;

        
        #61;
        $display("Vin_code = %d, V_found = %b", Vin_code, V_found);
        
        rst = 1;
        #12;
        rst = 0;
        Vin_code = 6'd11;

        
        #61;
        $display("Vin_code = %d, V_found = %b", Vin_code, V_found);

        $finish;
    end

endmodule
        $finish;
    end

endmodule
