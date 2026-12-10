#!/usr/bin/env bash
# Use the same Linux compiler and units for a program link, one unit or a census.
set -euo pipefail

if [[ ${1:-} != --in-container ]]; then
    case "$#:${1:-}" in
        0:|1:--units) ;;
        2:--unit) [[ $2 =~ ^[a-zA-Z_][a-zA-Z_0-9]*$ ]] || { echo 'Expected a Pascal unit name' >&2; exit 2; } ;;
        *) echo "Usage: $0 [--unit NAME | --units]" >&2; exit 2 ;;
    esac
    cd "$(dirname "$0")/../.."
    project=$(pwd -P)
    mkdir -p .local/fpc
    image=cossacks3-fpc:lcl-i386
    container=${COSSACKS_FPC_CONTAINER:-cossacks3-decomp-fpc}
    template='{{.Image}}|{{.State.Running}}{{range .Mounts}}{{if eq .Destination "/workspace"}}|{{.Source}}|{{.RW}}{{end}}{{end}}{{range .Mounts}}{{if eq .Destination "/output"}}|{{.Source}}|{{.RW}}{{end}}{{end}}'
    if ! actual=$(docker container inspect --format "$template" "$container" 2>/dev/null); then
        docker create --platform linux/amd64 --user "$(id -u):$(id -g)" \
            --volume "$project:/workspace:ro" --volume "$project/.local/fpc:/output" \
            --workdir /workspace --entrypoint /bin/sleep --name "$container" "$image" infinity >/dev/null
        actual=$(docker container inspect --format "$template" "$container")
    fi
    image_id=$(docker image inspect --format '{{.Id}}' "$image")
    mount_spec="$project|false|$project/.local/fpc|true"
    case "$actual" in
        "$image_id|true|$mount_spec") ;;
        "$image_id|false|$mount_spec") docker start "$container" >/dev/null ;;
        *) echo "Container $container uses a different image or workspace." >&2; exit 1 ;;
    esac
    exec docker exec "$container" bash tools/fpc/build.sh --in-container "$@"
fi
shift
exec 9>/output/build.lock
flock 9
compiler=/tmp/cossacks-compilers/ppcross386
if [[ ! -x $compiler || ! -x ${compiler%/*}/fpcres || ! -f ${compiler%/*}/crt/crtbegin.o ||
      ! -f ${compiler%/*}/crt/crtend.o || tools/fpc/build-compiler.sh -nt $compiler ]]; then
    echo 'Preparing the amd64-hosted i386 compiler in this container...'
    mkdir -p "${compiler%/*}"
    bash tools/fpc/build-compiler.sh "$compiler"
fi
export PATH="${compiler%/*}:$PATH"
exec python3 tools/fpc/build-units.py "$compiler" /tmp/cossacks-fpc-build /output "$@"
