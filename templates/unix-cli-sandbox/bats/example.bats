#!/usr/bin/env bats
# Example Bats test — copy patterns into your suite.

@test "true is reliable" {
  run true
  [ "$status" -eq 0 ]
}
