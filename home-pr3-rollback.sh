#!/usr/bin/env bash
set -euo pipefail
target='/home/yk/.config/systemd/user/hermes-gateway.service.d/30-pr3-candidate.conf'
expected='861bbfa189b56da71aaa9dbfa7048fe028c5278f5135771d8084c537ca6a8dfa'
if [[ ! -f "$target" ]]; then
  echo 'No candidate drop-in exists; no action taken.'
  exit 0
fi
actual="$(sha256sum "$target")"
actual="${actual%% *}"
[[ "$actual" == "$expected" ]] || { echo 'Drop-in changed; refusing rollback.' >&2; exit 1; }
rm -- "$target"
systemctl --user daemon-reload
systemctl --user restart hermes-gateway.service
systemctl --user show hermes-gateway.service -p ActiveState -p MainPID -p ExecStart -p ExecStartPre -p ExecStopPost
