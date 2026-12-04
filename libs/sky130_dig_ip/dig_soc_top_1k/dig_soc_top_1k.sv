`timescale 1ns/1ps
// dig_soc_top_1k: dig_soc_top with a 1 KiB RAM (RAM_WORDS = 256), the variant
// hardened with LibreLane (the default 4 KiB RAM in flip-flops is ~1.24 mm^2).
// RAM 0x0000_0000..0x0000_03FF; otherwise identical to dig_soc_top.
module dig_soc_top_1k (
  input  logic         clk,
  input  logic         rst_n,
  output logic         uart_txd,
  input  logic         uart_rxd,
  input  logic [31:0]  gpio_in,
  output logic [31:0]  gpio_out,
  output logic [31:0]  gpio_oe,
  output logic         spi_sclk,
  output logic         spi_mosi,
  input  logic         spi_miso,
  output logic [3:0]   spi_cs_n,
  input  logic         i2c_scl_i,
  output logic         i2c_scl_oe,
  input  logic         i2c_sda_i,
  output logic         i2c_sda_oe,
  output logic [3:0]   pwm,
  output logic [127:0] cfg,
  output logic [15:0]  cfg_wr,
  input  logic [31:0]  stat,
  input  logic         ext_irq,
  output logic         sys_rst_n
);
  dig_soc_top #(.RAM_WORDS(256)) u_soc (
    .clk(clk), .rst_n(rst_n),
    .uart_txd(uart_txd), .uart_rxd(uart_rxd),
    .gpio_in(gpio_in), .gpio_out(gpio_out), .gpio_oe(gpio_oe),
    .spi_sclk(spi_sclk), .spi_mosi(spi_mosi), .spi_miso(spi_miso), .spi_cs_n(spi_cs_n),
    .i2c_scl_i(i2c_scl_i), .i2c_scl_oe(i2c_scl_oe), .i2c_sda_i(i2c_sda_i), .i2c_sda_oe(i2c_sda_oe),
    .pwm(pwm), .cfg(cfg), .cfg_wr(cfg_wr), .stat(stat),
    .ext_irq(ext_irq), .sys_rst_n(sys_rst_n)
  );
endmodule
