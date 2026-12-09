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

  # {name, map, expected number of squares at any rotation} from the puzzle text
  @part2_examples [
    {"one grid-aligned square",
     """
     #...#
     .....
     .....
     .....
     #...#
     """, 1},
    {"one tilted square",
     """
     .#...
     ....#
     .....
     #....
     ...#.
     """, 1},
    {"one diamond",
     """
     ..#..
     .....
     #...#
     .....
     ..#..
     """, 1},
    {"one shallow tilted square",
     """
     ....#..
     .......
     #......
     .......
     ......#
     .......
     ..#....
     """, 1},
    {"3x3 lattice",
     """
     #..#..#
     .......
     .......
     #..#..#
     .......
     .......
     #..#..#
     """, 6},
    {"tilted 3x3 lattice",
     """
     ..#....
     ....#..
     .#....#
     ...#...
     #....#.
     ..#....
     ....#..
     """, 6},
    {"squares among noise",
     """
     #.###
     .##.#
     ##.##
     .#.#.
     .##.#
     """, 5},
    {"full 7x7 grid",
     """
     #######
     #######
     #######
     #######
     #######
     #######
     #######
     """, 196}
  ]

  for {name, map, expected} <- @part2_examples do
    @map map
    @expected expected
    test "part 2: #{name} has #{expected}" do
      assert part2(@map) == @expected
    end
  end
end
