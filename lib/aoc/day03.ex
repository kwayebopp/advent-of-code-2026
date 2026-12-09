defmodule AoC.Day03 do
  @moduledoc "https://adventofcode.com/2026/day/3"

  def part1(input) do
    {coords, grid_size} = parse(input)

    Enum.sum_by(coords, &count_squares_for_coord(&1, coords, grid_size))
  end

  def part2(input) do
    {coords, grid_size} = parse(input)

    Enum.sum_by(coords, &count_rotated_squares_for_coord(&1, coords, grid_size))
  end

  defp count_squares_for_coord({x, y}, coords, grid_size) do
    max_n = min(grid_size - 1 - x, grid_size - 1 - y)

    Enum.count(1..max_n//1, fn n ->
      candidates = [{x + n, y}, {x, y + n}, {x + n, y + n}]
      Enum.all?(candidates, &MapSet.member?(coords, &1))
    end)
  end

  # side {a, b} with a >= 1, b >= 0; each next side turns {u, v} into {-v, u}
  defp count_rotated_squares_for_coord({x, y}, coords, grid_size) do
    for a <- 1..(grid_size - 1)//1,
        b <- 0..(grid_size - 1 - a)//1,
        reduce: 0 do
      acc ->
        candidates = [{x + a, y + b}, {x + a - b, y + b + a}, {x - b, y + a}]

        if Enum.all?(candidates, &MapSet.member?(coords, &1)), do: acc + 1, else: acc
    end
  end

  defp to_coords(rows) do
    for {row, x} <- Enum.with_index(rows),
        {char, y} <- row |> String.graphemes() |> Enum.with_index(),
        char == "#",
        into: MapSet.new(),
        do: {x, y}
  end

  defp parse(input) do
    rows = String.split(input, "\n", trim: true)

    {to_coords(rows), length(rows)}
  end
end
