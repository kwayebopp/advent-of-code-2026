defmodule AoC do
  @moduledoc """
  Helpers for Advent of Code 2026: loading puzzle inputs and running solutions.

  Inputs live in `priv/inputs/dayNN.txt`. When a file is missing it is
  downloaded from adventofcode.com using the session cookie in the
  `AOC_SESSION` environment variable.
  """

  @year 2026
  @inputs_dir Path.expand("../priv/inputs", __DIR__)

  @doc "Year these solutions are for."
  def year, do: @year

  @doc "Module name for a given day, e.g. `AoC.Day04`."
  def day_module(day), do: Module.concat(AoC, "Day" <> pad(day))

  @doc "Zero-padded two-digit day string."
  def pad(day), do: day |> Integer.to_string() |> String.pad_leading(2, "0")

  @doc "Path of the input file for `day`."
  def input_path(day), do: Path.join(@inputs_dir, "day#{pad(day)}.txt")

  @doc "Returns the raw input for `day`, downloading it first if needed."
  def input(day) do
    path = input_path(day)

    unless File.exists?(path) do
      File.mkdir_p!(@inputs_dir)
      File.write!(path, fetch_input!(day))
    end

    File.read!(path)
  end

  @doc "Runs `part` (1 or 2) of `day` against the real input and returns `{microseconds, result}`."
  def run(day, part) do
    mod = day_module(day)
    Code.ensure_loaded!(mod)
    data = input(day)
    :timer.tc(fn -> apply(mod, :"part#{part}", [data]) end)
  end

  defp fetch_input!(day) do
    session =
      System.get_env("AOC_SESSION") ||
        Mix.raise("""
        No input for day #{day} at #{input_path(day)} and AOC_SESSION is not set.
        Set AOC_SESSION to your adventofcode.com session cookie, or save the input there manually.
        """)

    url = ~c"https://adventofcode.com/#{@year}/day/#{day}/input"

    user_agent =
      System.get_env("AOC_USER_AGENT", "github.com/elixir-aoc-template (personal solutions)")

    headers = [
      {~c"cookie", String.to_charlist("session=" <> String.trim(session))},
      {~c"user-agent", String.to_charlist(user_agent)}
    ]

    ssl = [
      verify: :verify_peer,
      cacerts: :public_key.cacerts_get(),
      customize_hostname_check: [match_fun: :public_key.pkix_verify_hostname_match_fun(:https)]
    ]

    {:ok, _} = Application.ensure_all_started([:inets, :ssl])

    case :httpc.request(:get, {url, headers}, [ssl: ssl], body_format: :binary) do
      {:ok, {{_, 200, _}, _, body}} ->
        body

      {:ok, {{_, status, _}, _, body}} ->
        Mix.raise("Fetching day #{day} input failed (HTTP #{status}): #{String.trim(body)}")

      {:error, reason} ->
        Mix.raise("Fetching day #{day} input failed: #{inspect(reason)}")
    end
  end
end
