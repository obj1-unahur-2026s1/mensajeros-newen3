import destinos.*


object paquetito{
    var property destino = puenteDeBrooklyn

    method precio() = 0

    method estaPago() = true

    // puede ser entregado siempre porque puede ser entregado por cualquier mensajero y es gratis
    method puedeSerEntregado(mensajero) = true 

}



object paqueton{
    const destinos = [] 
    var pago = 50

    method agregarDestino(destinoAgregar) {
      destinos.add(destinoAgregar)
    }

    method precio() = destinos.size() * 100

    method estaPago() = self.totalmentePago()

    method totalmentePago() = ( (pago/self.precio()) * 100 ).min(100) == 100

    method pagarParcialmente(nuevoPago) { 
      pago = pago + nuevoPago
    }

    // el paquete puede ser entregado si el mensajero como parametro puede llegar a todos los destinos del paquete
    // y ademas el paquete tiene que estar pago
    method puedeSerEntregado(mensajero) = mensajero.puedeLlegarATodoDestino(destinos) && self.estaPago() 
}

object original{
    var property destino = laMatrix
    var pago = 0


    method precio() = 50

    method pagar() {
      pago = 50
    }

    method estaPago() = pago == self.precio()

    // puede ser entregado si el mensajero como parametro puede llegar y si esta pago
    method puedeSerEntregado(mensajero) = mensajero.puedeLlegar(destino) && self.estaPago() 
}

object paquete {

  var property destino = puenteDeBrooklyn
  var property estaPago = true

}

