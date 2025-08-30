defmodule ControlDeInventarioDeUnaLibreria do

  def main do
    nombre_libro= "Ingresar nombre del libro: "

    |> Util.ingresar(:texto)

    unidades_disponibles="Ingresar unidades disponibles en inventario: "

    |> Util.ingresar(:entero)

    precio_unitario="Ingresar precio unitario del libro: "
    |> Util.ingresar(:entero)

    calcular_valor_total_inventario(precio_unitario, unidades_disponibles)

    |> generar_mensaje(nombre_libro,unidades_disponibles)

    |>Util.mostrar_mensaje()
  end

  defp calcular_valor_total_inventario(precio_unitario, unidades_disponibles) do
    precio_unitario * unidades_disponibles
  end

  defp generar_mensaje(valor_total,nombre_libro,unidades_disponibles) do
    "El libro #{nombre_libro} tiene #{unidades_disponibles} unidades, con un valor total de #{valor_total}"
  end

end

ControlDeInventarioDeUnaLibreria.main()
