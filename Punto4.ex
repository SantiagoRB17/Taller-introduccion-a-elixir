defmodule CalculoDelSalarioDeUnEmpleado do
  def main do
    nombre_empleado= "Ingresar nombre del empleado: "
    |> Util.ingresar(:texto)

    salario_base="Ingresar salario base: "
    |> Util.ingresar(:real)

    horas_extra="Ingresar horas extras trabajadas: "
    |> Util.ingresar(:entero)

    calcular_salario(salario_base, horas_extra)

    |> generar_mensaje(nombre_empleado)

    |>Util.mostrar_mensaje()
  end

  defp calcular_salario(salario_base, horas_extra) do
    salario_base + (horas_extra * (salario_base / 240) * 1.5)
  end

  defp generar_mensaje(salario_total, nombre_empleado) do
    salario_str = :erlang.float_to_binary(salario_total, decimals: 2)
    "El salario total de #{nombre_empleado} es: #{salario_str}"
  end
end

CalculoDelSalarioDeUnEmpleado.main()
