defmodule Main do

  def main() do
    pedir_texto()
    pedir_entero()
    pedir_decimal()
  end

  def pedir_texto() do
    "ingrese un texto: "
    |> Util.input(:string)
    |> Util.mostrar_mensaje()
  end

  def pedir_entero() do
    x = Util.input("ingrese un numero entero: ", :integer)

    Util.mostrar_mensaje("el numero ingresado es entero?: #{is_integer(x)}")
  end

  def pedir_decimal() do
    y = Util.input("ingrese un numero decimal: ", :float)

    Util.mostrar_mensaje("el numero ingresado es decimal?: #{is_float(y)}")
  end
end

Main.main()
