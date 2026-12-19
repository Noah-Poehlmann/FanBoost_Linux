#!/usr/bin/env bash
# /usr/local/bin/fanboost  (start as root: sudo fanboost on|off|status)
IO=/sys/kernel/debug/ec/ec0/io
[ -e "$IO" ] || modprobe ec_sys write_support=1

rd() { dd if=$IO bs=1 skip=$(($1)) count=1 2>/dev/null | xxd -p; }
wr() { printf "\\x$(printf %02x $(($2)))" | dd of=$IO bs=1 seek=$(($1)) count=1 conv=notrunc 2>/dev/null; }
fan() { cat /sys/class/hwmon/hwmon*/fan1_input 2>/dev/null | head -n1; }

cur=$((0x$(rd 0x98)))
case "$1" in
  on)     wr 0x98 $((cur |  0x80)) ;;
  off)    wr 0x98 $((cur & ~0x80)) ;;
  status) ;;
  *) echo "Aufruf: fanboost on|off|status"; exit 1 ;;
esac
echo "0x98=0x$(rd 0x98)  Boost=$(( (0x$(rd 0x98) & 0x80) ? 1 : 0 ))  Lüfter=$(fan) RPM"
