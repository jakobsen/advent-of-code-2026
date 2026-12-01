defmodule Day01 do
  def part1(input) do
    input |> solve(:desc) |> IO.inspect(label: "Part 1")
  end

  def part2(input) do
    input |> solve(:asc) |> IO.inspect(label: "Part 2")
  end

  defp solve(input, sort_direction) do
    input
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_val, count} -> count end, sort_direction)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {val, _count}, acc -> val * acc end)
  end
end

input =
  File.read!("input.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(&String.to_integer/1)

Day01.part1(input)
Day01.part2(input)
