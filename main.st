| acciones salir cons veh tipo
  pat marc mode anio precio kilos estado
  pue capba cc abs patbusqueda costoseguro 
  nsuc capmax comision ciu suc opmod listaOpciones opcionSeleccionada seguirCargando 
  pedirNumeroConCondicion pedirNumeroPositivo pedirTextoNoVacio |

TranscriptShell show.
Transcript clear.

"=================================================="
" BLOQUES AUXILIARES PARA INGRESO Y VALIDACIÓN     "
"=================================================="
pedirNumeroConCondicion := [:mensaje :validador |
    | entrada resultado esValido |
    esValido := false.
    resultado := nil.
    
    [esValido] whileFalse: [
        entrada := Prompter prompt: mensaje.
        (entrada isNil) ifTrue: [
            esValido := true.
            resultado := nil.
        ] ifFalse: [
            (entrada trimBlanks notEmpty) ifTrue: [
                [
                    resultado := (entrada) asNumber.
                    esValido := resultado isNumber and: [validador value: resultado].
                ] on: Error do: [ :ex | esValido := false].
            ].
            esValido ifFalse: [
                Transcript show: 'Valor inválido. Por favor ingrese un número correcto.'; cr.
                Transcript flush.
            ].
        ].
    ].
    resultado.
].

pedirNumeroPositivo := [:mensaje |
    pedirNumeroConCondicion value: mensaje value: [:n | n > 0].
].

pedirTextoNoVacio := [:mensaje |
    | texto salirBucle |
    texto := nil.
    salirBucle := false.
    [salirBucle] whileFalse: [
        texto := Prompter prompt: mensaje.
        texto isNil ifTrue: [
            salirBucle := true.
        ] ifFalse: [
            texto trimBlanks notEmpty ifTrue: [
                texto := texto trimBlanks.
                salirBucle := true.
            ] ifFalse: [
                Transcript show: 'El campo no puede estar vacío.'; cr.
                Transcript flush.
            ].
        ].
    ].
    texto.
].

"=================================================="
" INICIALIZAR CONCESIONARIA                        "
"=================================================="
cons := Concesionaria crearConcesionaria.

"===================================================================="
" DEFINICIÓN DE ACCIONES                                             "
"===================================================================="
acciones := Array new: 8.
acciones
    "--- OPCIÓN 1: CARGAR DATOS CONCESIONARIA ---"
    at: 1 put: [
        Transcript show: 'Cargando y creando concesionaria...'; cr.
        nsuc := pedirTextoNoVacio value: 'Ingrese el nombre de la concesionaria'.
        nsuc notNil ifTrue: [
            ciu := pedirTextoNoVacio value: 'Ingrese la ciudad de la concesionaria'.
            ciu notNil ifTrue: [
                capmax := pedirNumeroPositivo value: 'Ingrese la cantidad máxima de autos (> 0)'.
                capmax notNil ifTrue: [
                    comision := pedirNumeroConCondicion value: 'Ingrese el porcentaje de comisión (>= 0)' value: [:n | n >= 0].
                    comision notNil ifTrue: [
                        suc := pedirTextoNoVacio value: 'Ingrese el nombre de la sucursal'.
                        suc notNil ifTrue: [
                            cons modNombre: nsuc.
                            cons modCapMax: capmax.
                            cons modCiudad: ciu.
                            cons modPorcentaje: comision.
                            cons modSucursal: suc.
                            Transcript show: 'La concesionaria fue configurada con éxito.'; cr.
                        ].
                    ].
                ].
            ].
        ].
	(nsuc isNil or: [ciu isNil or: [capmax isNil or: [comision isNil or: [suc isNil]]]]) ifTrue: [
            Transcript show: 'Configuración cancelada o incompleta.'; cr.
        ].
        Transcript flush.
    ];

    "--- OPCIÓN 2: CARGAR VEHICULOS ---"
    at: 2 put: [
        Transcript show: 'Cargando concesionaria con vehículos...'; cr. 
        seguirCargando := true.

        [seguirCargando] whileTrue: [
            cons hayLugarDisponible
                ifFalse: [
                    Transcript show: 'Capacidad máxima de exposición alcanzada (', cons verCapMax printString, ').'; cr.
                    seguirCargando := false.
                ]
                ifTrue: [
                    | vehiculoExistente entradaPat |
                    entradaPat := pedirTextoNoVacio value: 'Ingrese la patente'.
                    entradaPat isNil
                        ifTrue: [
                            Transcript show: 'Carga cancelada.'; cr.
                            seguirCargando := false.
                        ]
                        ifFalse: [
                            pat := entradaPat asUppercase.
                            vehiculoExistente := cons verTodos detect: [:cadaUno | cadaUno verPatente = pat] ifNone: [nil].

                            vehiculoExistente notNil
                                ifTrue: [
                                    Transcript show: 'Error: Ya existe un vehículo con la patente ', pat; cr.
                                ]
                                ifFalse: [
                                    tipo := ChoicePrompter 
                                        choices: #('1. Automóvil' '2. Motocicleta') 
                                        caption: 'Seleccione tipo de vehículo'.
                                    tipo isNil ifTrue: [ tipo := '1. Automóvil' ].

                                    marc := pedirTextoNoVacio value: 'Ingrese la marca'.
                                    mode := pedirTextoNoVacio value: 'Ingrese el modelo'.
                                    anio := pedirNumeroPositivo value: 'Ingrese el año de fabricación (> 0)'.
                                    precio := pedirNumeroPositivo value: 'Ingrese el precio (> 0)'.
                                    kilos := pedirNumeroConCondicion value: 'Ingrese el kilometraje (>= 0)' value: [:n | n >= 0].

                                    (marc notNil and: [mode notNil and: [anio notNil and: [precio notNil and: [kilos notNil]]]])
                                        ifTrue: [
                                            estado := ChoicePrompter 
                                                choices: #('disponible' 'reservado' 'vendido') 
                                                caption: 'Seleccione el estado del vehículo'.
                                            estado isNil ifTrue: [ estado := 'disponible' ].

                                            tipo = '1. Automóvil'
                                                ifTrue: [
                                                    pue := pedirNumeroPositivo value: 'Cantidad de puertas (> 0)'.
                                                    capba := pedirNumeroPositivo value: 'Capacidad del baúl (> 0)'.
                                                    (pue notNil and: [capba notNil])
                                                        ifTrue: [
                                                            veh := Automovil crearAuto: pue cap: capba pat: pat mar: marc mod: mode anio: anio pre: precio km: kilos est: estado.
                                                            (cons agregarVehiculo: veh)
                                                                ifTrue: [ Transcript show: 'Vehículo [', pat, '] agregado correctamente.'; cr ]
                                                                ifFalse: [ Transcript show: 'No se pudo agregar: Capacidad máxima alcanzada.'; cr ].
                                                        ]
                                                        ifFalse: [ Transcript show: 'Carga de automóvil cancelada.'; cr ].
                                                ]
                                                ifFalse: [
                                                    cc := pedirNumeroPositivo value: 'Cilindrada en cc (> 0)'.
                                                    cc notNil
                                                        ifTrue: [
                                                            abs := MessageBox confirm: '¿Tiene sistema ABS?'.
                                                            veh := Motocicleta crearMoto: cc a: abs pat: pat mar: marc mod: mode anio: anio pre: precio km: kilos est: estado.
                                                            (cons agregarVehiculo: veh)
                                                                ifTrue: [ Transcript show: 'Vehículo [', pat, '] agregado correctamente.'; cr ]
                                                                ifFalse: [ Transcript show: 'No se pudo agregar: Capacidad máxima alcanzada.'; cr ].
                                                        ]
                                                        ifFalse: [ Transcript show: 'Carga de motocicleta cancelada.'; cr ].
                                                ].
                                        ]
                                        ifFalse: [
                                            Transcript show: 'Datos incompletos. Carga cancelada.'; cr.
                                        ].
                                ].
                            seguirCargando := MessageBox confirm: '¿Desea ingresar otro vehículo?'.
                        ].
                ].
            Transcript flush.
        ].
    ];

    "--- OPCIÓN 3: CALCULAR COSTO SEGURO ---"
    at: 3 put: [
        | entradaPat |
        Transcript show: 'Calculando costo de seguro...'; cr.
        entradaPat := pedirTextoNoVacio value: 'Ingrese la patente del vehículo'.
        entradaPat notNil ifTrue: [
            patbusqueda := entradaPat asUppercase.
            
            veh := cons verTodos detect: [:cadaUno | cadaUno verPatente = patbusqueda] ifNone: [nil].

            veh isNil
                ifTrue: [
                    Transcript show: 'No se encontró un vehículo con esa patente.'; cr.
                ]
                ifFalse: [
                    
                    costoseguro := veh calcularSeguro.
                    Transcript show: 'El costo estimado del seguro para [', patbusqueda, '] es: $', (costoseguro roundTo: 0.01) printString; cr.
                ].
        ].
        Transcript flush.
    ];

    "--- OPCIÓN 4: BUSCAR POR PATENTE (CONSULTAR / MODIFICAR / ELIMINAR) ---"
    at: 4 put: [
        | subAccion entradaPat |
        entradaPat := pedirTextoNoVacio value: 'Ingrese la patente del vehículo a operar'.
        entradaPat notNil ifTrue: [
            patbusqueda := entradaPat asUppercase.
            veh := cons verTodos detect: [:cadaUno | cadaUno verPatente = patbusqueda] ifNone: [nil].

            veh isNil
                ifTrue: [
                    Transcript show: 'No se encontró un vehículo con la patente: ', patbusqueda; cr.
                ]
                ifFalse: [
                    subAccion := ChoicePrompter 
                        choices: #('Consultar datos' 'Modificar datos' 'Eliminar vehículo' 'Cancelar') 
                        caption: 'Operación sobre patente ', patbusqueda.

                    "--- CONSULTAR ---"
                    subAccion = 'Consultar datos' ifTrue: [
                        Transcript cr; show: '--- DATOS DEL VEHÍCULO ---'; cr.
                        Transcript show: ' Patente: ', veh verPatente; cr.
                        Transcript show: ' Marca: ', veh verMarcas; cr.
                        Transcript show: ' Modelo: ', veh verModelo; cr.
                        Transcript show: ' Año: ', veh verAnioFab printString; cr.
                        Transcript show: ' Precio: $', veh verPrecio printString; cr.
                        Transcript show: ' Km: ', veh verKilometraje printString; cr.
                        Transcript show: ' Estado: ', veh verEstado; cr.
                        (veh isKindOf: Automovil)
                            ifTrue: [
                                Transcript show: ' Puertas: ', veh verPuerta printString; cr.
                                Transcript show: ' Capacidad de baúl: ', veh vercapacidad printString, ' L'; cr.
                            ]
                            ifFalse: [
                                Transcript show: ' Cilindrada: ', veh verCilindrada printString, ' cc'; cr.
                                Transcript show: ' Posee ABS: ', (veh verAbs ifTrue: ['Sí'] ifFalse: ['No']); cr.
                            ].
                    ].

                    "--- MODIFICAR ---"
                    subAccion = 'Modificar datos' ifTrue: [
                        | nuevoValor modifico |
                        modifico := false.
                        (veh isKindOf: Automovil)
                            ifTrue: [
                                Transcript show: '1. Marca | 2. Modelo | 3. Año | 4. Precio | 5. Km | 6. Estado | 7. Puertas | 8. Baúl'; cr.
                                opmod := pedirNumeroConCondicion value: 'Seleccione el campo a modificar (1-8)' value: [:n | n between: 1 and: 8].
                                opmod notNil ifTrue: [
                                    opmod = 1 ifTrue: [
                                        nuevoValor := pedirTextoNoVacio value: 'Nueva marca'.
                                        nuevoValor notNil ifTrue: [veh modmarca: nuevoValor. modifico := true].
                                    ].
                                    opmod = 2 ifTrue: [
                                        nuevoValor := pedirTextoNoVacio value: 'Nuevo modelo'.
                                        nuevoValor notNil ifTrue: [veh modModelo: nuevoValor. modifico := true].
                                    ].
                                    opmod = 3 ifTrue: [
                                        nuevoValor := pedirNumeroPositivo value: 'Nuevo año (> 0)'.
                                        nuevoValor notNil ifTrue: [veh modaniofab: nuevoValor. modifico := true].
                                    ].
                                    opmod = 4 ifTrue: [
                                        nuevoValor := pedirNumeroPositivo value: 'Nuevo precio (> 0)'.
                                        nuevoValor notNil ifTrue: [veh modprecio: nuevoValor. modifico := true].
                                    ].
                                    opmod = 5 ifTrue: [
                                        nuevoValor := pedirNumeroConCondicion value: 'Nuevo kilometraje (>= 0)' value: [:n | n >= 0].
                                        nuevoValor notNil ifTrue: [veh modkilometraje: nuevoValor. modifico := true].
                                    ].
                                    opmod = 6 ifTrue: [
                                        nuevoValor := ChoicePrompter choices: #('disponible' 'reservado' 'vendido') caption: 'Seleccione nuevo estado'.
                                        nuevoValor notNil ifTrue: [veh modestado: nuevoValor. modifico := true].
                                    ].
                                    opmod = 7 ifTrue: [
                                        nuevoValor := pedirNumeroPositivo value: 'Nuevas puertas (> 0)'.
                                        nuevoValor notNil ifTrue: [veh modPuerta: nuevoValor. modifico := true].
                                    ].
                                    opmod = 8 ifTrue: [
                                        nuevoValor := pedirNumeroPositivo value: 'Nueva cap. baúl (> 0)'.
                                        nuevoValor notNil ifTrue: [veh modCapBaul: nuevoValor. modifico := true].
                                    ].
                                ].
                            ]
                            ifFalse: [
                                Transcript show: '1. Marca | 2. Modelo | 3. Año | 4. Precio | 5. Km | 6. Estado | 7. Cilindrada | 8. ABS'; cr.
                                opmod := pedirNumeroConCondicion value: 'Seleccione el campo a modificar (1-8)' value: [:n | n between: 1 and: 8].
                                opmod notNil ifTrue: [
                                    opmod = 1 ifTrue: [
                                        nuevoValor := pedirTextoNoVacio value: 'Nueva marca'.
                                        nuevoValor notNil ifTrue: [veh modmarca: nuevoValor. modifico := true].
                                    ].
                                    opmod = 2 ifTrue: [
                                        nuevoValor := pedirTextoNoVacio value: 'Nuevo modelo'.
                                        nuevoValor notNil ifTrue: [veh modModelo: nuevoValor. modifico := true].
                                    ].
                                    opmod = 3 ifTrue: [
                                        nuevoValor := pedirNumeroPositivo value: 'Nuevo año (> 0)'.
                                        nuevoValor notNil ifTrue: [veh modaniofab: nuevoValor. modifico := true].
                                    ].
                                    opmod = 4 ifTrue: [
                                        nuevoValor := pedirNumeroPositivo value: 'Nuevo precio (> 0)'.
                                        nuevoValor notNil ifTrue: [veh modprecio: nuevoValor. modifico := true].
                                    ].
                                    opmod = 5 ifTrue: [
                                        nuevoValor := pedirNumeroConCondicion value: 'Nuevo kilometraje (>= 0)' value: [:n | n >= 0].
                                        nuevoValor notNil ifTrue: [veh modkilometraje: nuevoValor. modifico := true].
                                    ].
                                    opmod = 6 ifTrue: [
                                        nuevoValor := ChoicePrompter choices: #('disponible' 'reservado' 'vendido') caption: 'Seleccione nuevo estado'.
                                        nuevoValor notNil ifTrue: [veh modestado: nuevoValor. modifico := true].
                                    ].
                                    opmod = 7 ifTrue: [
                                        nuevoValor := pedirNumeroPositivo value: 'Nueva cilindrada cc (> 0)'.
                                        nuevoValor notNil ifTrue: [veh modCilindrada: nuevoValor. modifico := true].
                                    ].
                                    opmod = 8 ifTrue: [
                                        veh modAbs: (MessageBox confirm: '¿Posee sistema ABS?').
                                        modifico := true.
                                    ].
                                ].
                            ].
                        modifico
                            ifTrue: [ Transcript show: 'Vehículo modificado con éxito.'; cr ]
                            ifFalse: [ Transcript show: 'Modificación cancelada o sin cambios.'; cr ].
                    ].

                    "--- ELIMINAR ---"
                    subAccion = 'Eliminar vehículo' ifTrue: [
                        (MessageBox confirm: '¿Confirma que desea eliminar el vehículo?') ifTrue: [
                            cons eliminarVehiculo: veh.
                            Transcript show: 'Vehículo con patente ', patbusqueda, ' eliminado exitosamente.'; cr.
                        ].
                    ].
                ].
        ].
        Transcript flush.
    ];

    "--- OPCIÓN 5: LISTADOS Y FILTROS ---"
    at: 5 put: [
        | subOpciones subElegida coleccionFiltrada marcaBuscada |

        subOpciones := #(
            '1. Vehículos fabricados antes de 2015'
            '2. Vehículos con menos de 30.000 km'
            '3. Vehículos por marca'
            '4. Volver al menú principal'
        ).

        subElegida := ChoicePrompter 
            choices: subOpciones 
            caption: 'Filtros y Listados'.

        (subElegida notNil and: [subElegida ~= '4. Volver al menú principal']) ifTrue: [
            coleccionFiltrada := OrderedCollection new.

          
            subElegida = '1. Vehículos fabricados antes de 2015' ifTrue: [
                Transcript cr; show: '=================================================='; cr.
                Transcript show: ' LISTADO: Vehículos fabricados antes de 2015'; cr.
                Transcript show: '=================================================='; cr.
                coleccionFiltrada := cons verTodos select: [:cadaUno | cadaUno verAnioFab < 2015].
            ].

            subElegida = '2. Vehículos con menos de 30.000 km' ifTrue: [
                Transcript cr; show: '=================================================='; cr.
                Transcript show: ' LISTADO: Vehículos con menos de 30.000 km'; cr.
                Transcript show: '=================================================='; cr.
                coleccionFiltrada := cons verTodos select: [:cadaUno | cadaUno verKilometraje < 30000].
            ].

            subElegida = '3. Vehículos por marca' ifTrue: [
                marcaBuscada := Prompter prompt: 'Ingrese la marca a filtrar:'.
                (marcaBuscada notNil and: [marcaBuscada trimBlanks notEmpty]) ifTrue: [
                    Transcript cr; show: '=================================================='; cr.
                    Transcript show: ' LISTADO: Vehículos de la marca ', marcaBuscada; cr.
                    Transcript show: '=================================================='; cr.
                    coleccionFiltrada := cons verTodos select: [:cadaUno | cadaUno verMarcas asLowercase = marcaBuscada trimBlanks asLowercase].
                ].
            ].

            coleccionFiltrada isEmpty
                ifTrue: [
                    Transcript show: 'No se encontraron vehículos para el criterio seleccionado.'; cr.
                ]
                ifFalse: [
                    coleccionFiltrada do: [:unVeh |
                        Transcript show: 'Patente: ', unVeh verPatente;
                            show: ' | Marca: ', unVeh verMarcas;
                            show: ' | Modelo: ', unVeh verModelo;
                            show: ' | Año: ', unVeh verAnioFab printString;
                            show: ' | Km: ', unVeh verKilometraje printString;
                            show: ' | Precio: $', unVeh verPrecio printString;
                            show: ' | Estado: ', unVeh verEstado; cr.

                        (unVeh isKindOf: Automovil)
                            ifTrue: [
                                Transcript show: '   [Auto] Puertas: ', unVeh verPuerta printString;
                                    show: ' - Baúl: ', unVeh vercapacidad printString, ' L'; cr.
                            ]
                            ifFalse: [
                                Transcript show: '   [Moto] Cilindrada: ', unVeh verCilindrada printString, ' cc';
                                    show: ' - ABS: ', (unVeh verAbs ifTrue: ['Sí'] ifFalse: ['No']); cr.
                            ].
                        Transcript show: '--------------------------------------------------'; cr.
                    ].
                    Transcript show: 'Total listados: ', coleccionFiltrada size printString; cr.
                ].
            Transcript flush.
        ].
    ];

    "--- OPCIÓN 6: ESTADÍSTICAS Y SEGUROS ---"
    at: 6 put: [
        | disponibles promedio suma limite unidadesCaras masBarato totalSeguros |
        Transcript cr; show: '=================================================='; cr.
        Transcript show: '       ESTADÍSTICAS Y SEGUROS (DISPONIBLES)       '; cr.
        Transcript show: '=================================================='; cr.

        
        disponibles := cons verTodos select: [:unVeh | unVeh estaDisponible].

        disponibles isEmpty
            ifTrue: [
                Transcript show: 'No hay vehículos disponibles en la concesionaria.'; cr.
            ]
            ifFalse: [
              
                suma := disponibles inject: 0 into: [:acum :unVeh | acum + unVeh verPrecio].
                promedio := (suma / disponibles size) asFloat.
                limite := promedio * 1.5.

                Transcript show: '1. Precio promedio: $', (promedio roundTo: 0.01) printString; cr.
                Transcript show: '   (Umbral 1.5x promedio: $', (limite roundTo: 0.01) printString, ')'; cr; cr.

            
                unidadesCaras := disponibles select: [:unVeh | unVeh verPrecio > limite].
                Transcript show: '2. Vehículos que superan 1.5 veces el promedio (', unidadesCaras size printString, '):'; cr.
                unidadesCaras isEmpty
                    ifTrue: [
                        Transcript show: '   Ningún vehículo disponible supera ese umbral.'; cr.
                    ]
                    ifFalse: [
                        unidadesCaras do: [:unVeh |
                            Transcript show: '   - Patente: ', unVeh verPatente, 
                                            ' | Marca: ', unVeh verMarcas, 
                                            ' | Modelo: ', unVeh verModelo, 
                                            ' | Precio: $', unVeh verPrecio printString; cr.
                        ].
                    ].
                Transcript cr.

          
                masBarato := disponibles first.
                disponibles do: [:unVeh |
                    unVeh verPrecio < masBarato verPrecio ifTrue: [masBarato := unVeh].
                ].
                Transcript show: '3. Vehículo disponible de menor precio:'; cr.
                Transcript show: '   - Patente: ', masBarato verPatente, 
                                ' | Marca: ', masBarato verMarcas, 
                                ' | Modelo: ', masBarato verModelo, 
                                ' | Precio: $', masBarato verPrecio printString; cr; cr.

              
                totalSeguros := disponibles inject: 0 into: [:acum :unVeh | acum + unVeh calcularSeguro].
                Transcript show: '4. Costo total estimado de seguros (unidades disponibles): $', (totalSeguros roundTo: 0.01) printString; cr.
            ].

        Transcript show: '=================================================='; cr.
        Transcript flush.
    ];

    "--- OPCIÓN 7: ELIMINAR VENDIDOS Y RESUMEN POR MARCA ---"
at: 7 put: [
    | vendidos dicResumen disponibles |
    Transcript cr; show: '=================================================='; cr.
    Transcript show: '   ELIMINACIÓN DE VENDIDOS Y RESUMEN POR MARCA    '; cr.
    Transcript show: '=================================================='; cr.

    vendidos := cons verTodos select: [:cadaUno | cadaUno verEstado asLowercase = 'vendido'].
    vendidos do: [:unVendido | cons eliminarVehiculo: unVendido].
    Transcript show: 'Se eliminaron ', vendidos size printString, ' vehículo(s) vendido(s) del stock activo.'; cr; cr.

    disponibles := cons verTodos select: [:cadaUno | cadaUno verEstado asLowercase = 'disponible'].
    dicResumen := Dictionary new.
    disponibles do: [:unVeh |
        | marca cantActual |
        marca := unVeh verMarca. "Cambiá a verMarcas si así lo definiste en Vehiculo"
        cantActual := dicResumen at: marca ifAbsent: [0].
        dicResumen at: marca put: cantActual + 1.
    ].

    Transcript show: '--- Vehículos disponibles por marca ---'; cr.
    dicResumen isEmpty
        ifTrue: [
            Transcript show: 'No hay vehículos disponibles actualmente en stock.'; cr.
        ]
        ifFalse: [
            dicResumen keysAndValuesDo: [:marca :cantidad |
                Transcript show: 'Marca: ', marca printString, ' -> Cantidad disponible: ', cantidad printString; cr.
            ].
        ].

    Transcript show: '=================================================='; cr.
    Transcript flush.
];
at: 8 put: [salir := true].

"=================================================="
" BUCLE PRINCIPAL DEL MENÚ                        "
"=================================================="
listaOpciones := #(
    '1. Crear y cargar concesionaria'
    '2. Cargar concesionaria con vehículos'
    '3. Calcular costo de seguro'
    '4. Búsqueda y modificación de vehículos'
    '5. Listado y filtros (<2015 y <30k km)'
    '6. Estadísticas y seguros'
    '7. Eliminar vendidos y resumen por marca'
    '8. Salir'
).

salir := false.

[salir] whileFalse: [
    opcionSeleccionada := ChoicePrompter 
        choices: listaOpciones 
        caption: 'Menú Concesionaria'.

    (opcionSeleccionada isNil or: [opcionSeleccionada = '8. Salir'])
        ifTrue: [
            salir := true.
        ]
        ifFalse: [
            | indice |
            indice := listaOpciones indexOf: opcionSeleccionada.
            (acciones at: indice) value.
        ].
].

Transcript show: 'Programa finalizado.'; cr.
Transcript flush.