defmodule AoC.Day01Test do
  use ExUnit.Case, async: true

  import AoC.Day01

  @example """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  test "part 1 example" do
    assert part1(@example) == 186_276
  end

  test "part 2 example" do
    assert part2(@example) == 193_050
  end
end
