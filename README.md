# SystemVerilog / UVM Codespaces starter

This repository opens directly in GitHub Codespaces and installs Verilator.

## Run the verified smoke test

```bash
make smoke
```

Expected output includes `Smoke test passed`.

## Fetch UVM

Inside the Codespace, run:

```bash
make fetch-uvm
```

That clones [UVM-Verilator](https://github.com/chipsalliance/uvm-verilator) under `third_party/uvm`.

`tb/tb_uvm_top.sv` is the UVM entry point. Add your UVM packages, tests, sequences, interfaces, and RTL source files to the `uvm` command in the `Makefile`, after `uvm_pkg.sv`. Then run:

```bash
make uvm
```

## Open in Codespaces

1. Create a GitHub repository and push this project.
2. In the repository, select **Code** > **Codespaces** > **Create codespace on main**.
3. In the integrated terminal, run `make smoke`.

## Note on compatibility

Verilator's UVM support is under active development. This project is an open-source starting point, not a full replacement for commercial UVM simulators for every testbench.
