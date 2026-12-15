#!/usr/bin/env bash
set -euo pipefail

BROWSER=${1:-chrome}
TAGS=${2:-}
HEADLESS=${3:-true}
LOGGING=${4:-true}

if [ -n "${JENKINS_HOME:-}" ]; then
  export SCALATEST_SPAN_SCALE_FACTOR=5.0
fi

SBT_ARGS=(
  "-Dbrowser=${BROWSER}"
  "-Dbrowser.option.headless=${HEADLESS}"
  "-Dbrowser.logging=${LOGGING}"
  "-Dscalatest.scalingFactor=${SCALATEST_SPAN_SCALE_FACTOR:-1.0}"
  "-Daccessibility.timeout=10.seconds"
)

if [ -n "${TAGS}" ]; then
  SBT_ARGS+=("-Dtags=${TAGS}")
fi

sbt "${SBT_ARGS[@]}" "clean; test"
