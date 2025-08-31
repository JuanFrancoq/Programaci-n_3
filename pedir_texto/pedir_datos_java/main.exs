defmodule Main do
  def main() do
    Util.ingresar_texto("Ingrese su mensaje: ")
    |> Util.mostrar_mensaje()
  end
end

defmodule Util do
  def mostrar_mensaje(mensaje) do
    System.cmd("java", ["-cp", ".", "Mensaje", mensaje])
    |> elem(0)
    |> String.trim()
  end

  def ingresar_texto(mensaje) do
    System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje])
    |> elem(0)
    |> String.trim()
  end

  def ingresar_entero(mensaje) do
    System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje])
    |> elem(0)
    |> String.trim()
    |> String.to_integer()
  end

  def ingresar_decimal(mensaje) do
    System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje])
    |> elem(0)
    |> String.trim()
    |> String.to_float()
  end
end

Main.main()
