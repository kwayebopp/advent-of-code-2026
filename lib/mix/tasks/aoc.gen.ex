defmodule Mix.Tasks.Aoc.Gen do
  @shortdoc "Generates the solution and test files for a day"
  @moduledoc """
  Generates `lib/aoc/dayNN.ex` and `test/aoc/dayNN_test.exs` for a day.
  Existing files are left untouched.

      mix aoc.gen 4
  """
  use Mix.Task

  import Mix.Generator

  @impl true
  def run([day]) do
    day = String.to_integer(day)
    padded = AoC.pad(day)
    module = inspect(AoC.day_module(day))
    assigns = [module: module, day: day, year: AoC.year()]

    create_file("lib/aoc/day#{padded}.ex", solution_template(assigns))
    create_file("test/aoc/day#{padded}_test.exs", test_template(assigns))
  end

  def run(_), do: Mix.raise("Usage: mix aoc.gen DAY")

  embed_template(:solution, """
  defmodule <%= @module %> do
    @moduledoc "https://adventofcode.com/<%= @year %>/day/<%= @day %>"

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
      |> String.split("\\n", trim: true)
    end
  end
  """)

  embed_template(:test, """
  defmodule <%= @module %>Test do
    use ExUnit.Case, async: true

    import <%= @module %>

    @example \"\"\"
    \"\"\"

    @tag :skip
    test "part 1 example" do
      assert part1(@example) == nil
    end

    @tag :skip
    test "part 2 example" do
      assert part2(@example) == nil
    end
  end
  """)
end
