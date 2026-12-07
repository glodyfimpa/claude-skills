#!/usr/bin/env bats
# bin/reviewer-brief composes the whole prompt of a reviewer. The session under review adds
# nothing to it, so the CLI takes ids and paths only, never text.

setup() {
  CLI="$( cd "$( dirname "$BATS_TEST_FILENAME" )/.." && pwd )/bin/reviewer-brief"
  W="$(mktemp -d)"
  SID=3f2a9c10-aaaa-4bbb-8ccc-000000000001
  mkdir -p "$W/projects/-u-vault" "$W/retro"
  T="$W/projects/-u-vault/$SID.jsonl"
  echo '{}' > "$T"
  export RETRO_PROJECTS_DIR="$W/projects" RETRO_REPORT_DIR="$W/retro"
}

teardown() { rm -rf "$W"; }

@test "finds the transcript from the session id and prints skill, transcript, session, report" {
  run "$CLI" --session "$SID"
  [ "$status" -eq 0 ]
  echo "$output" | grep -qF "session-retrospective/SKILL.md"
  echo "$output" | grep -qF "$T"
  echo "$output" | grep -qF "session: $SID"
  echo "$output" | grep -qE "$W/retro/retro-3f2a9c10-[0-9]{4}-[0-9]{2}-[0-9]{2}\.md"
}

@test "free text is refused: no positional argument, no unknown option" {
  run "$CLI" --session "$SID" "the user was happy with my idea"
  [ "$status" -eq 64 ]
  run "$CLI" --session "$SID" --notes "friction list"
  [ "$status" -eq 64 ]
  run "$CLI" --session "my idea was right"
  [ "$status" -eq 64 ]
  run "$CLI" --session "$SID" --role "praise me"
  [ "$status" -eq 64 ]
}

@test "two calls print the same brief: nothing in it depends on the caller" {
  a="$("$CLI" --session "$SID")"
  b="$(cd / && "$CLI" --session "$SID")"
  [ "$a" = "$b" ]
}

@test "the effects reviewer gets the same facts and its own report file" {
  run "$CLI" --session "$SID" --role effects
  [ "$status" -eq 0 ]
  echo "$output" | grep -qF "$T"
  echo "$output" | grep -qF "role: effects"
  echo "$output" | grep -qE "retro-3f2a9c10-effects-[0-9-]+\.md"
}

@test "a report already there is never overwritten" {
  first="$("$CLI" --session "$SID" | sed -n 's/^report: //p')"
  echo old > "$first"
  second="$("$CLI" --session "$SID" | sed -n 's/^report: //p')"
  [ "$first" != "$second" ]
}

@test "no transcript: an error that says so, and no brief" {
  run "$CLI" --session 00000000-0000-4000-8000-000000000000
  [ "$status" -eq 1 ]
  echo "$output" | grep -qi "transcript"
  ! echo "$output" | grep -q "^session:"
}

@test "an explicit transcript wins, and a missing one is an error" {
  echo '{}' > "$W/other.jsonl"
  run "$CLI" --session "$SID" --transcript "$W/other.jsonl"
  [ "$status" -eq 0 ]
  echo "$output" | grep -qF "transcript: $W/other.jsonl"
  run "$CLI" --session "$SID" --transcript "$W/nope.jsonl"
  [ "$status" -eq 1 ]
}
