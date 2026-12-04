# Advent of Code 2026 (Elixir)

Versions are pinned in `.tool-versions` (asdf): Erlang 29.0.2, Elixir 1.20.1-otp-29.

## Usage

```sh
export AOC_SESSION=...   # session cookie from adventofcode.com, used to download inputs

mix aoc.gen 4            # create lib/aoc/day04.ex and test/aoc/day04_test.exs
mix test test/aoc/day04_test.exs   # run against the example (remove @tag :skip first)
mix aoc.run 4            # run both parts against the real input
mix aoc.run 4 2          # run part 2 only
```

Inputs are cached in `priv/inputs/` and git-ignored, since AoC asks that inputs not be shared.
Without `AOC_SESSION`, save the input to `priv/inputs/dayNN.txt` yourself.
Set `AOC_USER_AGENT` to override the User-Agent sent when downloading inputs.
