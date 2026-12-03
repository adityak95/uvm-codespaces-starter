module tb_smoke;
    logic [7:0] a;
    logic [7:0] b;
    logic [8:0] sum;

    adder dut (
        .a(a),
        .b(b),
        .sum(sum)
    );

    initial begin
        a = 8'd10;
        b = 8'd20;
        #1;

        if (sum != 9'd30)
            $fatal(1, "Smoke test failed: expected 30, got %0d", sum);

        $display("Smoke test passed");
        $finish;
    end
endmodule
