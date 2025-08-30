defmodule CalculoDelCostoDeEnvioDeUnPaquete do
  def main do
    nombre_cliente= "Ingrese el nombre del cliente: "
    |> Util.ingresar(:texto)

    peso_paquete= "Ingrese el peso del paquete en kg: "
    |>Util.ingresar(:real)

    tipo_envio="Ingrese el tipo de envio (Economico, Express, Internacional): "
    |>ingresar_tipo()

    aplicar_tarifa(nombre_cliente, peso_paquete, tipo_envio)

    |> generar_mensaje()

    |> Util.mostrar_mensaje()

  end

  defp aplicar_tarifa(nombre_cliente, peso_paquete, tipo_envio) do

    case tipo_envio do
      "Economico" -> {nombre_cliente, peso_paquete, tipo_envio, 5000 * peso_paquete}
      "Express" -> {nombre_cliente, peso_paquete, tipo_envio, 8000 * peso_paquete}
      "Internacional" ->
        if peso_paquete <= 5.0 do
          {nombre_cliente, peso_paquete, tipo_envio, 15000 * peso_paquete}
        else
          {nombre_cliente, peso_paquete, tipo_envio, 12000 * peso_paquete}
        end
    end
  end

  defp ingresar_tipo(mensaje) do
    tipo= Util.ingresar(mensaje,:texto)
    case tipo do
      "Economico" -> tipo
      "Express" -> tipo
      "Internacional" -> tipo
      _ ->
        "Tipo de envio no valido ingrese (Economico, Express, Internacional)"
        |> Util.mostrar_mensaje()
        mensaje
        |> ingresar_tipo()
    end
  end

  defp generar_mensaje({nombre_cliente, peso_paquete, tipo_envio,costo_total}) do
    costo_srt = :erlang.float_to_binary(costo_total, decimals: 2)
    "#{nombre_cliente}, su paquete de peso total de #{peso_paquete} y de envio #{tipo_envio} tiene un costo total de #{costo_srt}"
  end

end
CalculoDelCostoDeEnvioDeUnPaquete.main()
