# Diff Analysis Run Failed

- Worker ID: 00
- Error: execution failed: execution failed for implementation CVA6 with ISA base Rv64: process 'cd "/home/kiman/fusiondv-r7-wip/r7/bench/modeb/drvfuzz/probe1/run/spike_cva6_rv64/1794164707_250611780_rv64_0_w00/iter_000/CVA6" && "/home/kiman/fusiondv-r7-wip/riscv-tools/cva6-pulp-v1.0.0/work-ver-wt-r7/Variane_native_signature" "/home/kiman/fusiondv-r7-wip/r7/bench/modeb/drvfuzz/probe1/run/spike_cva6_rv64/1794164707_250611780_rv64_0_w00/iter_000/CVA6/program.elf" "+elf_file=/home/kiman/fusiondv-r7-wip/r7/bench/modeb/drvfuzz/probe1/run/spike_cva6_rv64/1794164707_250611780_rv64_0_w00/iter_000/CVA6/program.elf" "+tohost_addr=0000000080001000" "+trace_log_dir=/home/kiman/fusiondv-r7-wip/r7/bench/modeb/drvfuzz/probe1/run/spike_cva6_rv64/1794164707_250611780_rv64_0_w00/iter_000/CVA6" "+debug_disable"' failed with stderr: This emulator compiled with JTAG Remote Bitbang client. To enable, use +jtag_rbb_enable=1.
Listening on port 45615
DIAG model_setup_ms=428
DIAG initial dtm_done=0 jtag_done=0 exit_o=0 cycles=10


```text
Execution(
    ImplementationFailed {
        impl_name: "CVA6",
        isa_base: "Rv64",
        source: CVA6(
            ProcessError(
                ProcessFailed {
                    command: "cd \"/home/kiman/fusiondv-r7-wip/r7/bench/modeb/drvfuzz/probe1/run/spike_cva6_rv64/1794164707_250611780_rv64_0_w00/iter_000/CVA6\" && \"/home/kiman/fusiondv-r7-wip/riscv-tools/cva6-pulp-v1.0.0/work-ver-wt-r7/Variane_native_signature\" \"/home/kiman/fusiondv-r7-wip/r7/bench/modeb/drvfuzz/probe1/run/spike_cva6_rv64/1794164707_250611780_rv64_0_w00/iter_000/CVA6/program.elf\" \"+elf_file=/home/kiman/fusiondv-r7-wip/r7/bench/modeb/drvfuzz/probe1/run/spike_cva6_rv64/1794164707_250611780_rv64_0_w00/iter_000/CVA6/program.elf\" \"+tohost_addr=0000000080001000\" \"+trace_log_dir=/home/kiman/fusiondv-r7-wip/r7/bench/modeb/drvfuzz/probe1/run/spike_cva6_rv64/1794164707_250611780_rv64_0_w00/iter_000/CVA6\" \"+debug_disable\"",
                    stderr: "This emulator compiled with JTAG Remote Bitbang client. To enable, use +jtag_rbb_enable=1.\nListening on port 45615\nDIAG model_setup_ms=428\nDIAG initial dtm_done=0 jtag_done=0 exit_o=0 cycles=10\n",
                },
            ),
        ),
    },
)
```
