defmodule Main do
  def main do
    nombre = Util.input("Ingrese su nombre: ")
    celsius = Util.input("Ingrese la temperatura en °C: ", :float)

    fahrenheit = convertir_a_fahrenheit(celsius)
    kelvin = convertir_a_kelvin(celsius)

    mostrar_resultados(nombre, celsius, fahrenheit, kelvin)
  end

  def convertir_a_fahrenheit(celsius) do
    (celsius * 9/5) + 32
  end

  def convertir_a_kelvin(celsius) do
    celsius + 273.15
  end

  def mostrar_resultados(nombre, celsius, fahrenheit, kelvin) do
    Util.show_message("""
    Usuario: #{nombre}
    Temperatura en Celsius: #{Float.round(celsius, 1)} °C
    Temperatura en Fahrenheit: #{Float.round(fahrenheit, 1)} °F
    Temperatura en Kelvin: #{Float.round(kelvin, 1)} K
    """)
  end
end

Main.main()
