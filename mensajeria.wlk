import mensajeros.*
object empresaMensajeria {
    const mensajeros = []
    const paquetesPendientes = []
    var facturacion = 0

    method mensajeros() = mensajeros

    method contratar(empleado){
        mensajeros.add(empleado)
    }

    method despedir(empleado){
        mensajeros.remove(empleado)
    }

    method despedirTodos(){
        mensajeros.clear()
    }

    method paquetesPendientes() = paquetesPendientes
    
    method esGrande() = mensajeros.size() > 2

    method puedeEntregarElPrimero(paquete) = paquete.puedeSerEntregado(mensajeros.first())

    method pesoUltimo() = mensajeros.last().peso()

    //pregunta si el paquete puede ser entregado por lo menos por algun mensajero de la empresa.
    method puedeEntregarPaquete(paquete) = mensajeros.any({m => paquete.puedeSerEntregado(m)})

    //devuelve una lista con todos los mensajeros que pueden llevar un paquete dado.
    method mensajerosQuePuedenLlevar(paquete) = mensajeros.filter({m => paquete.puedeSerEntregado(m)})

    //pregunta si el promedio de los pesos de los mensajeros es mayor a 500
    method tieneSobrePeso() = mensajeros.sum({m => m.pesoTotal()})/mensajeros.size() > 500

    //envia un paquete si la empresa tiene a un mensajero que pueda enviarlo devolviendo al mensajero que puede enviar el paquete o  si no puede lo agrega a los paquetes pendientes.
    method enviarPaqueteSiPuedeEntregarse(paquete) {
        if(self.puedeEntregarPaquete(paquete)){
            self.enviarPaquete(paquete)
        } else {
            paquetesPendientes.add(paquete)
        }
    }

    method enviarPaquete(paquete) {
        facturacion = facturacion + paquete.precio()
        return self.mensajerosQuePuedenLlevar(paquete).anyOne()
    }

    method conocerFacturacion() = facturacion 
    
    method enviarConjuntoDePaquetes(paquetes) {
        paquetes.forEach({p => self.enviarPaqueteSiPuedeEntregarse(p)})
    }

    method pendienteMasCaro() = paquetesPendientes.max({p => p.precio()})

    method enviarPendienteMasCaroSiSePuede() {
        if(self.puedeEntregarPaquete(self.pendienteMasCaro()))
        self.enviarPaqueteSiPuedeEntregarse(self.pendienteMasCaro())
        self.quitarPendiente(self.pendienteMasCaro())
    }

    method quitarPendiente(paquete) { 
        paquetesPendientes.remove(paquete)
    }

    method estaEnPendientes(paquete) = paquetesPendientes.contains(paquete) 

}



















/*

object empresa{
   const mensajeros = [chuck, roberto, neo]
   const enviados = []
   const pendientes = []

//Contratar a un mensajero
    method contratar(empleado){
        mensajeros.add(empleado)
    }
//Despedir a un mensajero
    method despedir(alguien){
        mensajeros.remove(alguien)
    }
//Despedir a todos los mensajeros
   method despedirTodos(){
    mensajeros.clear()
   }
//Analizar si la mensajeria es grande (si tiene mas de dos mensajeros)
    method esGrande() = mensajeros.size() > 2
//Consultar si el paquete puede ser entregado por el primer empleado de la la empresa de mensajería.
  method entregaRapida() = paquete.puedeSerEntregado(mensajeros.head())
//Saber el peso del último mensajero de la empresa.
  method pesoFinal() = mensajeros.last().peso()
//Hacer al menos un test por cada punto de los anteriores que demuestren su correcto funcionamiento.
//tercera parte

    method puedeEntregar(unPaquete) =
        mensajeros.any{m => unPaquete.puedeSerEntregado(m)}

    method quienesPuedenEntregar(unPaquete) =
        mensajeros.filter{m => unPaquete.puedeSerEntregado(m)}

    method tieneSobrepeso() = self.pesoTotal() / self.cantidadMensajeros() > 500 

    method cantidadMensajeros() = mensajeros.size()

    method pesoTotal() = mensajeros.sum({m=> m.peso()})

    method enviar(unPaquete) {
        if (self.puedeEntregar(unPaquete)) {
            enviados.add(unPaquete)
        }
    }

    method facturacion() = enviados.sum({p=> p.precio()})

    method enviarTodos(paquetesAEnviar) {
        paquetesAEnviar.each({p=> self.enviar(p)})
    }

    method reenviarPendienteCaro() {
        const caro = self.pendienteCaro()
        pendientes.remove(caro)
        self.enviar(self.pendienteCaro())
    }

    method pendienteCaro() = pendientes.max{p=>p.precio()}
}*/