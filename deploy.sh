#!/bin/sh
# Linux: update bubbles, or go back to an earlier version. The data stays.
#
#   ./deploy.sh          the latest version
#   ./deploy.sh 0.4.0    exactly this one, newer or older
#
# It lies next to compose.yaml. What it does: downloads the version, makes a backup, starts the
# version and waits until it works. The chosen version is kept in the file compose.override.yaml.
set -eu
cd "$(dirname "$0")"

IMAGE=ghcr.io/rdh0800/bubbles
WAIT=${WAIT:-120}

# say prints a step, stop prints the reason and ends
say() { printf '%s\n' "$*"; }
stop() { printf 'Stopped: %s\n' "$*" >&2; exit 1; }

# version_of tells which version an image or a container is
version_of() {
  docker inspect --format '{{ index .Config.Labels "org.opencontainers.image.version" }}' "$1" 2>/dev/null || true
}

# health_of tells whether a container works: starting, healthy, unhealthy
health_of() {
  docker inspect --format '{{ if .State.Health }}{{ .State.Health.Status }}{{ else }}{{ .State.Status }}{{ end }}' "$1" 2>/dev/null || true
}

# container prints the id of the container of bubbles, also of a stopped one
container() { docker compose ps --all --quiet bubbles; }

[ $# -le 1 ] || stop "one version at most, like 0.4.0"
[ -f compose.yaml ] || stop "there is no compose.yaml next to this script"
docker compose version >/dev/null 2>&1 || stop "docker compose does not work: is Docker installed, does it need sudo?"

wanted=${1:-latest}
wanted=${wanted#v}
now=$(container)
# Just started: it needs a moment to say whether it works
waited=0
while [ "$(health_of "$now")" = starting ] && [ "$waited" -lt 40 ]; do sleep 1; waited=$((waited + 1)); done
# The version to go back to: the one that runs, if it works
before=
[ "$(health_of "$now")" != healthy ] || before=$(version_of "$now")

# 1. Download first: without the internet or with a wrong number nothing changes
say "Downloading $wanted"
docker pull --quiet "$IMAGE:$wanted" >/dev/null || stop "cannot download the version $wanted"
if [ "$wanted" = latest ]; then
  # Remember the number, not "latest": then it is clear what to go back to
  wanted=$(version_of "$IMAGE:latest")
  [ -n "$wanted" ] || stop "the image does not tell its version"
  docker tag "$IMAGE:latest" "$IMAGE:$wanted"
fi
if [ "$before" = "$wanted" ]; then
  say "Version $wanted is running already"
  exit 0
fi

# 2. A backup. A version that does not work cannot make one: then going back is more important
if [ -n "$before" ]; then
  say "Making a backup"
  docker compose exec -T bubbles /bubbles backup || stop "there is no backup, so nothing was changed"
elif [ -n "$now" ]; then
  say "The running version does not work: going on without a new backup"
fi

# 3. Remember the version and start it. With sudo the file still belongs to whoever has compose.yaml
cat > compose.override.yaml <<EOF
# Written by deploy.sh: which version runs. Your settings belong into compose.yaml
services:
  bubbles:
    image: $IMAGE:$wanted
    pull_policy: missing
EOF
chown "$(stat -c %u:%g compose.yaml)" compose.override.yaml 2>/dev/null || true
say "Starting $wanted"
docker compose up --detach bubbles

# 4. Wait until it works
waited=0
while [ "$(health_of "$(container)")" != healthy ]; do
  if [ "$waited" -ge "$WAIT" ]; then
    docker compose logs --tail 20 bubbles >&2
    [ -z "$before" ] || say "To go back: $0 $before" >&2
    stop "version $wanted does not work, its last messages are above"
  fi
  sleep 2
  waited=$((waited + 2))
done
if [ -n "$before" ]; then
  say "Done: $wanted works. To go back: $0 $before"
else
  say "Done: $wanted works"
fi
