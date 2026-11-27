/* Compiler-generated code check for dig_cpu_rv32i (built with -O2, RV32I only:
 * no multiply / divide). Returns 0 when all checks pass, else a code. */
typedef unsigned int u32;
typedef signed char s8;
typedef short s16;

static u32 crc32(const unsigned char *p, int n) {
  u32 c = 0xFFFFFFFFu;
  for (int i = 0; i < n; i++) {
    c ^= p[i];
    for (int k = 0; k < 8; k++) c = (c >> 1) ^ (0xEDB88320u & -(c & 1u));
  }
  return ~c;
}

static u32 mul(u32 a, u32 b) {   /* shift-add multiply */
  u32 r = 0;
  while (b) { if (b & 1) r += a; a <<= 1; b >>= 1; }
  return r;
}

static volatile int arr[10] = {5, -3, 99, 0, -100, 42, 7, 7, -1, 1000};
static volatile s8 sb[4] = {-1, 2, -128, 127};
static volatile s16 sh[3] = {-2, 30000, -32768};

int c_test(void) {
  static const unsigned char msg[] = "123456789";
  if (crc32(msg, 9) != 0xCBF43926u) return 1;
  if (mul(12345u, 678u) != 8369910u) return 2;
  if (mul(0xFFFFFFFFu, 0xFFFFFFFFu) != 1u) return 3;
  /* bubble sort (signed compares, loads / stores of words) */
  for (int i = 0; i < 10; i++)
    for (int j = 0; j < 9 - i; j++)
      if (arr[j] > arr[j + 1]) { int t = arr[j]; arr[j] = arr[j + 1]; arr[j + 1] = t; }
  for (int i = 0; i < 9; i++) if (arr[i] > arr[i + 1]) return 4;
  if (arr[0] != -100 || arr[9] != 1000) return 5;
  /* signed byte / half loads */
  int s = 0;
  for (int i = 0; i < 4; i++) s += sb[i];
  if (s != 0) return 6;            /* -1 + 2 - 128 + 127 */
  s = 0;
  for (int i = 0; i < 3; i++) s += sh[i];
  if (s != -2770) return 7;        /* -2 + 30000 - 32768 */
  sb[2] = (s8)200; if (sb[2] != -56) return 8;
  sh[1] = (s16)0x12345; if (sh[1] != 0x2345) return 9;
  /* 64-bit arithmetic through libgcc-free code: add with carry */
  unsigned long long x = 0xFFFFFFFFull, y = 1;
  volatile unsigned long long z = x + y;
  if (z != 0x100000000ull) return 10;
  long long q = -5; q >>= 1; if (q != -3) return 11;
  return 0;
}
