defmodule Main do
  def main() do
    numero_positivo_negativo(1)
    |> Util.mostrar_mensaje()

    numero_positivo_negativo(-1)
    |> Util.mostrar_mensaje()

    numero_positivo_negativo(0)
    |> Util.mostrar_mensaje()

  end

  def numero_positivo_negativo(n) when n > 0 , do: "Positivo"
  def numero_positivo_negativo(n) when n < 0, do: "Negativo"
  def numero_positivo_negativo(0) , do: "Cero"


end

Main.main()
