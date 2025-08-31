defmodule Captura_datos do

    def pedir_nombre do
        nombre = IO.gets("ingrese el nombre de la empresa: ")

        IO.puts("el nombre de la empresa es: " <> nombre)
    end

end

Captura_datos.pedir_nombre()
