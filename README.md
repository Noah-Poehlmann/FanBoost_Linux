---
title: Fan Boost
author: Noah Poehlmann
date: 2026-12-19
lang: en
---

## How it works:

The program sets one byte in /sys/kernel/debug/ec/ec0/io that activates the fan boost

## All Bytes and what they do

| Register | What it do |
| :---: | :---: |
| 0x98 | Bit 7 is the Fan Boost |
| 0x68 | CPU-Temperatur |
| 0xC9 | Raw Fan RPM |
| 0xD4 | Lüftermodus (bei dir 0x0d) |
| 0x6A..0x70 | Temperature-points |
| 0x72..0x78 | Fan speed points |

## Use

Download [fanboost.sh](fanboost.sh) to /usr/local/bin/fanboost


(optional) install it with:
```bash 
sudo install -m755 fanboost /path/to/fanboost.sh
```

run it with: 
```bash
sudo fanboost on
``` 
or 
```bash
sudo /path/to/fanboost.sh on
```

## Commands

- ***on***      turns on the fanboost
- ***off***     turns off the fanboost
- ***status***  prints

# Tested Models

- MSI Venture A16
