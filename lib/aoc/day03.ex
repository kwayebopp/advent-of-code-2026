defmodule AoC.Day03 do
  @moduledoc "https://adventofcode.com/2026/day/3"

  # points are {x, y}: x increases to the right, y increases downward

  # grid-aligned: every step {n, 0} that fits in the grid
  def part1(input) do
    {coords, grid_size} = parse(input)

    for p <- coords,
        n <- 1..(grid_size - 1)//1,
        square?(p, {n, 0}, coords),
        reduce: 0,
        do: (acc -> acc + 1)
  end

  # any rotation: the first step ends at another tree, in the quadrant dx >= 1, dy >= 0
  def part2(input) do
    {coords, _grid_size} = parse(input)

    for p <- coords,
        q <- coords,
        step = vector(p, q),
        in_quadrant?(step),
        square?(p, step, coords),
        reduce: 0,
        do: (acc -> acc + 1)
  end

  # from p facing along step: corners ahead, to the right, and diagonally across
  defp square?(p, step, coords) do
    right = turn_right(step)

    ahead = move(p, step)
    beside = move(p, right)
    across = move(ahead, right)

    Enum.all?([ahead, across, beside], &MapSet.member?(coords, &1))
  end

  defp in_quadrant?({dx, dy}), do: dx >= 1 and dy >= 0

  # point + vector → point
  defp move({x, y}, {dx, dy}), do: {x + dx, y + dy}

  # point → point gives the vector between them
  defp vector({x1, y1}, {x2, y2}), do: {x2 - x1, y2 - y1}

  # vector → vector, rotated 90deg clockwise
  defp turn_right({dx, dy}), do: {-dy, dx}

  defp to_coords(rows) do
    for {row, y} <- Enum.with_index(rows),
        {char, x} <- row |> String.graphemes() |> Enum.with_index(),
        char == "#",
        into: MapSet.new(),
        do: {x, y}
  end

  defp parse(input) do
    rows = String.split(input, "\n", trim: true)

    {to_coords(rows), length(rows)}
  end
end
