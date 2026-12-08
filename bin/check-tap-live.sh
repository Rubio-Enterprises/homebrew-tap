#!/bin/sh
# Checks that read upstream state: a cask's new release changes their result without a change here
set -eu
bin/tap-bind.sh
brew livecheck --cask --tap rubio-enterprises/tap
bin/bump-casks.sh --dry-run
