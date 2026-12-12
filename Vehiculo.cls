"Filed out from Dolphin Smalltalk"!

Object subclass: #Vehiculo
	instanceVariableNames: 'patente marcas modelo aniofab precio kilometraje estado'
	classVariableNames: ''
	poolDictionaries: ''
	classInstanceVariableNames: ''!

Vehiculo guid: (GUID fromString: '{8e64a033-a224-474e-a09c-66aa0f3a8647}')!

Vehiculo comment: ''!

!Vehiculo categoriesForClass!Kernel-Objects! !

!Vehiculo methodsFor!

calcularSeguro
    ^self subclassResponsibility!

estaDisponible
    ^estado asLowercase = 'disponible'!

estaVendido
    ^estado asLowercase = 'vendido'!

iniciarVehiculo: unpat mar:unmar mod:unmod anio:unanio pre:unpre km:unkm est:unest
patente:= unpat.
marcas:= unmar.
modelo:= unmod.
aniofab:=unanio.
precio:=unpre.
kilometraje:=unkm.
estado:=unest.
^self!

modaniofab: otroaniofab
aniofab:= otroaniofab.!

modestado: otroestado
estado:= otroestado.!

modkilometraje: otrokilometraje
kilometraje:= otrokilometraje. !

modmarca: otromarca
marcas:= otromarca.!

modModelo: otromodelo
modelo:= otromodelo.
!

modPatente: otropatente
patente:= otropatente.!

modprecio: otroprecio
precio:= otroprecio.!

verAnioFab 
^aniofab!

verEstado
^estado!

verKilometraje
^kilometraje!

verMarcas
^marcas!

verModelo 
^modelo!

verPatente
^patente!

verPrecio
^precio! !

!Vehiculo categoriesForMethods!
calcularSeguro!public! !
estaDisponible!public! !
estaVendido!public! !
iniciarVehiculo:mar:mod:anio:pre:km:est:!public! !
modaniofab:!public! !
modestado:!public! !
modkilometraje:!public! !
modmarca:!public! !
modModelo:!public! !
modPatente:!public! !
modprecio:!public! !
verAnioFab!public! !
verEstado!public! !
verKilometraje!public! !
verMarcas!public! !
verModelo!public! !
verPatente!public! !
verPrecio!public! !
!

!Vehiculo class methodsFor!

crearVehiculo: unpat mar:unmar mod:unmod anio:unanio pre:unpre km:unkm est:unest
^self new iniciarVehiculo: unpat mar: unmar mod: unmod anio: unanio pre: unpre km: unkm est: unest! !

!Vehiculo class categoriesForMethods!
crearVehiculo:mar:mod:anio:pre:km:est:!public! !
!

