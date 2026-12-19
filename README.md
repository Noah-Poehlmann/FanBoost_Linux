# FanBoost Linux

A lightweight CLI script to toggle the Cooler Boost (fan boost) mode on supported MSI laptops under Linux using root privileges.

## How It Works
The script toggles Bit 7 in register `0x98` of the Embedded Controller via `/sys/kernel/debug/ec/ec0/io`.

## Documented EC Registers (MSI Venture A16)
* **`0x98` (Bit 7):** Cooler Boost toggle
* **`0x68`:** CPU temperature
* **`0xC9`:** Raw fan RPM
* **`0xD4`:** Fan mode (default `0x0d`)
* **`0x6A`–`0x70`:** Temperature thresholds
* **`0x72`–`0x78`:** Fan speed curve points

## Requirements
* Linux with the `ec_sys` kernel module enabled (`write_support=1`)
* Root privileges (`sudo`)
* Secure Boot disabled (required by most kernels to allow EC write access)

## Installation
Clone the repository and install the script system-wide:

```bash
git clone https://github.com/Noah-Poehlmann/FanBoost_Linux
cd FanBoost_Linux
sudo install -m755 fanboost.sh /usr/local/bin/fanboost
```

## Usage
```bash
sudo fanboost on      # Enable Cooler Boost
sudo fanboost off     # Disable Cooler Boost
sudo fanboost status  # Show current Cooler Boost state
```

## Tested Models
* **MSI Venture A16**
