// DESCRIPTION: Verilator: Verilog Test module
//
// This file ONLY is placed under the Creative Commons Public Domain.
// SPDX-FileCopyrightText: 2026 Wilson Snyder
// SPDX-License-Identifier: CC0-1.0

// verilog_format: off
`define stop $stop
`define checkh(gotv,expv) do if ((gotv) !== (expv)) begin $write("%%Error: %s:%0d:  got='h%x exp='h%x\n", `__FILE__,`__LINE__, (gotv), (expv)); `stop; end while(0);
// verilog_format: on

`timescale 1ns / 1ns

module t;
  logic en = 1'b1;
  logic [7:0] out[0:1];

  initial begin
    for (int i = 0; i < 2; i++) begin
      fork
        begin
          automatic int k = i;
          if (en) out[k] = #5 (8'h10 + k[7:0]);
        end
        #1;
      join_any
    end
    #10;
    en = 1'b0;
    `checkh(out[0], 8'h10);
    `checkh(out[1], 8'h11);
    $write("*-* All Finished *-*\n");
    $finish;
  end
endmodule
