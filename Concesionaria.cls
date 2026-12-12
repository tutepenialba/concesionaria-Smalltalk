"Filed out from Dolphin Smalltalk"!

Object subclass: #Concesionaria
	instanceVariableNames: 'nombre sucursal ciudad capmax porcentaje vehiculo'
	classVariableNames: ''
	poolDictionaries: ''
	classInstanceVariableNames: ''!

Concesionaria guid: (GUID fromString: '{d3fe92c1-558c-4b51-a803-da272a689988}')!

Concesionaria comment: ''!

!Concesionaria categoriesForClass!Kernel-Objects! !

!Concesionaria methodsFor!

agregarVehiculo: unveh
    self hayLugarDisponible
        ifTrue: [ vehiculo add: unveh. ^true ]
        ifFalse: [ ^false ].!

eliminarVehiculo: unveh
vehiculo remove: unveh ifAbsent:[^nil].
!

esVacio
^vehiculo isEmpty.!

existeVehiculo: unveh
^vehiculo includes: unveh.!

hayLugarDisponible
    ^vehiculo size < capmax!

iniciarConcesionaria:Unnom suc:unsuc ciu:unciu cap:uncap por:unporc 
nombre:=Unnom.
sucursal:=unsuc .
ciudad:=unciu.
capmax:=uncap.
porcentaje:=unporc.
vehiculo:= OrderedCollection new.!

modCapMax: otrocapacidad
capmax:= otrocapacidad.!

modCiudad: otrociudad
ciudad:= otrociudad.
!

modNombre: otronom
nombre:=otronom. 
!

modPorcentaje: otroporcentaje
porcentaje:= otroporcentaje.!

modSucursal: otrosucursal
sucursal:= otrosucursal.!

recuperarVehiculo: i
^vehiculo at: i. !

tamanio
    ^vehiculo size!

verCapMax
^capmax!

verCiudad
^ciudad!

verNombre
^nombre!

verPorcentaje
^porcentaje!

verSucursal
^sucursal!

verTodos
    ^vehiculo! !

!Concesionaria categoriesForMethods!
agregarVehiculo:!public! !
eliminarVehiculo:!public! !
esVacio!public! !
existeVehiculo:!public! !
hayLugarDisponible!public! !
iniciarConcesionaria:suc:ciu:cap:por:!public! !
modCapMax:!public! !
modCiudad:!public! !
modNombre:!public! !
modPorcentaje:!public! !
modSucursal:!public! !
recuperarVehiculo:!public! !
tamanio!public! !
verCapMax!public! !
verCiudad!public! !
verNombre!public! !
verPorcentaje!public! !
verSucursal!public! !
verTodos!public! !
!

!Concesionaria class methodsFor!

crearConcesionaria
    ^self new iniciarConcesionaria: '' suc: '' ciu: '' cap: 0 por: 0!

crearConcesionaria:Unnom suc:unsuc ciu:unciu cap:uncap por:unporc
^self new iniciarConcesionaria: Unnom suc: unsuc ciu: unciu cap: uncap por: unporc! !

!Concesionaria class categoriesForMethods!
crearConcesionaria!public! !
crearConcesionaria:suc:ciu:cap:por:!public! !
!

