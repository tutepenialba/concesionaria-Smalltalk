"Filed out from Dolphin Smalltalk"!

Vehiculo subclass: #Automovil
	instanceVariableNames: 'puerta capbaul'
	classVariableNames: ''
	poolDictionaries: ''
	classInstanceVariableNames: ''!

Automovil guid: (GUID fromString: '{cf0eba3d-1575-46ab-b6a8-52f45e34093f}')!

Automovil comment: ''!

!Automovil categoriesForClass!Kernel-Objects! !

!Automovil methodsFor!

calcularSeguro
    | porcentaje |
    porcentaje := 0.03.
    aniofab < 2015 ifTrue: [porcentaje := porcentaje + 0.01].
    ^precio * porcentaje!

iniciarAuto: unpuer cap:uncap pat:unpat mar:unmar mod:unmod anio:unanio pre:unpre km:unkm est:unest
self iniciarVehiculo: unpat mar:unmar mod:unmod anio:unanio pre:unpre km:unkm est:unest.
puerta:= unpuer.
capbaul:= uncap.
^self!

modCapBaul: otrocapacidadbaul
capbaul:= otrocapacidadbaul.!

modPuerta: otropuerta
puerta:= otropuerta.!

vercapacidad
^capbaul!

verpuerta
^puerta!

verPuerta
^puerta! !

!Automovil categoriesForMethods!
calcularSeguro!public! !
iniciarAuto:cap:pat:mar:mod:anio:pre:km:est:!public! !
modCapBaul:!public! !
modPuerta:!public! !
vercapacidad!public! !
verpuerta!public! !
verPuerta!public! !
!

!Automovil class methodsFor!

crearAuto: unpuer cap:uncap pat:unpat mar:unmar mod:unmod anio:unanio pre:unpre km:unkm est:unest
^self new iniciarAuto: unpuer cap: uncap pat: unpat mar: unmar mod: unmod anio: unanio pre: unpre km: unkm est: unest.! !

!Automovil class categoriesForMethods!
crearAuto:cap:pat:mar:mod:anio:pre:km:est:!public! !
!

