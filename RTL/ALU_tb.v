`timescale 1ns/1ps

module ALU_tb;

reg clk;
reg rst;
reg [7:0] A, B;
reg [1:0] Sel;
wire [7:0] Out;

// Instantiate DUT (Device Under Test)
top_wrapper DUT (
    .Out(Out),
    .A(A),
    .B(B),
    .Sel(Sel),
    .clk(clk),
    .rst(rst)
);

`ifdef SDF_TEST
initial
begin
$sdf_annotate("/home/cc/Ali_Raza_PD/Lab4/out/top_wrapper_map.sdf", ALU_tb.DUT, "sdf.log", "MAXIMUM");
end
`endif

// Clock generation (10 ns period)
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Apply stimulus
initial begin
    // Initialize signals
    rst = 0;
    A = 8'b0;
    B = 8'b0;
    Sel = 2'b00;

    // Apply reset
    #10 rst = 1;

    // Test case 1: AND
    A = 8'h0F; B = 8'hF0; Sel = 2'b00;
    #10;

    // Test case 2: OR
    A = 8'h0F; B = 8'hF0; Sel = 2'b01;
    #10;

    // Test case 3: NOT A
    A = 8'hAA; B = 8'h55; Sel = 2'b10;
    #10;

    // Test case 4: NOT B
    A = 8'hAA; B = 8'h55; Sel = 2'b11;
    #10;

    // End simulation
    #20;
    $finish;
end

// Display output
initial begin
    $monitor("Time=%0t | clk=%b | rst=%b | Sel=%b | A=%h | B=%h | Out=%h",
                $time, clk, rst, Sel, A, B, Out);
end

endmodule