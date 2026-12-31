# residential-vpn-cleanup

A lightweight Windows batch utility that stops and disables **Residential VPN** helper scheduled tasks and terminates lingering `sdk-agent` background processes.

## Preview

![Stop-ResidentialVPN.bat preview output](assets/preview.png)

## What It Does

When you run `Stop-ResidentialVPN.bat`, it automatically requests Administrator privileges and performs three steps:

1. **Stops & disables Scheduled Tasks** matching `residential_vpn-helper*` or `*sdk-agent*`.
2. **Terminates running processes** matching `sdk-agent*`.
3. **Verifies after 2 seconds** that `sdk-agent` has not restarted (and terminates it again with a tip if it does).

## Usage

1. Download `Stop-ResidentialVPN.bat`.
2. Double-click the file to run it.
3. Approve the Windows Administrator (UAC) prompt.
4. Wait for the cleanup and verification steps to complete.

> **Tip:** If `sdk-agent` restarts automatically, exit the Residential VPN app completely from the System Tray before running the script again.

## Requirements

- Windows 10 or Windows 11
- PowerShell (built into Windows)
- Administrator privileges (requested automatically)

---

<div dir="rtl">

## توضیحات فارسی

یک اسکریپت سبک و کاربردی برای ویندوز که وظایف زمان‌بندی‌شده (Scheduled Tasks) مربوط به **Residential VPN** را متوقف و غیرفعال می‌کند و پروسه‌های پس‌زمینه `sdk-agent` را می‌بندد.

### این اسکریپت چه کاری انجام می‌دهد؟

پس از اجرای فایل `Stop-ResidentialVPN.bat`، برنامه به‌صورت خودکار دسترسی ادمین (Administrator) را درخواست کرده و این سه مرحله را انجام می‌دهد:

1. **توقف و غیرفعال‌سازی Scheduled Taskها:** تسک‌هایی که با `residential_vpn-helper*` یا `*sdk-agent*` مطابقت دارند متوقف و غیرفعال می‌شوند.
2. **بستن پروسه‌ها:** تمام پروسه‌های در حال اجرای مربوط به `sdk-agent*` متوقف می‌شوند.
3. **بررسی مجدد:** پس از ۲ ثانیه دوباره بررسی می‌کند که `sdk-agent` مجدداً اجرا نشده باشد (و اگر دوباره اجرا شده بود، یک بار دیگر آن را می‌بندد و راهنمایی نمایش می‌دهد).

### نحوه استفاده

1. فایل `Stop-ResidentialVPN.bat` را دانلود کنید.
2. روی آن دابل‌کلیک کنید.
3. پنجره درخواست دسترسی ادمین ویندوز (UAC) را تأیید کنید.
4. منتظر بمانید تا مراحل پاک‌سازی و بررسی کامل شود.

> **نکته:** اگر `sdk-agent` دوباره به‌صورت خودکار اجرا شد، پیش از اجرای مجدد اسکریپت، برنامه Residential VPN را به‌طور کامل از نوار کنار ساعت (System Tray) ببندید.

### پیش‌نیازها

- ویندوز ۱۰ یا ۱۱
- PowerShell (به‌صورت پیش‌فرض روی ویندوز نصب است)
- دسترسی ادمین (به‌صورت خودکار درخواست می‌شود)

</div>

## License

This project is licensed under the [MIT License](LICENSE).
