# Can I leave my coding agent running when my phone goes offline?

[Русский](README.md) · [JetVPS for development](https://jetvps.cloud/en/ai/vibecoding/)
[Build your tmux commands](https://jetvps-cloud.github.io/mobile-vibe-coding/#en) · [Full guide in Russian](https://jetvps.cloud/blog/codex-s-telefona/)

Test your Linux host with a simple timer before you start Codex CLI, Claude Code or OpenCode. This works on any provider. You need shell access and tmux. No API credentials, model calls or JetVPS account are required.

## Try it over two SSH connections

Copy [check-session.sh](check-session.sh) to your host and read it. In its directory, as your regular user, run

```sh
sh check-session.sh start
sleep 2
sh check-session.sh check
```

Note the values, e.g. `pid=4102 tick=2`. Disconnect. Wait several seconds and sign in from a phone as the same user on the same host. Return to the script directory and run

```sh
sh check-session.sh check
```

A stable PID and increasing tick count show that the process survived. The test stops after 600 ticks, about ten minutes. To end early, run `sh check-session.sh stop`. The test runs on a separate tmux socket called `jetvps-phone-test` with session name `phone-demo`. A second start during the test fails without replacing the session. The script makes no network requests and opens no network ports.

## Use it for real work

From your project folder, run `tmux new-session -s work`. Check `pwd` and `git status --short`. Launch your configured CLI inside the session, e.g. `codex`, `claude` or `opencode`. Ask for a read-only tour of the tests. Detach with Ctrl+B, then D. From your phone, connect via SSH and run `tmux attach-session -t work`.

Use a separate SSH key for the phone and verify the host fingerprint independently. Review any approval request before continuing. If the session disappeared, check `hostname`, `whoami`, `uptime` and `tmux ls`. A reboot or a host policy that stops user processes on logout can end the session. Commit and back up your work.
