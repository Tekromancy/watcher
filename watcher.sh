#!/bin/sh
export ${WATCHER_TASK:='echo watcher'}

inotifywait \
  -m "." \
  -e create \
  -e modify \
  | while read -r directory events filename
    do 
      ${WATCHER_TASK}
    done
