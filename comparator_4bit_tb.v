

`include "comparator_4bit.v"

module comparator_4bit_tb;

reg [3:0]A, B;
wire A_gt_B, A_eq_B, A_lt_B;

// Instantiate the comparator
comparator_4bit dut (
    .A(A),
    .B(B),
    .A_gt_B(A_gt_B),
    .A_eq_B(A_eq_B),
    .A_lt_B(A_lt_B)
);

initial begin
    $display("Simulation Start");

    $monitor("time=%0t A=%b B=%b A_gt_B=%b A_eq_B=%b A_lt_B=%b",
              $time, A, B, A_gt_B, A_eq_B, A_lt_B);

    repeat (10) begin
        {A, B} = $random;
        #10;
    end

    
end

endmodule
