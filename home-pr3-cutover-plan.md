# Home PR 3 cutover
Status: prepared only, NOT installed or restarted.
Code commit: f2bca2765494b98c4366a94745001d0197f5677e.
Candidate: /home/yk/hermes-pr3-candidate-20261002
Original: /home/yk/hermes-agent at b6b53c69a6ed49cb099cf1bfe76b5e6edd718e5a with 3 modified files and untracked tinker-atropos.
Candidate includes PR 3 and exact existing capture-only patch. Separate Python interpreter, site-packages, Linux console scripts and Node modules are prepared.
Prior validation: 49 cron tests passed, 1 Windows-only skipped. Isolated capture-only guard: tools=0.
Prepared combined systemd unit passed systemd-analyze --user verify. Rollback passed bash -n.

## Before activation
Recheck candidate clean status and code file hashes; verify the original dirty files remain unchanged.
Recheck the baseline service hashes below and require that the destination drop-in is absent.
Confirm no active gateway turns/cron jobs through canonical status, then obtain authorization for the reviewed restart.
Re-run the isolated capture-only guard using the candidate interpreter.
Take private backups of the unit and existing drop-ins without printing secrets.

## Activation
Exclusively create /home/yk/.config/systemd/user/hermes-gateway.service.d/30-pr3-candidate.conf from home-pr3-cutover.conf (refuse overwrite).
Run systemctl --user daemon-reload.
Read back ExecStart, ExecStartPre, ExecStopPost, HERMES_CODE_ROOT, VIRTUAL_ENV and PATH.
Run systemctl --user restart hermes-gateway.service.
Check guard success, active state, new PID, /proc executable/argv, candidate import source and platform readiness.
Do not count active alone as complete. Do not send test messages without explicit authorization.

## Rollback
Run bash /home/yk/hermes-pr3-candidate-20261002/home-pr3-rollback.sh only when rollback is required.
It verifies the exact prepared drop-in hash, removes only that file, reloads systemd and restarts the previous configuration.
Then verify original interpreter/source paths, guard success and platform readiness.
It does not undo messages/jobs already executed; never reset, stash or clean the original checkout.
The original unit and existing drop-ins remain untouched throughout.

Prepared drop-in SHA256: 861bbfa189b56da71aaa9dbfa7048fe028c5278f5135771d8084c537ca6a8dfa

Baseline configuration SHA256:
{
  "/home/yk/.config/systemd/user/hermes-gateway.service": "a4142261f05258041bb6148260d1126720989ca885250969bac4754254844aa3",
  "/home/yk/.config/systemd/user/hermes-gateway.service.d/10-hermes-home.conf": "ea6810000c31f8c3606b4d74270e6eeb0d8cf044b80b9c7513d9dade099efbdb",
  "/home/yk/.config/systemd/user/hermes-gateway.service.d/20-reflection-capture-guard.conf": "8eceb55a09b2262ee10dbececf6776b2bcacce85e56976a9ec14a418ea4d71f1"
}
