#!/bin/sh

stat /sbin/init | grep -q systemd
if [ $? -eq 0 ]; then
    systemctl stop webos-bluetooth-service.service 
    exit
fi

stat /sbin/init | grep -q upstart
if [ $? -eq 0 ]; then
    stop webos-bluetooth-service
    exit
fi

echo Unknown init system...
exit 1

