defmodule Main do
  def main() do
    nombre = Util.input("Ingrese su nombre: ")
    distancia = Util.input("Ingrese la cantidad de kilometros recorridos: ", :float)
    combustible_consumido = Util.input("Ingrese la cantidad de combustible consumido en litros: ", :float)

    rendimiento = calcular_rendimiento(distancia, combustible_consumido)

    mostrar_resultados(nombre, distancia, combustible_consumido, rendimiento)

  end

  def calcular_rendimiento(distancia, combustible_consumido) when combustible_consumido > 0 do

    distancia / combustible_consumido

  end

  def mostrar_resultados(nombre, distancia, combustible_consumido, rendimiento) do

    Util.show_message("""
    Conductor: #{nombre}
    Distancia recorrida en Kilometros: #{Float.round(distancia, 2)} Km
    Combustible consumido: #{Float.round(combustible_consumido, 2)} Litros
    Rendimiento del vehiculo: #{Float.round(rendimiento, 2)} Km/L
    """)

  end


end

Main.main()
