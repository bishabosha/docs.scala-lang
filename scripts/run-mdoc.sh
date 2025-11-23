#!/bin/bash
set -eux

cs launch --scala-version 3.7.4 org.scalameta::mdoc:2.8.0 -- \
  --in . \
  --out /tmp/mdoc-out/ \
  --classpath \
  $(cs fetch --scala-version 3.7.4 -p \
    org.scala-lang::toolkit:0.7.0 \
    org.scala-lang::toolkit-test:0.7.0 \
  ) \
  --scalac-options "-Xfatal-warnings -feature" \
  --no-link-hygiene \
  --include '**.md'

exit 0
