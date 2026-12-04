defmodule AoC.Day02 do
  @moduledoc "https://adventofcode.com/2026/day/2"

  @colors ~w(r o y g b v)

  def part1(input) do
    program = parse(input)

    Enum.reduce_while(waypoints(), program, fn
      # halt right on the last hit
      {target, pos}, [target] -> {:halt, pos}
      {target, _pos}, [target | rest] -> {:cont, rest}
      _waypoint, remaining -> {:cont, remaining}
    end)
  end

  def part2(input) do
    program = parse(input)

    nil
  end

  defp waypoints do
    @colors
    |> Stream.cycle()
    # r(ed) start = position 0
    |> Stream.with_index(0)
    # the robot can't travel to where it already is
    |> Stream.drop(1)
  end

  defp parse(input) do
    input |> String.trim() |> String.graphemes()
  end
end
