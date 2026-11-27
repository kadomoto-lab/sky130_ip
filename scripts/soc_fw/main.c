/* main.c: demo / self-test firmware of dig_soc_top.
 *
 * Boot 1 (power-on): prints "hello", echoes one UART character ("rx=<c>"),
 * exercises GPIO, the config regbank, an SPI transfer to an external
 * dig_spi_slave register device, I2C writes / reads to an external
 * dig_i2c_slave (address 0x50), the timer interrupt, an external interrupt,
 * the software interrupt, PWM, and the watchdog (kick, lock). Prints "ok" (or
 * "E<code>" lines and "FAIL"), then stops kicking the watchdog.
 * Boot 2 (after the watchdog reset): WDT STATUS.TIMEOUT is set -> prints
 * "wdt reset" and shows 0x0D0E on gpio_out[15:0].
 * The testbench (tb_dig_soc_top) checks the UART transcript
 * "hello\nrx=Z\nok\nwdt reset\n" plus the pins.
 *
 * Keep mutable globals zero-initialized (.bss): crt0 clears .bss on every
 * reset, .data is not reloaded after a watchdog reset. */
#include "soc.h"

/* values shared with the testbench */
#define TB_STAT       0xC0FFEE42u   /* stat[31:0] pins */
#define TB_GPIO_HI    0xBEEFu       /* gpio_in[31:16]; gpio_in[15:0] = gpio_out & gpio_oe */
#define I2C_DEV       0x50u
#define CFG_PATTERN(i) ((((i) * 0x11u) ^ 0xA5u) & 0xFFu)
#define EXT_IRQ_REQ   (1u << 8)     /* gpio_out[8] -> tb drives ext_irq */

static volatile uint32_t timer_ticks, ext_irqs, swi_irqs, other_irqs;
static uint32_t errors;

static void putc_(char c)
{
  while (UART_STATUS & UART_ST_TX_FULL) ;
  UART_DATA = (uint8_t)c;
}

static void puts_(const char *s)
{
  while (*s) putc_(*s++);
}

static void puthex(uint32_t v, int digits)
{
  for (int i = digits - 1; i >= 0; i--) {
    uint32_t d = (v >> (4 * i)) & 0xF;
    putc_(d < 10 ? '0' + d : 'a' + d - 10);
  }
}

static void check(int code, uint32_t got, uint32_t exp)
{
  if (got != exp) {
    errors++;
    putc_('E'); puthex(code, 2); putc_(' '); puthex(got, 8); putc_(' '); puthex(exp, 8); putc_('\n');
  }
}

static void delay(int n)
{
  for (volatile int i = 0; i < n; i++) ;
}

static void wdt_kick(void) { WDT_KICK = WDT_KICK_KEY; }

/* called from crt0 trap_entry */
void trap_handler(uint32_t mcause, uint32_t mepc)
{
  (void)mepc;
  if (mcause == 0x8000000Bu) {          /* machine external interrupt */
    uint32_t p = IRQ_PENDING;
    if (p & (1u << IRQ_TIMER)) { TIMER_STATUS = 1; timer_ticks++; }
    if (p & (1u << IRQ_EXT))   { GPIO_OUT_CLR = EXT_IRQ_REQ; ext_irqs++; }
    if (IRQ_SWI)               { IRQ_SWI = 0; swi_irqs++; }
    if (p & ~((1u << IRQ_TIMER) | (1u << IRQ_EXT))) { IRQ_ENABLE &= ~p; other_irqs++; }
  } else {
    other_irqs++;                         /* exception: crt0 skips the instruction */
  }
}

/* ------------------------------------------------------------------ SPI */
static uint32_t spi_xfer32(uint32_t tx)
{
  SPI_TXDATA = tx;
  while (!(SPI_STATUS & SPI_ST_RX_NOT_EMPTY)) ;
  return SPI_RXDATA;
}

static void test_spi(void)
{
  SPI_CTRL = SPI_CTRL_LEN32 | SPI_CTRL_RX_FLUSH | SPI_CTRL_TX_FLUSH;   /* mode 0, MSB first */
  SPI_DIV = 3;                          /* SCLK = clk / 8 (dig_spi_slave needs <= clk / 4) */
  /* write regs 2..4 of the SPI device: {RW = 0, A = 2}, A5, 5A, 3C */
  SPI_CS = 1;
  (void)spi_xfer32(0x02A55A3Cu);
  SPI_CS = 0;
  delay(2);
  /* read them back: {RW = 1, A = 2}, then 3 data bytes (MISO = 0 in the command byte) */
  SPI_CS = 1;
  uint32_t rx = spi_xfer32(0x82000000u);
  SPI_CS = 0;
  check(0x30, rx, 0x00A55A3Cu);
  check(0x31, SPI_STATUS & (SPI_ST_RX_NOT_EMPTY | SPI_ST_RX_OVF), 0);
}

/* ------------------------------------------------------------------ I2C */
static uint32_t i2c_cmd(uint32_t cmd)
{
  I2C_CMD = cmd;                         /* clears DONE */
  while (!(I2C_STATUS & I2C_ST_DONE)) ;
  return I2C_STATUS;
}

static uint32_t i2c_wr(uint32_t byte, uint32_t flags)
{
  I2C_TXDATA = byte;
  return i2c_cmd(I2C_CMD_WR | flags) & I2C_ST_RX_NACK;
}

static void test_i2c(void)
{
  I2C_PRESCALE = 9;                      /* SCL = clk / 40 */
  I2C_CTRL = I2C_CTRL_EN;
  /* write: S A0 A 05 A 11 A 22 A P */
  check(0x40, i2c_wr(I2C_DEV << 1, I2C_CMD_STA), 0);
  check(0x41, i2c_wr(0x05, 0), 0);
  check(0x42, i2c_wr(0x11, 0), 0);
  check(0x43, i2c_wr(0x22, I2C_CMD_STO), 0);
  /* read: S A0 A 05 A Sr A1 A d0 A d1 N P */
  check(0x44, i2c_wr(I2C_DEV << 1, I2C_CMD_STA), 0);
  check(0x45, i2c_wr(0x05, 0), 0);
  check(0x46, i2c_wr((I2C_DEV << 1) | 1, I2C_CMD_STA), 0);
  i2c_cmd(I2C_CMD_RD);
  check(0x47, I2C_RXDATA, 0x11);
  i2c_cmd(I2C_CMD_RD | I2C_CMD_NACK | I2C_CMD_STO);
  check(0x48, I2C_RXDATA, 0x22);
  /* nobody at 0x52: NACK */
  check(0x49, i2c_wr(0x52 << 1, I2C_CMD_STA | I2C_CMD_STO), I2C_ST_RX_NACK);
  check(0x4A, I2C_STATUS & I2C_ST_ARB_LOST, 0);
}

/* ------------------------------------------------------------------ main */
int main(void)
{
  UART_BAUDDIV = 1;                      /* clk / 32 per bit (fast, for simulation) */
  UART_CTRL = 3;

  if (WDT_STATUS & WDT_ST_TIMEOUT) {     /* boot 2: after the watchdog reset */
    /* the watchdog sits on the power-on reset: it is still enabled and
     * counting from LOAD, so stop it (or keep kicking it) */
    WDT_CTRL = 0;
    WDT_STATUS = WDT_ST_TIMEOUT;
    puts_("wdt reset\n");
    GPIO_OE = 0xFFFF;
    GPIO_OUT = 0x0D0E;
    for (;;) ;
  }

  /* watchdog: long timeout, reset enabled, kicked during the tests */
  WDT_LOAD = 200000;
  WDT_CTRL = WDT_CTRL_EN | WDT_CTRL_RST_EN;
  wdt_kick();

  puts_("hello\n");

  /* UART receive: the testbench sends one character after "hello\n" */
  int n = 0;
  while (!(UART_STATUS & UART_ST_RX_NOT_EMPTY) && n < 20000) n++;
  char c = (char)UART_DATA;
  puts_("rx="); putc_(c); putc_('\n');

  /* GPIO: [15:0] outputs, looped back by the testbench, [31:16] read TB_GPIO_HI */
  GPIO_OE = 0xFFFF;
  GPIO_OUT = 0xA5;
  delay(1);
  check(0x10, GPIO_IN, (TB_GPIO_HI << 16) | 0xA5);
  GPIO_OUT_TGL = 0xFF;
  delay(1);
  check(0x11, GPIO_IN, (TB_GPIO_HI << 16) | 0x5A);
  check(0x12, GPIO_OUT, 0x5A);
  wdt_kick();

  /* config regbank: CFG -> cfg pins (checked by the testbench), STAT <- stat pins */
  for (uint32_t i = 0; i < 16; i++) CFG_REG(i) = CFG_PATTERN(i);
  for (uint32_t i = 0; i < 16; i++) check(0x20 + i, CFG_REG(i), CFG_PATTERN(i));
  for (uint32_t j = 0; j < 4; j++) check(0x2C + j, STAT_REG(j), (TB_STAT >> (8 * j)) & 0xFF);

  test_spi();
  wdt_kick();
  test_i2c();
  wdt_kick();

  /* PWM: period 10 ticks, duties 3, 8, 0, always on */
  TIMER_PRESCALE = 0;
  TIMER_PWM_PERIOD = 9;
  TIMER_PWM_DUTY(0) = 3;
  TIMER_PWM_DUTY(1) = 8;
  TIMER_PWM_DUTY(2) = 0;
  TIMER_PWM_DUTY(3) = 10;
  TIMER_PWM_EN = 0xF;

  /* timer interrupt every 400 clk */
  TIMER_CMP = 399;
  TIMER_CTRL = TIMER_CTRL_EN | TIMER_CTRL_AR | TIMER_CTRL_IRQ_EN | TIMER_CTRL_CLR;
  csr_set(mie, MIE_MEIE);
  csr_set(mstatus, MSTATUS_MIE);
  n = 0;
  while (timer_ticks < 3 && n < 5000) n++;
  TIMER_CTRL = TIMER_CTRL_EN | TIMER_CTRL_AR;          /* keep PWM running, no irq */
  check(0x50, timer_ticks >= 3, 1);

  /* external interrupt: gpio_out[8] asks the testbench to raise ext_irq */
  GPIO_OUT_SET = EXT_IRQ_REQ;
  n = 0;
  while (ext_irqs == 0 && n < 1000) n++;
  delay(10);
  check(0x51, ext_irqs, 1);
  /* software interrupt */
  IRQ_SWI = 1;
  delay(2);
  check(0x52, swi_irqs, 1);
  check(0x53, other_irqs, 0);
  check(0x54, IRQ_ENABLE, 0xFF);
  wdt_kick();

  /* watchdog lock: LOAD writes ignored while locked */
  WDT_LOCK = 0;
  WDT_LOAD = 1234;
  check(0x60, WDT_LOCK & 1, 1);
  check(0x61, WDT_LOAD, 200000);
  WDT_LOCK = WDT_UNLOCK_KEY;
  check(0x62, WDT_LOCK & 1, 0);
  check(0x63, WDT_STATUS & WDT_ST_BADKICK, 0);

  puts_(errors ? "FAIL\n" : "ok\n");
  while (!(UART_STATUS & UART_ST_TX_IDLE)) ;

  /* let the watchdog expire: reset after 2000 clk, boot 2 reports it */
  WDT_LOAD = 2000;
  wdt_kick();
  for (;;) ;
}
