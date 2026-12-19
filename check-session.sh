#!/bin/sh
# A separate tmux socket keeps this test away from your work sessions.
set -eu
server=jetvps-phone-test
session=phone-demo
case "${1:-}" in
  start)
    tmux -L "$server" new-session -d -s "$session" -n timer 'sh -c '"'"'
      i=0
      while [ "$i" -lt 600 ]; do
        printf "pid=%s tick=%s\n" "$$" "$i"
        i=$((i + 1))
        sleep 1
      done
    '"'"''
    echo 'Reconnect within 10 minutes and run sh check-session.sh check.'
    ;;
  check)
    tmux -L "$server" capture-pane -pt "=$session:" | awk '(/^pid=/) {line=$0} END {if (line=="") exit 1; print line}'
    ;;
  stop)
    tmux -L "$server" kill-session -t "=$session"
    ;;
  *)
    echo 'Usage: sh check-session.sh start|check|stop' >&2
    exit 2
    ;;
esac
