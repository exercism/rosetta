#!/usr/bin/env bash

# Synopsis:
# Check quickly that an already built Docker image works: YJIT is enabled, every
# grammar loads, and the image starts and answers a few requests.
# CI runs this. To run every request against the image, use
# bin/run-tests-in-docker.sh.

# Output:
# The requests it sent. If a check fails, also prints what went wrong.

# Example:
# ./bin/check-docker-image.sh

set -euo pipefail

docker run --rm --entrypoint ruby exercism/rosetta \
    -e 'abort "YJIT is not enabled" unless RubyVM::YJIT.enabled?'

# The requests below use only a few grammars, so this loads all of them.
docker run --rm --env EXERCISM_ENV=test --entrypoint ruby exercism/rosetta \
    -r bundler/setup -r ./lib/rosetta \
    -e 'Rosetta::Engine::Grammar::CONFIG.each_key { |name| Rosetta::Engine::Grammar[name] }'

SKIP_BUILD=1 bin/run-tests-in-docker.sh ruby csharp python sqlite typescript
