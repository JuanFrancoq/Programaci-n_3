defmodule Util do

  def mostrar_mensaje(mensaje) do
    System.cmd("java", ["-cp", ".", "Mensaje", mensaje])
  end

  def ingresar_texto(mensaje) do
    mensaje
    |>input(mensaje)
  end

  def ingresar_entero(mensaje, type)  when type == :integer do
    mensaje
    |>input(:string)
    |>String.to_integer()

  end

  def ingresar_decimal(mensaje, type) when type == :float do
    mensaje
    |>input(:string)
    |>String.to_float()
  end

end
