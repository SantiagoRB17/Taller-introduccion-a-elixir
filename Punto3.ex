defmodule ConversionDeUnidadesDeTemperatura do
  def main do
    nombre_usuario= "Ingresar nombre del usuario: "
    |> Util.ingresar(:texto)

    temperatura_celsius= "Ingresar temperatura en Celsius: "
    |> Util.ingresar(:real)

    convertir_a_fahrenheit_kelvin(temperatura_celsius)

    |> generar_mensaje(nombre_usuario)

    |> Util.mostrar_mensaje()
  end

  defp convertir_a_fahrenheit_kelvin(celsius) do
    {(celsius * 9 / 5) + 32, celsius + 273.15}
  end

  defp generar_mensaje({fahrenheit, kelvin},nombre_usuario) do
    "#{nombre_usuario}, temperatura es: \n - #{fahrenheit} °F \n - #{kelvin} K"
  end

end

ConversionDeUnidadesDeTemperatura.main()
