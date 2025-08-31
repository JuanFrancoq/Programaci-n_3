defmodule Main do
  def main() do
    titulo_libro = Util.input("Ingrese el titulo del libro: ")
    cantidad_libro = Util.input("Ingrese la cantidad de unidades disponibles: ", :integer)
    precio_unitario_libro = Util.input("Ingrese el precio unitario: ", :float)

    valor_total = calcular_total(cantidad_libro, precio_unitario_libro)

    mostrar_resultado(titulo_libro, cantidad_libro, valor_total)
  end

  def calcular_total(cantidad_libro, precio_unitario_libro)do
    Float.round(cantidad_libro * precio_unitario_libro, 2)
  end

  def mostrar_resultado(titulo_libro, cantidad_libro, valor_total)do

    valor_sin_notacion = :erlang.float_to_binary(valor_total, decimals: 2)

    Util.show_message("El libro #{titulo_libro} tiene #{cantidad_libro} unidades, con un valor total de $ #{valor_sin_notacion}")
  end
end

Main.main()
