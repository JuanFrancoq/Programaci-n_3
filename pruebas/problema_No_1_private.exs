#Modulo UpperCamelCase
defmodule Problema_No_1_private do

  #Funcion publica -> SnakeCase
  def mostrar_mensaje() do
    "Bienvenidos a la Empresa Once Ltda"
    |> mensaje_privado()
  end

  defp mensaje_privado(mensaje) do
    mensaje
    |> IO.puts()
  end
end


Problema_No_1_private.mostrar_mensaje()
