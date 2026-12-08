#!/usr/bin/env bash
# Checks that mvn on PATH is the expected Maven version, runs on the expected Java major version,
# and is the one MAVEN_HOME points to. Expects EXPECTED_JAVA and EXPECTED_MAVEN in the environment.
set -euo pipefail

mvn_output="$(mvn -v)"
echo "${mvn_output}"

if ! grep -q "Apache Maven ${EXPECTED_MAVEN} " <<< "${mvn_output}"; then
  echo "::error::Expected Maven ${EXPECTED_MAVEN}"
  exit 1
fi
if ! grep -Eq "Java version: ${EXPECTED_JAVA}([.+,]|$)" <<< "${mvn_output}"; then
  echo "::error::Expected Java ${EXPECTED_JAVA}"
  exit 1
fi
mvn_home_on_path="$(dirname "$(dirname "$(command -v mvn)")")"
if [[ "${MAVEN_HOME}" != "${mvn_home_on_path}" ]]; then
  echo "::error::MAVEN_HOME (${MAVEN_HOME}) is not the mvn on PATH (${mvn_home_on_path})"
  exit 1
fi
