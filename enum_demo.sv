module enum_demo; // Start of the SystemVerilog module named enum_demo
 
  // Define a named 2-bit 4-state enum type for bus operation modes
  typedef enum logic [1:0] {
    IDLE  = 2'd0, // Named state IDLE with binary value 2'b00 (decimal 0)
    READ  = 2'd1, // Named state READ with binary value 2'b01 (decimal 1)
    WRITE = 2'd2, // Named state WRITE with binary value 2'b10 (decimal 2) 
    ERR   = 2'd3  // Named state ERR with binary value 2'b11 (decimal 3)
  } bus_op_e; // Name of the new enumerated type

  bus_op_e op; // Declare variable 'op' of custom type bus_op_e

  initial begin // Start of procedural simulation block at time 0
    op = IDLE; // Assign enum literal IDLE (value 0) to 'op'
    // Print the enum name (%s via op.name()) and numeric value (%0d via op)
    $display("Mode = %s (%0d)", op.name(), op);

    op = WRITE; // Assign enum literal WRITE (value 2) to 'op'
    // Print the updated enum name ("WRITE") and numeric value (2)
    $display("Mode = %s (%0d)", op.name(), op);
  end // End of initial block

endmodule // End of module enum_demo
