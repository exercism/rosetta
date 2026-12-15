#!/usr/bin/env bash

# Synopsis:
# Test Rosetta: run the unit tests, then run Rosetta against
# each request in test/fixtures/requests/ and compare its response with the
# expected one.
# With track slugs, run the shared tests, such as the engine's, and only those
# tracks' tests: their language tests, golden tests, fuzz tests and request
# tests.

# Arguments:
# $@: track slugs (optional, limits the tests to the shared ones and those tracks')

# Output:
# The unit test results, and the diff of any request test whose response
# doesn't match expected_response.json.

# Example:
# ./bin/run-tests.sh
# ./bin/run-tests.sh ruby
# ./bin/run-tests.sh javascript typescript

# Stop executing when a command returns a non-zero return code
set -e

exit_code=0

if [ $# -eq 0 ]; then
    bundle exec rake test
else
    bundle exec rake test_shared

    shopt -s nullglob
    golden_tracks=0
    for track_slug in "$@"; do
        # Test names and files use underscores where track slugs use hyphens.
        name="${track_slug//-/_}"
        for test_file in test/languages/"${name}"/*_test.rb test/languages/"${name}"/*/*_test.rb; do
            bundle exec ruby -Itest "${test_file}"
        done
        if [ -d "test/golden/${track_slug}" ]; then golden_tracks=1; fi
    done

    # A track that isn't live yet has no golden data, and Minitest fails if
    # the pattern matches no tests.
    if [ ${golden_tracks} -eq 1 ]; then
        bundle exec ruby -Itest test/golden_test.rb -n "/\Atest_($(IFS='|'; echo "${*//-/_}"))_/"
    fi
    FUZZ_TRACKS="$(IFS=,; echo "$*")" bundle exec ruby -Itest test/fuzz_test.rb
fi

shopt -s nullglob
for track_slug in "${@:-*}"; do
    for test_dir in test/fixtures/requests/${track_slug}/*/; do
        test_dir="${test_dir%/}"
        response_file="${test_dir}/response.json"
        expected_response_file="${test_dir}/expected_response.json"

        bin/run.sh "${test_dir}/request.json" "${test_dir}" > /dev/null

        echo "${test_dir}: comparing response.json to expected_response.json"
        if ! diff <(jq -S . "${response_file}") <(jq -S . "${expected_response_file}"); then
            exit_code=1
        fi
    done
done

exit ${exit_code}
