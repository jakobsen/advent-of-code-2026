input =
  File.read!("input.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(&String.to_integer/1)

input
|> Enum.frequencies()
|> Enum.sort_by(fn {_val, count} -> count end, :desc)
|> Enum.take(3)
|> Enum.reduce(1, fn {val, _count}, acc -> val * acc end)
|> IO.inspect(label: "Part 1")

input
|> Enum.frequencies()
|> Enum.sort_by(fn {_val, count} -> count end, :asc)
|> Enum.take(3)
|> Enum.reduce(1, fn {val, _count}, acc -> val * acc end)
|> IO.inspect(label: "Part 2")
