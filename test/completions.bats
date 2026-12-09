#!/usr/bin/env bats

load test_helper

# Run the real nodenv-completions, which only asks a command for completions if
# it finds the "Provide nodenv completions" magic comment at the start of a line.
setup() {
  PATH="$PATH:${BATS_TEST_DIRNAME}/../node_modules/@nodenv/nodenv/libexec"
}

@test "nodenv-completions alias" {
  create_versions 4.4.4
  create_alias my-alias 4.4.4

  run nodenv-completions alias

  assert_success
  assert_line --index 0 "--help"
  assert_line "--auto"
  assert_line "--list"
  assert_line "4.4"
  assert_line "my-alias"
  refute_line "4.4.4"
}

@test "nodenv-completions alias <name>" {
  create_versions 4.4.4 4.7.2

  run nodenv-completions alias 4

  assert_success
  assert_line --index 0 "--help"
  assert_line "--auto"
  assert_line "--remove"
  assert_line "4.4.4"
  assert_line "4.7.2"
}

@test "nodenv-completions unalias" {
  create_versions 4.4.4
  create_alias my-alias 4.4.4
  create_alias other-alias 4.4.4

  run nodenv-completions unalias

  assert_success
  assert_line --index 0 "--help"
  assert_line "my-alias"
  assert_line "other-alias"
  refute_line "4.4.4"
}
