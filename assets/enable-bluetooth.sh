#!/bin/sh

stat /sbin/init | grep -q systemd
if [ $? -eq 0 ]; then
    systemctl start webos-bluetooth-service.service 
    exit
fi

stat /sbin/init | grep -q upstart
if [ $? -eq 0 ]; then
    start webos-bluetooth-service
    exit
fi

echo Unknown init system...
exit 1

