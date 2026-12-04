defmodule Mix.Tasks.Aoc.Run do
  @shortdoc "Runs a day's solution against the real input"
  @moduledoc """
  Runs a day's solution against the real puzzle input.

      mix aoc.run 4      # both parts
      mix aoc.run 4 2    # part 2 only

  The input is downloaded on first use when `AOC_SESSION` is set.
  """
  use Mix.Task

  @requirements ["app.start"]

  @impl true
  def run(args) do
    {day, parts} =
      case args do
        [day] -> {String.to_integer(day), [1, 2]}
        [day, part] -> {String.to_integer(day), [String.to_integer(part)]}
        _ -> Mix.raise("Usage: mix aoc.run DAY [PART]")
      end

    for part <- parts do
      {us, result} = AoC.run(day, part)

      Mix.shell().info(
        "Day #{AoC.pad(day)} part #{part}: #{inspect(result)}  (#{format_time(us)})"
      )
    end
  end

  defp format_time(us) when us < 1_000, do: "#{us} µs"
  defp format_time(us) when us < 1_000_000, do: "#{Float.round(us / 1_000, 2)} ms"
  defp format_time(us), do: "#{Float.round(us / 1_000_000, 2)} s"
end
