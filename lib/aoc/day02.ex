defmodule AoC.Day02 do
  @moduledoc "https://adventofcode.com/2026/day/2"

  @colors ~w(r o y g b v)

  def part1(input) do
    program = parse(input)
    targets = hittable_waypoints(program)

    Enum.reduce_while(targets, {program, 0, 0}, fn {target, dist}, {instructions, pc, acc} ->
      hit = Enum.at(instructions, pc) == target

      cond do
        # halt right on the last hit
        hit and pc + 1 == length(instructions) -> {:halt, dist}
        hit -> {:cont, {instructions, pc + 1, dist}}
        true -> {:cont, {instructions, pc, acc}}
      end
    end)
  end

  def part2(input) do
    program = parse(input)

    nil
  end

  defp hittable_waypoints(program) do
    max_dist = length(program) * length(@colors)

    @colors
    |> Stream.cycle()
    # +1 because the starting waypoint is dropped below
    |> Enum.take(max_dist + 1)
    # r(ed) start = position 0
    |> Enum.with_index(0)
    # the robot can't travel to where it already is
    |> Enum.drop(1)
    |> Enum.filter(fn {color, _} -> Enum.member?(program, color) end)
  end

  defp parse(input) do
    input |> String.trim() |> String.graphemes()
  end
end
