module top(
    input [0:0] sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);
    
    onehot oh_fs(
        .w(sw[0]),
        .clk(btnC),
        .reset(btnU),
        .Astate(led[2]),
        .Bstate(led[3]),
        .Cstate(led[4]),
        .Dstate(led[5]),
        .Estate(led[6]),
        .z(led[0])
    );

    binary b_fs(
        .w(sw[0]),
        .clk(btnC),
        .reset(btnU),
        .State(led[9:7]),
        .z(led[1])
    );

endmodule