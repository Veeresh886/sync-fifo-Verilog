module tb_sync_fifo;
    reg clk = 0, rst, wr_en, rd_en;
    reg [7:0] din;
    wire [7:0] dout;
    wire full, empty;

    sync_fifo uut (
        .clk(clk), .rst(rst), .wr_en(wr_en), .rd_en(rd_en),
        .din(din), .dout(dout), .full(full), .empty(empty)
    );

    always #5 clk = ~clk; // 10ns clock period

    integer i;
    initial begin
        $dumpfile("dump.vcd"); $dumpvars(0, tb_sync_fifo);
        rst = 1; wr_en = 0; rd_en = 0; din = 0;
        #15 rst = 0;

        // Write 16 values until FIFO is full
        for (i = 0; i < 16; i = i + 1) begin
            @(posedge clk);
            wr_en = 1; din = i + 8'hA0;
        end
        @(posedge clk) wr_en = 0;

        // Read 16 values until FIFO is empty
        for (i = 0; i < 16; i = i + 1) begin
            @(posedge clk);
            rd_en = 1;
        end
        @(posedge clk) rd_en = 0;

        #20 $display("Simulation Completed. Full=%b, Empty=%b", full, empty);
        $finish;
    end
endmodule
