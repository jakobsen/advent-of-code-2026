defmodule Day2 do
  @input File.read!("input.txt") |> String.trim() |> String.graphemes()
  @pattern ["r", "o", "y", "g", "b", "v"]

  def part1 do
    ["r" | @input]
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.map(fn [start, stop] -> walk(start, stop) end)
    |> Enum.sum()
  end

  def part2 do
    counts = Enum.frequencies(@input)
    part2_impl("r", counts, 0)
  end

  defp part2_impl(nil, _counts, distance) do
    distance
  end

  defp part2_impl(start, counts, distance) do
    {next_distance, next_start, next_counts} =
      longest_walk(start, counts)

    distance + part2_impl(next_start, next_counts, next_distance)
  end

  def longest_walk(start, counts) do
    candidates =
      Enum.reject(counts, fn {_val, count} -> count == 0 end)
      |> Enum.map(fn {val, _count} -> val end)

    if candidates == [] do
      {0, nil, counts}
    else
      {selected, distance} =
        candidates
        |> Enum.map(fn candidate -> {candidate, walk(start, candidate)} end)
        |> Enum.max_by(fn {_candidate, dist} -> dist end)

      {distance, selected, Map.update!(counts, selected, &(&1 - 1))}
    end
  end

  def walk(start, stop) do
    start_index =
      Enum.with_index(@pattern)
      |> Enum.find(fn {char, _} -> char == start end)
      |> elem(1)

    stop_index =
      Enum.with_index(@pattern) |> Enum.find(fn {char, _} -> char == stop end) |> elem(1)

    dist = stop_index - start_index

    if dist <= 0 do
      dist + 6
    else
      dist
    end
  end
end

Day2.part1() |> IO.inspect(label: "Part 1")
Day2.part2() |> IO.inspect(label: "Part 2")
