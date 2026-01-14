#!/bin/bash

cat /etc/hosts | while read -r ip nume
do
    case "$ip" in
        \#*)
            continue
            ;;
    esac
adr=$(nslookup "$nume" 8.8.8.8 2>/dev/null | grep -A 1 "Name:" | grep "Address:" | awk '{print $2}')
if [ -z "$adr" ]; then
continue
fi
if [ "$adr" != "$ip" ]; then
echo "Bogus IP for $nume in /etc/hosts!"
fi
done