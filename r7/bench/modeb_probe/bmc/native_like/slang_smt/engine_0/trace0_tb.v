`ifndef VERILATOR
module testbench;
  reg [4095:0] vcdfile;
  reg clock;
`else
module testbench(input clock, output reg genclock);
  initial genclock = 1;
`endif
  reg genclock = 1;
  reg [31:0] cycle = 0;
  reg [63:0] PI_base;
  reg [0:0] PI_clk_i;
  reg [11:0] PI_offset;
  jalr_formal UUT (
    .base(PI_base),
    .clk_i(PI_clk_i),
    .offset(PI_offset)
  );
`ifndef VERILATOR
  initial begin
    if ($value$plusargs("vcd=%s", vcdfile)) begin
      $dumpfile(vcdfile);
      $dumpvars(0, testbench);
    end
    #5 clock = 0;
    while (genclock) begin
      #5 clock = 0;
      #5 clock = 1;
    end
  end
`endif
  initial begin
`ifndef VERILATOR
    #1;
`endif
    // UUT.$auto$async2sync.\cc:107:execute$51  = 1'b0;
    // UUT.$auto$async2sync.\cc:116:execute$55  = 1'b1;

    // state 0
    PI_base = 64'b0000000000000000000000000000000010000000000000000000000100000001;
    PI_clk_i = 1'b0;
    PI_offset = 12'b000100000000;
  end
  always @(posedge clock) begin
    // state 1
    if (cycle == 0) begin
      PI_base <= 64'b0000000000000000000000000000000010000000000000000000000100000000;
      PI_clk_i <= 1'b0;
      PI_offset <= 12'b000000000001;
    end

    genclock <= cycle < 1;
    cycle <= cycle + 1;
  end
endmodule
