defmodule AoC.Day02 do
  @moduledoc "https://adventofcode.com/2026/day/2"

  def part1(input) do
    input
    |> parse()

    nil
  end

  def part2(input) do
    input
    |> parse()

    nil
  end

  defp parse(input) do
    input
    |> String.split("\n", trim: true)
  end
end
