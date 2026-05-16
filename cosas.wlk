import camion.*

object cosas {
    
}

object knightRider{
    method peso()=500
    method nivelDePeligrosidad()=10
}

object bumblebee{
    method peso()= 800

    var estaTransformadoEnAuto= true

    method nivelDePeligrosidad(){
        if (estaTransformadoEnAuto) 15 else 30
    }

    method transformar(){
        estaTransformadoEnAuto = not estaTransformadoEnAuto
    }
}   

object paqueteDeLadrillo{
    method peso() =2 * cantidadDeLadrillo

    var cantidadDeLadrillo= 10

    method cantidadDeLadrillo()= cantidadDeLadrillo

    method nivelDePeligrosidad()=2

    method cantidadDeLadrillo(nuevaCantidad){
        cantidadDeLadrillo = nuevaCantidad
    }
}
object arenaAGranel{
    var peso=10

    method peso(unPeso){
        peso=unPeso
    }

    method peso()=peso

    method nivelDePeligrosidad()=1
}
object bateriaAntiarea{

    var estaConMisil= false

    method nivelDePeligrosidad()= if (estaConMisil) 100 else 0
    method peso()= if (estaConMisil) 300 else 200
    method ponerMisil(){
        estaConMisil=true
    }
    method sacarMisiles(){
        estaConMisil=false
    }

}

object contenedorPortuario{
    const carga = []
    method peso()= 100 + carga.sum({c=>c.peso()})

    method nivelDePeligrosidad()=if (carga.isEmpty()) 0 else carga.max({c=>c.nivelDePeligrosidad()}).nivelDePeligrosidad()
}

object residuosRadioactivo{
    var peso= 10

    method peso(unPeso){
        peso= unPeso
    }
    method peso() = peso
    method nivelDePeligrosidad() = 200

}

object embalajeDeSeguridad{
    var contenido = knightRider

    method contenido() = contenido

    method contenido(unContenido){
        contenido= unContenido
    }

    method peso()= contenido.peso()

    method nivelDePeligrosidad()= contenido.nivelDePeligrosidad() /2
}

