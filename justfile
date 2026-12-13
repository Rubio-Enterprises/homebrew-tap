# host-first: macos
set positional-arguments
set shell := ["bash", "-euo", "pipefail", "-c"]

export RUBIO_BUILD_GITHUB_TOKEN := env('GH_TOKEN', env('GITHUB_TOKEN', ''))
export REPO_DIR := justfile_directory()
export COMPOSE_PROJECT_NAME := "repo-" + sha256(justfile_directory())
unexport GIT_COMMON_DIR
export RUBIO_GIT_COMMON_DIR := `env -u GIT_COMMON_DIR git rev-parse --path-format=absolute --git-common-dir`

_run := if path_exists('/opt/standards') == 'true' { '' } else { 'docker compose run --rm -T dev' }
interactive := if path_exists('/opt/standards') == 'true' { '' } else { 'docker compose run --rm dev' }

# Show available recipes
_default:
    @just --list

# Build the dev image
build-dev:
    @if [ ! -d /opt/standards ]; then bin/build-dev.sh; fi

# Build the dev image, sync dependencies into volumes, and install git hooks
[macos]
setup: build-dev setup-macos

# Set up the macOS toolchain and shared config without requiring Docker
[macos]
setup-macos:
    bin/setup.sh
    @base="$(awk '/^FROM ghcr.io\/rubio-enterprises\/base:/ { print $2; exit }' Dockerfile)"; \
    test -n "$base"; mkdir -p .standards; \
    config="${STANDARDS_MACOS_CONFIG:-}"; \
    if test -n "$config"; then \
        source="$(dirname "$config")"; \
        test -f "$source/config/swiftlint.yml"; test -f "$source/mise/scope.sh"; test -f "$source/lefthook/standards.yml"; \
        for dir in config mise lefthook; do rm -rf ".standards/$dir"; cp -R "$source/$dir" ".standards/$dir"; done; \
    elif command -v docker >/dev/null 2>&1; then \
        cid="$(docker create "$base")"; trap 'docker rm "$cid" >/dev/null' EXIT; \
        docker cp "$cid:/opt/standards/." .standards/; \
    else \
        version="${base%@*}"; version="${version##*:}"; case "$version" in main) version=latest ;; v*) version="${version#v}" ;; esac; \
        tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT; \
        NODE_AUTH_TOKEN="${NODE_AUTH_TOKEN:-${GH_TOKEN:-${GITHUB_TOKEN:-}}}" env \
            'npm_config_@rubio-enterprises:registry=https://npm.pkg.github.com' \
            'npm_config_//npm.pkg.github.com/:_authToken=${NODE_AUTH_TOKEN}' \
            npm pack "@rubio-enterprises/standards@$version" --ignore-scripts --pack-destination "$tmp" >/dev/null; \
        tar -xzf "$tmp/"*.tgz -C "$tmp" --strip-components=1 package/config package/mise package/lefthook; \
        test -f "$tmp/config/swiftlint.yml"; test -f "$tmp/mise/scope.sh"; test -f "$tmp/lefthook/standards.yml"; \
        for dir in config mise lefthook; do rm -rf ".standards/$dir"; mv "$tmp/$dir" ".standards/$dir"; done; \
    fi
    @if command -v docker >/dev/null 2>&1; then docker compose run --rm -T dev /opt/standards/bin/install-hooks </dev/null; fi

# Run image Checks and macOS Checks on a local Mac
check:
    {{_run}} standards check </dev/null
    @if [ ! -d /opt/standards ]; then just check-macos; fi

# Run only macOS Checks; swept repositories keep their scoped local helper
[macos]
check-macos:
    if test -f bin/macos-env.sh; then . ./bin/macos-env.sh; fi; if git ls-files '*.swift' | grep -q .; then if test -x bin/check-swift.sh; then bin/check-swift.sh; else swiftlint lint --strict --config .standards/config/swiftlint.yml; fi; fi
    if test -d Formula || test -d Casks; then \
        if test -f bin/macos-env.sh; then . ./bin/macos-env.sh; fi; \
        git ls-files -z -- Formula/ Casks/ | LEFTHOOK_CONFIG=.standards/lefthook/standards.yml \
            lefthook run pre-commit --files-from-stdin --tag brew-style --no-auto-install --no-stage-fixed --no-fail-on-changes; \
    fi
    if test -x bin/check-macos.sh; then if test -f bin/macos-env.sh; then . ./bin/macos-env.sh; fi; bin/check-macos.sh; fi

# Bind, audit and style-check this tap on macOS, with JUnit results (the Test Gate runs it)
[macos]
test *args:
    bin/test.sh "$@"

# Run the tap's tests, then livecheck and the cask bump dry run, with native Homebrew on macOS
[group('host')]
[macos]
check-tap:
    bin/check-tap.sh

# Run livecheck and the cask bump dry run, which read upstream state, with native Homebrew on macOS
[group('host')]
[macos]
check-tap-live:
    bin/check-tap-live.sh

# Audit and bump outdated casks with native Homebrew on macOS
[group('host')]
[macos]
bump-casks *args:
    bin/tap-bind.sh
    brew audit --cask --tap rubio-enterprises/tap
    brew style "$(brew --repo rubio-enterprises/tap)/Casks"
    bin/bump-casks.sh "$@"

# Run formatters and fixers inside the container
fmt:
    {{_run}} standards fmt </dev/null

# Run pull-request conventions check inside the container
check-pr:
    {{_run}} standards check-pr </dev/null

# Regenerate the mise lock and every generated file
generate *args:
    @if [ -d /opt/standards ]; then standards lock; else docker run --rm -v "$PWD:$PWD" -w "$PWD" -e MISE_GITHUB_TOKEN -e GH_TOKEN "$(awk '/^FROM ghcr.io\/rubio-enterprises\/base:/ { print $2; exit }' Dockerfile)" standards lock </dev/null; fi
    @if [ ! -d /opt/standards ]; then bin/build-dev.sh; fi
    {{_run}} standards generate "$@" </dev/null

# Open interactive shell inside the dev container
shell:
    {{interactive}} bash

# Execute arbitrary command inside the dev container
exec *args:
    {{_run}} "$@" </dev/null

# Run a command that reads its request from a pipe or heredoc
pipe *args:
    {{_run}} "$@"
