defmodule Main do
  def main()do
    nombre = Util.input("Ingrese su nombre: ")
    salario_base = Util.input("Ingrese su salario base: ", :float)
    horas_extras = Util.input("Ingrese la cantidad de horas extras trabajadas: ", :integer)

    valor_hora = calcular_hora_extra(salario_base)
    salario_total = calcular_salario(valor_hora, horas_extras, salario_base)

    mostrar_mensaje(nombre, salario_total)
  end

  def calcular_hora_extra(salario_base) do
    salario_base / 220
  end

  def calcular_salario(valor_hora, horas_extras, salario_base) do
    Float.round(((valor_hora * 1.5)* horas_extras) + salario_base, 2)
  end

  def mostrar_mensaje(nombre, salario_total)do
    Util.show_message("El salario total de #{nombre} es de $ #{salario_total}")
  end
end

Main.main()
