#!/bin/sh
### BEGIN INIT INFO
# Provides:          memgrow
# Required-Start:    $remote_fs $syslog
# Required-Stop:     $remote_fs $syslog
# Default-Start:     2 3 4 5
# Default-Stop:      0 1 6
# Short-Description: Memory grow demo
### END INIT INFO

case "$1" in
  start)
    echo "Starting memgrow demo..."
    /usr/bin/memgrow.sh &
    ;;
  stop)
    echo "Stopping memgrow demo..."
    pkill -f memgrow.sh
    ;;
  restart)
    $0 stop
    $0 start
    ;;
  *)
    echo "Usage: $0 {start|stop|restart}"
    exit 1
    ;;
esac
