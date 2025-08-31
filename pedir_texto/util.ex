defmodule Util do

  def mostrar_mensaje(mensaje) do
    mensaje
    |> IO.puts()
  end

  def input(mensaje, :string) do
    mensaje
    |> IO.gets()
    |> String.trim()
  end

  def input(mensaje, :integer) do
    mensaje
    |> Util.input(:string)
    |> String.to_integer()
  end

  def input(mensaje, :float) do
    mensaje
    |> Util.input(:string)
    |> String.to_float()
  end
end
