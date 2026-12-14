# Agent harness configuration

## Directory layout

The directories herein goes to $HOME. An underscore file prefix is a placeholder
for a dot to keep visibility in the working copy. I.e. the target of `_local` is
really `.local`.

## Local LLM deployment

Create a SSH tunnel from the host running the agent harness to the host running
the LLM inference server if the two are running on separate hosts.

```bash
ssh -N -L 9931:localhost:9931 LLM_SERVER_HOST
```
