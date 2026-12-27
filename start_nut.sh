#!/bin/bash
sudo /lib/nut/dummy-ups -a dummy &
sleep 2
sudo /usr/sbin/upsd &