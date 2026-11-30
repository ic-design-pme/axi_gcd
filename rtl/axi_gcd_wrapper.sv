module axi_gcd_wrapper
    (
        // *** AXI4 clock and reset port ***
        input  wire        aclk,
        input  wire        aresetn,
        // *** AXI4 LITE CHANNEL P2P ***
	AXI_LITE.Slave     s_axi_gcd				
    );

    axi_gcd axi_gcd_0
    (
        // *** AXI4 clock and reset port ***
        .aclk(aclk),
        .aresetn(aresetn),
        // *** AXI4-lite slave port rx ***
        .s_axi_awready(s_axi_gcd.aw_ready),
        .s_axi_awaddr(s_axi_gcd.aw_addr),
        .s_axi_awvalid(s_axi_gcd.aw_valid),
        .s_axi_wready(s_axi_gcd.w_ready),
        .s_axi_wdata(s_axi_gcd.w_data),
        .s_axi_wstrb(s_axi_gcd.w_strb),
        .s_axi_wvalid(s_axi_gcd.w_valid),
        .s_axi_bready(s_axi_gcd.b_ready),
        .s_axi_bresp(s_axi_gcd.b_resp),
        .s_axi_bvalid(s_axi_gcd.b_valid),
        .s_axi_arready(s_axi_gcd.ar_ready),
        .s_axi_araddr(s_axi_gcd.ar_addr),
        .s_axi_arvalid(s_axi_gcd.ar_valid),
        .s_axi_rready(s_axi_gcd.r_ready),
        .s_axi_rdata(s_axi_gcd.r_data),
        .s_axi_rresp(s_axi_gcd.r_resp),
        .s_axi_rvalid(s_axi_gcd.r_valid)
    );

endmodule

