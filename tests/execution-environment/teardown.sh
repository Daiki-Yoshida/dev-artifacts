#!/usr/bin/env bash
# Local Docker + Compose, with alpine:3.20 already cached. No pulls or host mounts.
set -euo pipefail
trap 'echo "Check failed at line $LINENO" >&2' ERR
cd "$(dirname "$0")/../.."
[[ $(docker context inspect --format '{{.Endpoints.docker.Host}}') == unix://* && -z ${DOCKER_HOST:-} ]] || {
    echo 'Select a local Unix-socket Docker context and unset DOCKER_HOST.' >&2
    exit 1
}
docker image inspect alpine:3.20 >/dev/null
mkdir -p ./tmp
trial=$(mktemp -d ./tmp/dev-artifacts-dim-XXXXXXXXXXXX)
a=${trial##*/}
a=${a,,}
b=$a-parallel
cd "$trial"
label=dev-artifacts.dim.worker
printf 'Test environments: %s, %s\n' "$a" "$b"

compose() {
    local project=$1
    shift
    docker compose --env-file /dev/null -p "$project" -f - "$@" <<'YAML'
services:
  app:
    image: alpine:3.20
    pull_policy: never
    command: ["sleep", "600"]
    stop_grace_period: 1s
    volumes:
      - state:/state
volumes:
  state: {}
networks:
  default:
    internal: true
YAML
}

remove_workers() {
    local ids id
    ids=$(docker ps -aq --no-trunc --filter "label=$label=$1") || return 1
    if [[ -n $ids ]]; then
        while IFS= read -r id; do
            docker rm -f "$id" >/dev/null || return 1
        done <<< "$ids"
    fi
}

cleanup() {
    local result=$? project
    for project in "$a" "$b"; do
        remove_workers "$project" || result=1
        # Only this disposable fixture discards its test data.
        compose "$project" down --volumes || result=1
    done
    cd ../.. || exit 1
    rmdir "$trial" || result=1
    exit "$result"
}
trap cleanup EXIT

spawn_workers() {
    # Simulate a tool that starts containers outside the Compose definition.
    local opts=(--pull=never --network none --label "$label=$1")
    docker run "${opts[@]}" --name "$1-live" -d alpine:3.20 sleep 600 >/dev/null
    docker run "${opts[@]}" --name "$1-finished" alpine:3.20 true
}

withdraw() {
    compose "$1" stop app
    remove_workers "$1"
    compose "$1" down
}

assert_withdrawn() {
    local remaining
    remaining=$(docker ps -aq --filter "label=com.docker.compose.project=$1")
    [[ -z $remaining ]]
    remaining=$(docker ps -aq --filter "label=$label=$1")
    [[ -z $remaining ]]
    remaining=$(docker network ls -q --filter "label=com.docker.compose.project=$1")
    [[ -z $remaining ]]
    docker volume inspect "${1}_state" >/dev/null
}

for project in "$a" "$b"; do
    compose "$project" up -d
    compose "$project" exec -T app sh -c 'echo "$1" > /state/marker' sh "$project"
    spawn_workers "$project"
done
other=$(compose "$b" ps -q app)
[[ -n $other ]]

compose "$a" down
[[ $(docker inspect -f '{{.State.Status}}' "$a-live") == running ]]
[[ $(docker inspect -f '{{.State.Status}}' "$a-finished") == exited ]]
echo 'Compose alone left a running worker and a stopped worker.'

compose "$a" up -d
withdraw "$a"
assert_withdrawn "$a"
[[ $(compose "$b" ps -q app) == "$other" ]]
[[ $(docker inspect -f '{{.State.Status}}' "$b-live") == running ]]
[[ $(docker inspect -f '{{.State.Status}}' "$b-finished") == exited ]]
[[ $(compose "$b" exec -T app cat /state/marker) == "$b" ]]
echo 'Target containers and network gone. Parallel environment unchanged.'

compose "$a" up -d
[[ $(compose "$a" exec -T app cat /state/marker) == "$a" ]]
echo 'Target data available after restart.'

# Retry when Compose has already removed its own services.
spawn_workers "$a"
compose "$a" down
withdraw "$a"
assert_withdrawn "$a"
[[ $(compose "$b" ps -q app) == "$other" ]]
echo 'Retry removed workers left after partial teardown.'
