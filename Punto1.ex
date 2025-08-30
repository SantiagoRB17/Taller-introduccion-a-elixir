defmodule CalculoDeConsumoDeCombustible do
  def main do
    nombre_conductor= "Ingresar nombre del conductor: "
    |> Util.ingresar(:texto)
    distancia_recorrida="Ingresar distancia recorrida en kilometros: "
    |> Util.ingresar(:real)

    cantidad_combustible="Ingresar cantidad de combustible consumido en litros: "
    |> Util.ingresar(:real)

    calcular_consumo_combustible(distancia_recorrida, cantidad_combustible)

    |> generar_mensaje(nombre_conductor)

    |>Util.mostrar_mensaje()
  end

  defp calcular_consumo_combustible(distancia_recorrida, combustible_combustible) do
    distancia_recorrida / combustible_combustible
  end

  defp generar_mensaje(consumo, nombre_conductor) do
    "El conductor #{nombre_conductor} tiene un consumo de combustible de #{Float.round(consumo, 2)} km/l"
  end
end

CalculoDeConsumoDeCombustible.main()
