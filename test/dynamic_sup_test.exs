defmodule DynamicSupTest do
  use ExUnit.Case
  doctest DynamicSup

  test "greets the world" do
    assert DynamicSup.hello() == :world
  end
end
