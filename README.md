# residential-vpn-cleanup

A lightweight Windows batch utility that stops and disables **Residential VPN** helper scheduled tasks and terminates lingering `sdk-agent` background processes.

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

## License

This project is licensed under the [MIT License](LICENSE).
