// UVM launch point.  Run `make uvm` after fetching the UVM-Verilator source.
`include "uvm_macros.svh"

module tb_uvm_top;
    import uvm_pkg::*;

    initial begin
        run_test();
    end
endmodule
