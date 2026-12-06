defmodule AoC.Day02 do
  @moduledoc "https://adventofcode.com/2026/day/2"

  @colors ~w(r o y g b v)

  def part1(program) when is_list(program) do
    Enum.reduce_while(waypoints(), program, fn
      # halt right on the last hit
      {target, pos}, [target] -> {:halt, pos}
      {target, _pos}, [target | rest] -> {:cont, rest}
      _waypoint, remaining -> {:cont, remaining}
    end)
  end

  def part1(input) do
    input |> parse |> part1
  end

  def part2(input) do
    input
    |> parse
    |> Enum.sort_by(&get_pos/1, :desc)
    |> part1
  end

  defp waypoints do
    @colors
    |> Stream.cycle()
    # r(ed) start = position 0
    |> Stream.with_index(0)
    # the robot can't travel to where it already is
    |> Stream.drop(1)
  end

  defp get_pos(color) do
    target = Enum.find_index(@colors, &(&1 == color))
    Integer.mod(target - 1, 6) + 1
  end

  defp parse(input) do
    input |> String.trim() |> String.graphemes()
  end
end
