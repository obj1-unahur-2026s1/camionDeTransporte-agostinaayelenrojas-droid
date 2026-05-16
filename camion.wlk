object camion {
    const cargaCamion=[]

    method cargarCosas(cosa) = cargaCamion.add(cosa)

    method agregarCosas(cosa) = cargaCamion.add(cosa)

    method descargarCosas(cosa) = cargaCamion.remove(cosa)

    method pesoTotal() = 1000 + self.pesoCarga()

    method pesoCarga() = cargaCamion.sum({c => c.peso()})
    
    method pesoDeTodasLasCosasPares() =cargaCamion.all({c => c.peso().even()})

    method  hayAlgunaCosaQuePesa(valor)= cargaCamion.any({c => c.peso() == valor})

    method primeraCosaConPeligrosidad(nivel)=cargaCamion.find({c => c.nivelDePeligrosidad() == nivel})

    method cosasSuperanUnDeterminado(nivel)= cargaCamion.filter({c => c.nivelDePeligrosidad() > nivel})

    method cosasMasPeligrosaQueSuperanUnDeterminado(cosa) = self.cosasSuperanUnDeterminado(cosa.nivelDePeligrosidad())

    method estaExcedidoDePeso()=self.pesoTotal() > 2500
    
    method puedeCircularEnRuta(nivelMaximo)= ! self.estaExcedidoDePeso() and cargaCamion.all({c => c.nivelDePeligrosidad() <= nivelMaximo})  

    //agregados al camion
    method pesaEntre(minimo, maximo) =cargaCamion.any({c=>c.peso()>=minimo and c.peso()<= maximo})

    method cosasMasPesadas()=cargaCamion.mix({c=>c.peso() })
}   