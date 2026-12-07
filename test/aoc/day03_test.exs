defmodule AoC.Day03Test do
  use ExUnit.Case, async: true

  import AoC.Day03

  # {name, map, expected number of squares} from the puzzle text
  @part1_examples [
    {"one large corner square",
     """
     #...#
     .....
     .....
     .....
     #...#
     """, 1},
    {"one offset square",
     """
     .#..#
     .....
     .....
     .#..#
     .....
     """, 1},
    {"one 2x2 block",
     """
     .....
     .....
     .##..
     .##..
     .....
     """, 1},
    {"one square among noise",
     """
     #.###
     .##.#
     ##.##
     .#.#.
     .##.#
     """, 1},
    {"two nested squares",
     """
     #..#
     .##.
     .##.
     #..#
     """, 2},
    {"two overlapping squares",
     """
     #...#
     .....
     ..#.#
     .....
     #.#.#
     """, 2},
    {"two offset squares",
     """
     #...#..
     .......
     ..#...#
     .......
     #...#..
     .......
     ..#...#
     """, 2},
    {"two squares among noise",
     """
     .##..
     .##.#
     .....
     #.##.
     ..##.
     """, 2},
    {"four small and one large",
     """
     #.#.#
     .....
     #.#.#
     .....
     #.#.#
     """, 5},
    {"full 5x5 grid",
     """
     #####
     #####
     #####
     #####
     #####
     """, 30}
  ]

  for {name, map, expected} <- @part1_examples do
    @map map
    @expected expected
    test "part 1: #{name} has #{expected}" do
      assert part1(@map) == @expected
    end
  end

  @tag :skip
  test "part 2 example" do
    assert part2("") == nil
  end
end
