Configuration for the [Pi agent harness](https://pi.dev/).

# Directory structure

bin/
  Sandbox scripts for the Pi agent harness.

etc/
  Goes into ~/.pi/agent

# Local LLM deployment

Create an SSH tunnel from the host running the Pi agent harness to the
host running the LLM server if the two are running on separate hosts.

```bash
ssh -N -L 1337:localhost:1337 LLM_SERVER_HOST
```
