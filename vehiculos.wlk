

object  bicicleta{

  method peso() = 5
}

object camion{
    var cantidadAcoplados = 1

    method cambiarCantidadAcoplados(cantidad) {
        cantidadAcoplados = cantidad
    }

    method peso() = cantidadAcoplados * 500//kg
    
}