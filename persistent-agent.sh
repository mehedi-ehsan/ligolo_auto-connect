#!/bin/bash
# persistent-agent.sh

AGENT_PATH="/tmp/agent"
PROXY_ADDR="172.16.8.120:21601"
PID_FILE="/tmp/.agent_runner.pid"
LOG_FILE="/tmp/.agent_runner.log"

# Prevent a second copy of this watchdog from running
if [ -f "$PID_FILE" ]; then
    OLD_PID=$(cat "$PID_FILE")
    if kill -0 "$OLD_PID" 2>/dev/null; then
        echo "Watchdog already running (PID $OLD_PID). Exiting."
        exit 1
    fi
fi
echo $$ > "$PID_FILE"

while true; do
    # Kill any stray agent process before starting a fresh one
    pkill -f "$AGENT_PATH" 2>/dev/null

    echo "$(date '+%H:%M:%S') Starting agent..." >> "$LOG_FILE"
    "$AGENT_PATH" -connect "$PROXY_ADDR" --ignore-cert >> "$LOG_FILE" 2>&1 &
    AGENT_PID=$!

    # Block here until the agent process itself exits (crash, kill, network drop)
    wait "$AGENT_PID"

    echo "$(date '+%H:%M:%S') Agent exited, reconnecting in 5s..." >> "$LOG_FILE"
    sleep 5
done
