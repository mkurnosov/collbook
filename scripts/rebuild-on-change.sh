#!/bin/bash

WATCHED_FILE="../chapters/"

while true; do
    inotifywait -q -e modify,close_write "$WATCHED_FILE"
    echo "Rebuild..."
    ./build-html.sh
done

