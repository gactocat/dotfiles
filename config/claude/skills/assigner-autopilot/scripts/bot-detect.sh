#!/bin/bash
# Precheck of the Orca bot "assigner". Runs every 10 minutes from the bot's automation.
# It exits 0 only when <state_dir>/pending.json has something for the bot to read, so the bot's
# run (in its Home Chat) starts only then. Any other exit, including an error, skips the run.
#
#   bot-detect.sh            detect, reconcile, triage and queue the changes for the bot
#   DRY_RUN=1 bot-detect.sh  print the changes without saving state or pending.json
#   FORCE=1 bot-detect.sh    run outside the configured work hours
DIR="$(cd "$(dirname "$0")" && pwd)"
export PATH="/Applications/Orca.app/Contents/Resources/bin:/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:$PATH"
export ASSIGNER_AUTOPILOT_CONFIG="${ASSIGNER_AUTOPILOT_CONFIG:-$HOME/.config/assigner-autopilot/bot.json}"
args=(bot-detect)
[ -n "${DRY_RUN:-}" ] && args+=(--dry-run)
[ -n "${FORCE:-}" ] && args+=(--force)
exec /usr/bin/python3 "$DIR/autopilot.py" "${args[@]}"
