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
  integer idx = 0;
  logic [7:0] out[0:1];
  integer i;

  initial begin
    for (i = 0; i < 2; i = i + 1) begin : lp
      fork
        begin : fb
          automatic integer k;
          automatic integer buf_arr[0:259];
          k = i;
          buf_arr[idx] = 32'hA0 + k;
          #5;
          out[k] = buf_arr[idx][7:0];
        end
        #1;
      join_any
    end
    #10;
    idx = 1;
    `checkh(out[0], 8'ha0);
    `checkh(out[1], 8'ha1);
    $write("*-* All Finished *-*\n");
    $finish;
  end
endmodule
