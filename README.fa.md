<div dir="rtl">

<div align="center">
  <img src="docs/banner.svg" alt="بنر فرستنده و گیرنده BFSK روی FPGA" width="100%" />

  <br/><br/>

  [![Board](https://img.shields.io/badge/Board-ALINX%20AC7020-2EA44F?style=for-the-badge)](#قیود-سخت‌افزاری)
  [![Modulation](https://img.shields.io/badge/Modulation-BFSK%20%282%20%2F%2012%20MHz%29-38BDF8?style=for-the-badge)](#فرمت-فریم-و-تولید-فرکانس-dds)
  [![Channel](https://img.shields.io/badge/Noise-16--bit%20LFSR%200xACE1-F59E0B?style=for-the-badge)](#کانال-نویزی-lfsr)
  [![License](https://img.shields.io/badge/License-MIT-6366F1?style=for-the-badge)](LICENSE)

  <p><strong>فارسی</strong> | <a href="README.md">English Documentation</a></p>
</div>

---

## معرفی کامل پروژه

این پروژه یک **فرستنده و گیرنده دیجیتال BFSK (کلیدزنی تغییر فرکانس دودویی)** کامل روی برد **ALINX AC7020 (Zynq-7020)** با **Verilog**، هستهٔ **DDS Compiler**، **دو فیلتر FIR موازی** و تحلیلگر **ILA** است:

1. **کنترل‌گر ارسال (`bfsk_tx_control.v`)** — تولید فریم ۱۶بیتی (`PREAMBLE + PAYLOAD`) با نرخ `1,000` سیکل کلاک به ازای هر بیت.
2. **سنتز حامل DDS** — جابه‌جایی فرکانس بین **`2 MHz`** (بیت `0`) و **`12 MHz`** (بیت `1`).
3. **کانال نویزی (`bfsk_noise_channel.v`)** — تزریق نویز شبه‌تصادفی با میانگین صفر توسط **LFSR ۱۶بیتی** (`0xACE1`).
4. **بانک دو فیلتر FIR** — جداسازی دو باند فرکانسی با ضرایب `FIR_2MHz.coe` و `FIR_12MHz.coe`.
5. **آشکارساز انرژی خودکالیبره (`bfsk_rx_detector.v`)** — اندازه‌گیری سطح نویز پایه در **`10,000` سیکل**، محاسبه آستانه تطبیقی (`noise_floor >> 3`) و تصمیم‌گیری بر اساس مقایسه انرژی مربع دو شاخه.
6. **تشخیص Preamble و بافر دریافت (`bfsk_rx_buffer.v`)** — قفل شدن روی الگوی `10110101` (`0xB5`) و بازیابی بایت داده (`0x63`).

---

## معماری سیستم

<div align="center">
  <img src="docs/architecture.svg" alt="معماری فرستنده و گیرنده BFSK با دو فیلتر FIR" width="100%" />
</div>

---

## فرمت فریم و تولید فرکانس DDS

- **Preamble (۸ بیت):** `8'b10110101` (`0xB5`)
- **Payload (۸ بیت):** `8'b01100011` (`0x63`)
- **کلمه تنظیم فاز بیت `0` (`2 MHz`):** `32'h051EB852`
- **کلمه تنظیم فاز بیت `1` (`12 MHz`):** `32'h1EB851EC`
- **طول هر بیت:** `1,000` سیکل کلاک

---

## کانال نویزی LFSR

- **مقدار اولیه (Seed):** `16'hACE1`
- **فیدبک چندجمله‌ای:** `lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]`
- **نویز علامت‌دار با میانگین صفر:** `[-128, +127]`
- **رفتار:** وقتی `tx_enable = 1` سیگنال و نویز جمع می‌شوند؛ وقتی `tx_enable = 0` فقط نویز عبور می‌کند تا گیرنده سطح نویز پایه را کالیبره کند.

---

## مرجع ماژول‌های RTL

| ماژول | وظیفه |
| --- | --- |
| `bfsk_tx_control` | سریال‌سازی فریم ۱۶بیتی و انتخاب `phase_inc` |
| `bfsk_noise_channel` | افزودن نویز LFSR ۱۶بیتی به خروجی DDS |
| `bfsk_rx_detector` | کالیبراسیون خودکار کف نویز و تصمیم‌گیری انرژی غیرهمدوس |
| `bfsk_rx_buffer` | تشخیص Preamble با شیفت‌رجیستر ۸بیتی و بازیابی `data_out[7:0]` |

---

## قیود سخت‌افزاری

- `clk_50MHz` روی پایه **`U18`** (`LVCMOS33`، دوره `20.000 ns`)

---

<div align="center">
  <strong>محمدصادق قاسمی</strong> — دانشگاه صنعتی اصفهان | گیت‌هاب: <a href="https://github.com/mohammas3983">@mohammas3983</a>
</div>

</div>
