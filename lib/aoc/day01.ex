defmodule AoC.Day01 do
  @moduledoc "https://adventofcode.com/2026/day/1"

  def part1(input) do
    input
    |> sort_by_count(:desc)
    |> take_and_multiply(3)
  end

  def part2(input) do
    input
    |> sort_by_count(:asc)
    |> take_and_multiply(3)
  end

  defp sort_by_count(input, order) do
    input
    |> parse()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_num, count} -> count end, order)
  end

  defp take_and_multiply(freqs, n) do
    freqs
    |> Enum.take(n)
    |> Enum.reduce(1, fn {num, _count}, acc -> num * acc end)
  end

  defp parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
  end
end
