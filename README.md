cat /tmp/.agent_runner.log
ps aux | grep -i agent

kill "$(cat /tmp/.agent_runner.pid)" 2>/dev/null
pkill -f /tmp/agent
rm -f /tmp/.agent_runner.pid
