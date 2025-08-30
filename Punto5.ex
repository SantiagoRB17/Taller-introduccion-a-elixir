defmodule RegistroDeVehiculosEnUnPeaje do
  def main do
    placa_vehiculo =
      "Ingrese la placa del vehiculo: "
      |> Util.ingresar(:texto)

    tipo_vehiculo =
      "Ingrese el tipo de vehiculo (carro, moto, camion): "
      |> ingresar_vehiculo()

    peso_vehiculo =
      "Ingresar el peso del vehiculo en toneladas: "
      |> Util.ingresar(:real)

    calcular_tarifa(tipo_vehiculo, peso_vehiculo)
    |> datos_vehiculo(placa_vehiculo, tipo_vehiculo)
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  defp ingresar_vehiculo(mensaje) do
    tipo = Util.ingresar(mensaje,:texto)
    case tipo do
      "carro" ->
        tipo

      "moto" ->
        tipo

      "camion" ->
        tipo

      _ ->
        "Tipo de vehiculo no valido. Ingrese carro, moto o camion."
        |> Util.mostrar_error()

        mensaje
        |> ingresar_vehiculo()
    end
  end

  defp calcular_tarifa(tipo_vehiculo, peso_vehiculo) do
    case tipo_vehiculo do
      "carro" -> 10000
      "moto" -> 5000
      "camion" -> 20000 + peso_vehiculo * 2000
    end
  end

  defp datos_vehiculo(tarifa, placa_vehiculo, tipo_vehiculo) do
    {placa_vehiculo, tipo_vehiculo, tarifa}
  end

  defp generar_mensaje({placa_vehiculo, tipo_vehiculo, tarifa}) do
    tarifa_srt = :erlang.float_to_binary(tarifa, decimals: 2)
    "Vehiculo #{placa_vehiculo} (#{tipo_vehiculo}) debe pagar $#{tarifa_srt}"
  end
end

RegistroDeVehiculosEnUnPeaje.main()
