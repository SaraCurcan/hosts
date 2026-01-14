#!/bin/bash

func() {
    local x="$1"
    local ip="$2"
    local dns="$3"
    adr=$(nslookup "$x" "$dns" 2>/dev/null | grep -A 1 "Name:" | grep "Address:" | awk '{print $2}')
    if [ -z "$adr" ]; then
        return
    fi
    if [ "$adr" != "$ip" ]; then
    echo "Bogus IP for $x in /etc/hosts!"
    fi

}
while read -r ip nume; do
case "$ip" in
    \#*|"")
        continue
        ;;
esac
func "$nume" "$ip" "8.8.8.8"
done < /etc/hosts