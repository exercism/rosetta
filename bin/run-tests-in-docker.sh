#!/usr/bin/env bash

# Synopsis:
# Test Rosetta's Docker image by running it against the requests in
# test/fixtures/requests/ and comparing its responses with the expected ones.
# One container answers every request.

# Arguments:
# $@: track slugs (optional, limits the tests to those tracks)

# Output:
# The diff of any test whose response doesn't match expected_response.json.
# If a test fails, also prints the container's log.

# Environment:
# SKIP_BUILD: skip building the image

# Example:
# ./bin/run-tests-in-docker.sh
# SKIP_BUILD=1 ./bin/run-tests-in-docker.sh ruby python

set -euo pipefail

container_port=9876
container_url="http://localhost:${container_port}"
exit_code=0

if [[ -z "${SKIP_BUILD:-}" ]]; then
    docker build --rm -t exercism/rosetta .
fi

container_id=$(docker run --detach --publish ${container_port}:8080 exercism/rosetta)

cleanup() {
    status=$?
    if [[ ${status} -ne 0 ]]; then
        echo "The container's log:"
        docker logs "${container_id}" 2>&1 || true
    fi
    docker rm --force "${container_id}" > /dev/null
}
trap cleanup EXIT

attempts=0
until curl --silent --output /dev/null "${container_url}/"; do
    attempts=$((attempts + 1))
    if [[ ${attempts} -ge 150 ]]; then
        echo "The container didn't start within 30 seconds"
        exit 1
    fi
    sleep 0.2
done

for track_slug in "${@:-*}"; do
    for test_dir in test/fixtures/requests/${track_slug}/*/; do
        if [[ ! -f "${test_dir}request.json" ]]; then
            [[ "${track_slug}" == "*" ]] && continue
            echo "${track_slug} has no request tests"
            exit_code=1
            continue
        fi
        test_dir="${test_dir%/}"
        response_file="${test_dir}/response.json"
        expected_response_file="${test_dir}/expected_response.json"

        response=$(jq -n --rawfile b "${test_dir}/request.json" '{body: $b}' |
            curl --silent --show-error --max-time 60 --data-binary @- "${container_url}/2015-03-31/functions/function/invocations")

        echo "${test_dir}: comparing response.json to expected_response.json"
        if ! jq '.body | fromjson' <<< "${response}" > "${response_file}"; then
            echo "The response has no JSON body: ${response}"
            exit_code=1
        elif ! diff <(jq -S . "${response_file}") <(jq -S . "${expected_response_file}"); then
            exit_code=1
        fi
    done
done

exit ${exit_code}
