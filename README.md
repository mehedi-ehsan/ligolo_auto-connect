## Agent Process Monitoring and Cleanup

Use the following commands to inspect, monitor, and stop the agent process.

### 1. Check Agent Logs

View the agent runner log to inspect its execution status and troubleshoot potential issues.

```bash
cat /tmp/.agent_runner.log
```

### 2. Check Running Agent Processes

Identify currently running processes associated with the agent.

```bash
ps aux | grep -i agent
```

### 3. Stop the Agent Process

Terminate the agent using its stored PID:

```bash
kill "$(cat /tmp/.agent_runner.pid)" 2>/dev/null
```

### 4. Terminate Remaining Agent Processes

Stop processes matching the `/tmp/agent` command-line pattern:

```bash
pkill -f /tmp/agent
```

### 5. Remove the PID File

Remove the stored PID file after stopping the agent:

```bash
rm -f /tmp/.agent_runner.pid
```

**Note:** These commands are intended for authorized lab cleanup. Verify the target process before terminating it, particularly when using `pkill -f`.
