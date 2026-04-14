module binary(
    input w,
    input clk, reset,
    output [2:0] State,
    output z
);


wire [2:0] Next;

dff zero(
    .D(Next[0]),
    .clk(clk),
    .Default(1'b0),
    .reset(reset),
    .Q(State[0])
);

dff one(
    .D(Next[1]),
    .clk(clk),
    .Default(1'b0),
    .reset(reset),
    .Q(State[1])
);

dff two(
    .D(Next[2]),
    .clk(clk),
    .Default(1'b0),
    .reset(reset),
    .Q(State[2])
);

assign z = (~State[2] & State[1] & ~State[0]) | (State[2] & ~State[1] & ~State[0]);

assign Next[2] = (State[2] & w) | (State[1] & State[0] & w);
assign Next[1] = ~State[2] & ((State[0] ^ State[1]) | (~State[1] & ~State[0] & w));
assign Next[0] = (~State[1] & ~State[0] & ~w) | (~State[2] & ~State[1] & w) | (State[1] & ~State[0] & w) | (State[1] & State[0] & ~w);

endmodule