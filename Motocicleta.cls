"Filed out from Dolphin Smalltalk"!

Vehiculo subclass: #Motocicleta
	instanceVariableNames: 'cil abs'
	classVariableNames: ''
	poolDictionaries: ''
	classInstanceVariableNames: ''!

Motocicleta guid: (GUID fromString: '{55c0ed59-0494-4713-93e5-2dfb51477f2f}')!

Motocicleta comment: ''!

!Motocicleta categoriesForClass!Kernel-Objects! !

!Motocicleta methodsFor!

calcularSeguro
    | porcentaje |
    porcentaje := 0.02.
    cil > 300 ifTrue: [porcentaje := porcentaje + 0.01].
    ^precio * porcentaje!

iniciarMoto: uncil a:una pat:unpat mar:unmar mod:unmod anio:unanio pre:unpre km:unkm est:unest
 self iniciarVehiculo: unpat mar:unmar mod:unmod anio:unanio pre:unpre km:unkm est:unest.
cil:= uncil.
abs:=una.
^self !

modAbs: otroabs
abs:=otroabs.!

modCilindrada: otrocilindrada
cil:=otrocilindrada.
!

verAbs
^abs!

verCilindrada
^cil! !

!Motocicleta categoriesForMethods!
calcularSeguro!public! !
iniciarMoto:a:pat:mar:mod:anio:pre:km:est:!public! !
modAbs:!public! !
modCilindrada:!public! !
verAbs!public! !
verCilindrada!public! !
!

!Motocicleta class methodsFor!

crearMoto: uncil a:una pat: unpat mar: unmar mod: unmod anio: unanio pre: unpre km: unkm est: unest
^self new iniciarMoto: uncil a: una pat: unpat mar: unmar mod: unmod anio: unanio pre: unpre km: unkm est: unest! !

!Motocicleta class categoriesForMethods!
crearMoto:a:pat:mar:mod:anio:pre:km:est:!public! !
!

