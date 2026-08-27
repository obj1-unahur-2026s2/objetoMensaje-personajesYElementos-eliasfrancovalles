object luisa {
    var personajeActivo = mario

    method cambiarPersonaje(personaje) {
        personajeActivo = personaje
    }

    method aparece(unElemento) {
        personajeActivo.encontrar(unElemento)
    }
}

object floki {
    var arma = ballesta

    method cambiarDeArma(nuevaArma) {
        arma = nuevaArma
    }
    
    method encontrar(elemento) {
        if (arma.estaCargada()) {
            elemento.recibirAtaque(arma.potencia())
            arma.fueUsada()
        }
    }
}

object mario {
    var valorRecolectado = 0
    var ultimoElemento = aurora

    method valorRecolectado() = valorRecolectado
    method ultimoElemento() = ultimoElemento
    
    method encontrar(elemento) {
        valorRecolectado += elemento.valor()
        ultimoElemento = elemento
        elemento.recibirTrabajo()
    }

    method estaFeliz() {
        valorRecolectado >= 50 or ultimoElemento.altura() >= 10
    }
}

object ballesta {
    var flechas = 10

    method estaCargada() = flechas > 0

    method fueUsada() {
        flechas -= 1
    }

    method potencia() = 4
}

object jabalina {
    var cargada = true
    method estaCargada() = cargada

    method fueUsada() {
        cargada = false
    }

    method potencia() = 30
}

object castillo {
    var defensa = 150

    method altura() = 20

    method recibirAtaque(potencia) {
        defensa -= potencia
    }

    method valor() = defensa / 5

    method recibirTrabajo() {
        defensa = (defensa + 20).min(200)
    }
}

object aurora {
    var estaViva = true

    method estaViva() = estaViva

    method altura() = 1

    method recibirAtaque(potencia) {
        if (potencia > 10) {
            estaViva = false
        }
    }

    method valor() = 15

    method recibirTrabajo() {
        return "no le pasa nada"
    }
}

object tipa {
    var altura = 8

    method recibirAtaque(potencia) {
        return "no le pasa nada"
    }

    method valor() = altura * 2

    method recibirTrabajo() {
        altura += 1
    }
}