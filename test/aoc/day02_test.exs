defmodule AoC.Day02Test do
  use ExUnit.Case, async: true

  import AoC.Day02

  # {program, expected distance} from the puzzle text
  @part1_examples [
    {"obbvb", 16},
    {"roygbv", 11},
    {"vbgyor", 30},
    {"vvvvvv", 35}
  ]

  for {program, expected} <- @part1_examples do
    @program program
    @expected expected
    test "part 1: #{program} travels #{expected}" do
      assert part1(@program) == @expected
    end
  end

  # {program, expected distance after rearranging} from the puzzle text
  @part2_examples [
    {"rybryb", 32},
    {"vrvbvg", 33},
    {"groovyyoyo", 55},
    {"roygbvroygbvroygbv", 103}
  ]

  for {program, expected} <- @part2_examples do
    @program program
    @expected expected
    test "part 2: #{program} travels #{expected}" do
      assert part2(@program) == @expected
    end
  end
end
