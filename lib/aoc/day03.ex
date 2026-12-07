defmodule AoC.Day03 do
  @moduledoc "https://adventofcode.com/2026/day/3"

  def part1(input) do
    {coords, grid_size} = parse(input)

    coords
    |> Enum.reduce(0, fn coord, acc ->
      acc + count_squares_for_coord(coord, coords, grid_size)
    end)
  end

  def part2(input) do
    input
    |> parse()

    nil
  end

  def count_squares_for_coord({x, y}, coords, grid_size) do
    for n <- 1..(grid_size - 1) do
      candidates = [{x + n, y}, {x, y + n}, {x + n, y + n}]
      if Enum.all?(candidates, &Enum.member?(coords, &1)), do: 1, else: 0
    end
    |> Enum.sum()
  end

  defp to_coords(rows) do
    for {row, x} <- Enum.with_index(rows),
        {char, y} <- row |> String.graphemes() |> Enum.with_index(),
        char == "#",
        into: MapSet.new(),
        do: {x, y}
  end

  def parse(input) do
    rows = String.split(input, "\n", trim: true)

    {to_coords(rows), length(rows)}
  end
end
