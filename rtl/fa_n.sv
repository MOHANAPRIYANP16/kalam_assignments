// -----------------------------------------------------------------------------
// A4 Gate Golf: full adder, {cout, sum} = a + b + cin, ONLY nand2 instances.
// Instantiate nand2 directly (not xor_n), so the gate count is honest.
// -----------------------------------------------------------------------------
module fa_n (input logic a, input logic b, input logic cin, output logic sum, output logic cout);
  logic t1, t2, t3, s1, t4, t5, t6;

  nand2 g1 (.a(a),   .b(b),   .y(t1));
  nand2 g2 (.a(a),   .b(t1),  .y(t2));
  nand2 g3 (.a(b),   .b(t1),  .y(t3));
  nand2 g4 (.a(t2),  .b(t3),  .y(s1));

  nand2 g5 (.a(s1),  .b(cin), .y(t4));
  nand2 g6 (.a(s1),  .b(t4),  .y(t5));
  nand2 g7 (.a(cin), .b(t4),  .y(t6));
  nand2 g8 (.a(t5),  .b(t6),  .y(sum));

  nand2 g9 (.a(t1),  .b(t4),  .y(cout));
endmodule
