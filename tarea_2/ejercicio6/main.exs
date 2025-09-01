defmodule Main do
  def main() do
    cliente = Util.input("Ingrese el nombre del cliente: ")
    peso = Util.input("Ingrese el peso del paquete en kg: ", :float)
    tipo = Util.input("Ingrese el tipo de envío (Económico, Express, Internacional): ")

    costo = calcular_costo(peso, tipo)
    mostrar_mensaje(cliente, peso, tipo, costo)

    {cliente, peso, tipo, costo}
  end

  # ---- Cálculo del costo usando case, if y cond ----
  def calcular_costo(peso, tipo) do
    case String.downcase(tipo) do
      "económico" ->
        5000 * peso

      "express" ->
        8000 * peso

      "internacional" ->
        if peso <= 5 do
          15000 * peso
        else
          12000 * peso
        end

      _ ->
        cond do
          peso <= 0 ->
            Util.show_message("Error: el peso debe ser mayor a 0.")
            0

          true ->
            Util.show_message("Tipo de envío no válido: #{tipo}")
            0
        end
    end
  end

  # ---- Mensaje ----
  def mostrar_mensaje(cliente, peso, tipo, costo) do
    Util.show_message("Cliente: #{cliente}\nPaquete: #{peso} kg\nTipo: #{tipo}\nCosto: $#{costo}")
  end
end

Main.main()
