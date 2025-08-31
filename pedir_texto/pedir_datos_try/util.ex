defmodule Util do

  def mostrar_mensaje(mensaje) do
    System.cmd("java", ["-cp", ".", "Mensaje", mensaje])
  end

  def ingresar_texto(mensaje) do
    mensaje
    |>input(mensaje)
  end

  def input(mensaje, :float) do
    try do
      mensaje
      |> input(:string)
      |> String.to_float()
    rescue
      ArgumentError ->
        IO.puts(:error, "Error: Input is not a valid float")

      mensaje
      |> input(:float)
    end
  end
  def input(mensaje, :integer) do
    try do
      mensaje
      |> input(:string)
      |> String.to_integer()
    rescue
      ArgumentError ->
        IO.puts(:error, "Error: Input is not a valid integer")

      mensaje
      |> input(:integer)
    end
  end
end
