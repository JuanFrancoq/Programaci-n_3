# Modulo -> UpperCamelCase
defmodule Secuencial do

  #Funcion publica -> SnakeCase
  def mostrar_mensaje() do
    "Funcion publica"
    |> mensaje_privado()
  end

  defp mensaje_privado(mensaje) do
    mensaje
    |> IO.puts()
  end
end

#decuencial.mensaje_privado("Funcion privada") Error: Function is private
Secuencial.mostrar_mensaje()
