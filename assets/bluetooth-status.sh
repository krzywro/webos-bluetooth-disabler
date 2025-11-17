#!/bin/sh

stat /sbin/init | grep -q systemd
if [ $? -eq 0 ]; then
    systemctl status webos-bluetooth-service.service | sed -n "s/^.*Active:\\s\\(\\S*\\).*$/\\1/p"
    exit
fi

stat /sbin/init | grep -q upstart
if [ $? -eq 0 ]; then
    status webos-bluetooth-service | sed -n -e '/start/{s/.*start.*/active/p}' -e '/stop/{s/.*stop.*/inactive/p}'
    exit
fi

echo Unknown init system...
exit 1

