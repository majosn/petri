defmodule Example do
  def ex1l do
    [
      [:P0, :A],
      [:P1, :B],
      [:P1, :D],
      [:P2, :C],
      [:P2, :D],
      [:P3, :E],
      [:P4, :E],
      [:A, :P1],
      [:A, :P2],
      [:B, :P3],
      [:C, :P4],
      [:D, :P3],
      [:D, :P4],
      [:E, :P5]
    ]
  end

  def ex1m do
    %{
      :P0 => MapSet.new([:A]),
      :P1 => MapSet.new([:B, :D]),
      :P2 => MapSet.new([:C, :D]),
      :P3 => MapSet.new([:E]),
      :P4 => MapSet.new([:E]),
      :P5 => MapSet.new([]),
      :A => MapSet.new([:P1, :P2]),
      :B => MapSet.new([:P3]),
      :C => MapSet.new([:P4]),
      :D => MapSet.new([:P3, :P4]),
      :E => MapSet.new([:P5])
    }
  end

  def preset(f, n) do
    f
    |> Enum.filter(fn [_a, b] -> b == n end)
    |> Enum.map(fn [a, _b] -> a end)
    |> MapSet.new()
  end

  def postset(f, n) do
    f
    |> Enum.filter(fn [a, _b] -> a == n end)
    |> Enum.map(fn [_a, b] -> b end)
    |> MapSet.new()
  end

  def enable(f, t, m) do
    preset(f, t)
    |> MapSet.subset?(m)
  end

  def enablement(net, m) do
    transiciones =
      net
      |> Enum.map(fn [_, b] -> b end)
      |> Enum.uniq()

    for t <- transiciones,
        MapSet.subset?(preset(net, t), m),
        into: MapSet.new(),
        do: t
  end

  def fire(f, n, m) do
    if enable(f, n, m) do
      MapSet.union(
        MapSet.difference(m, preset(f, n)),
        postset(f, n)
      )
    else
      m
    end
  end
end

#etri.ex1l|> Enum.filter(fn [a,b] -> b == D end)
#->[[P1,D], [P2,D]]
#|> Enum.map(fn [a,b] ->a end)
#-> [P1,P2]
#|> Enum.map(fn [a,_b] ->a end)
#Petri.ex1l |> Peti.preset(x)
#mk = Map.set([P1,P4])
#MapSet. [tab] - funciones
#MapSet.subset?(Petri.preset(Petri.ex1l,X) |> MapSet.new, mk)
#->bool
#
#Petri.fire(Petri.ex1l,B, mk)
#m0 = MapSet.new([P0])
#MapSet.new([P1,P2])


#m = [1,2,3]
#n = [A,B]
#for a <- m, b <-n, do: [a,b]
#-> [[1,A],[1,B],[2,A],[2,B],[3,A],[3,B]] producto cartesiano
#for a <- m, b <-n, do: [a,b]
#[[1,1], [1,2], ... [3,2],[3,3]]
#Enum.flat_map(m, fn a -> Enum.map(m, fn b-> [a,b]end)end)P
#python list comprehension

# mk- marking - puntito
#
