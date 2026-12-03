VERILATOR ?= verilator
UVM_HOME ?= third_party/uvm/src

.PHONY: smoke uvm fetch-uvm clean

smoke:
	$(VERILATOR) --binary --timing -Wall -Wno-fatal \
		--top-module tb_smoke \
		rtl/adder.sv tb/tb_smoke.sv
	./obj_dir/Vtb_smoke

# This is a scaffold: add your UVM test/package source files after tb_uvm_top.sv.
uvm:
	@test -f $(UVM_HOME)/uvm_pkg.sv || (echo "UVM not found. Run: make fetch-uvm"; exit 1)
	$(VERILATOR) --binary --timing -sv -Wall -Wno-fatal \
		-I$(UVM_HOME) \
		--top-module tb_uvm_top \
		$(UVM_HOME)/uvm_pkg.sv tb/tb_uvm_top.sv
	./obj_dir/Vtb_uvm_top

fetch-uvm:
	@mkdir -p third_party
	@git clone --depth 1 https://github.com/chipsalliance/uvm-verilator.git third_party/uvm

clean:
	rm -rf obj_dir
