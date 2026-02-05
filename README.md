# License Generator

A native macOS GUI application for generating machine-locked license keys for Cropalert and other apps using the LicensingKit system.

![macOS](https://img.shields.io/badge/macOS-13.0+-blue)
![Version](https://img.shields.io/badge/Version-1.0.2-green)

---

## Overview

License Generator provides a simple graphical interface for generating RSA-2048 signed license keys without using the command line. Each license is locked to a specific machine's hardware ID.

---

## Installation

### From Package Installer

1. Download `LicenseGenerator-1.0.2.pkg`
2. Double-click to install
3. Find "License Generator" in Applications

### From Source

```bash
git clone https://github.com/yourusername/LicenseGenerator.git
cd LicenseGenerator
open LicenseGeneratorApp.xcodeproj
# Build and Run (Cmd+R)
```

---

## Usage

1. **Launch** License Generator from Applications
2. **Enter Machine ID** - Paste the customer's Machine ID (from their app's activation screen)
3. **Enter Customer Name** - Name for the license
4. **Select Bundle ID** - App's bundle identifier (defaults to `com.saya.cropalert`)
5. **Choose License Type**:
   - **Perpetual** - Never expires
   - **30-Day Trial** - Expires in 30 days
   - **1 Year** - Expires in 365 days
   - **Custom Days** - Set specific number of days
6. **Click "Generate License Key"**
7. **Copy** the generated license key
8. **Send** to your customer

---

## Features

- **Simple UI** - Clean, dark-mode interface
- **Multiple License Types** - Perpetual, trial, annual, or custom
- **One-Click Copy** - Copy generated key to clipboard
- **Bundled Python** - Uses embedded KeyGenerator (no dependencies)
- **Offline** - Works completely offline

---

## Requirements

- macOS 13.0 (Ventura) or later
- KeyGenerator folder with RSA keys (bundled in app)

---

## Technical Details

The app bundles the LicensingKit KeyGenerator Python scripts and RSA keys. When generating a license:

1. Calls `generate_license.py` with provided parameters
2. Signs the license payload with your private RSA key
3. Returns base64-encoded license for the customer

---

## License

Copyright © 2026 Saya. All rights reserved.

---

*Part of the LicensingKit system*
