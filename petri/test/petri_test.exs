defmodule ExampleTest do
  use ExUnit.Case

  test "enablement con marcado {P1, P2}" do
    net = Example.ex1l()
    m = MapSet.new([:P1, :P2])

    result = Example.enablement(net, m)

    assert result == MapSet.new([:B, :C, :D])
  end

  test "enablement con marcado {P1, P4}" do
    net = Example.ex1l()
    m = MapSet.new([:P1, :P4])

    result = Example.enablement(net, m)

    assert result == MapSet.new([:B])
  end
end
