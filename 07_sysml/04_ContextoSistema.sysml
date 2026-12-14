package EcoRiego_ContextoSistema {
    doc /* C3 - System Context. El SoI aparece como una sola unidad delimitada;
           cada flujo cruza su frontera. Los puertos son lógicos: representan lo
           que entra y sale del SoI y no prejuzgan dispositivos, canales ni
           protocolos. Catálogo y justificación de los flujos:
           04_system_context/C3_contexto_sistema.md. */

    private import EcoRiego_SistemaDeInteres::*;
    private import EcoRiego_StakeholdersNecesidades::*;

    // =========================================================================
    // Contenido de los flujos que cruzan la frontera
    // =========================================================================
    item def HumedadSuelo {
        doc /* FL-01 (información sobre materia): contenido de agua del suelo de la parcela, en %. */
    }
    item def CondicionesAtmosfericas {
        doc /* FL-02 (información): temperatura (°C), humedad relativa (%) y radiación solar. */
    }
    item def EnergiaSolar {
        doc /* FL-03 (energía): energía solar disponible en la parcela. */
    }
    item def CaudalRiego {
        doc /* FL-04 (materia observada): agua que circula por la línea de riego, en L/min. */
    }
    item def OrdenBomba {
        doc /* FL-05 (información, señal de mando): orden de marcha o de parada de la bomba. */
    }
    item def EstadoParcela {
        doc /* FL-06 (información): variables actuales, última decisión de riego y alertas activas. */
    }
    item def AlertaLocal {
        doc /* FL-07 (información, señal luminosa y sonora): aviso de helada o de detención por riesgo. */
    }
    item def ConsultaAgricultor {
        doc /* FL-08 (información): consulta del estado y confirmación de una alerta. */
    }
    item def EstadoOperativo {
        doc /* FL-09 (información): estado de operación, avisos de medición dudosa y registros pendientes. */
    }
    item def AccionMantenimiento {
        doc /* FL-10 (información): calibración, reemplazo o verificación realizada en campo. */
    }
    item def ParametrosOperacion {
        doc /* FL-11 (información): cultivo, umbrales y datos de la parcela autorizados. */
    }
    item def RegistroConfiguracion {
        doc /* FL-12 (información): confirmación y registro de cada cambio de configuración. */
    }
    item def SolicitudConsumo {
        doc /* FL-13 (información): parcelas y periodo de los que se pide el consumo. */
    }
    item def ReporteConsumo {
        doc /* FL-14 (información): volumen de agua usado por parcela y periodo. */
    }
    item def RegistroVolumenVerificable {
        doc /* FL-15 (información): registro del volumen usado con fecha, parcela y origen del dato. */
    }
    item def RegistrosSincronizar {
        doc /* FL-16 (información): registros que el SoI transmite a través de la red cuando hay conexión. */
    }
    item def EstadoConexion {
        doc /* FL-17 (información): disponibilidad de la red y confirmación de entrega. */
    }
    item def AvisoMeteorologico {
        doc /* FL-18 (información, por validar): aviso oficial de helada para la zona. */
    }
    item def HistoricosLimpios {
        doc /* FL-19 (información, fase futura): históricos completos y sin duplicados. */
    }
    item def CriterioDecisionActualizado {
        doc /* FL-20 (información, fase futura): nueva versión autorizada del criterio de decisión de riego. */
    }

    // =========================================================================
    // Interfaces vistas desde el SoI (in = hacia el SoI, out = desde el SoI)
    // =========================================================================
    port def InterfazParcela {
        in item humedad : HumedadSuelo;
    }
    port def InterfazAmbiente {
        in item condiciones : CondicionesAtmosfericas;
        in item energia : EnergiaSolar;
    }
    port def InterfazBomba {
        in item caudal : CaudalRiego;
        out item orden : OrdenBomba;
    }
    port def InterfazAgricultor {
        out item estado : EstadoParcela;
        out item alerta : AlertaLocal;
        in item consulta : ConsultaAgricultor;
    }
    port def InterfazTecnico {
        out item estado : EstadoOperativo;
        in item accion : AccionMantenimiento;
    }
    port def InterfazAdministrador {
        in item parametros : ParametrosOperacion;
        out item registro : RegistroConfiguracion;
    }
    port def InterfazJunta {
        in item solicitud : SolicitudConsumo;
        out item reporte : ReporteConsumo;
    }
    port def InterfazAutoridad {
        out item registro : RegistroVolumenVerificable;
    }
    port def InterfazRed {
        out item registros : RegistrosSincronizar;
        in item estadoConexion : EstadoConexion;
    }
    port def InterfazMeteorologia {
        in item aviso : AvisoMeteorologico;
    }
    port def InterfazEquipoDesarrollo {
        out item historicos : HistoricosLimpios;
        in item modelo : CriterioDecisionActualizado;
    }

    // =========================================================================
    // Contexto de Caja Negra: una sola frontera y sus entidades externas
    // =========================================================================
    part contextoEcoRiego {
        doc /* Sistema de interés y todo lo que interactúa con él. Lo que está
               dentro de ecoRiego no se descompone en esta etapa. */

        part ecoRiego : EcoRiegoAI {
            port pParcela : InterfazParcela;
            port pAmbiente : InterfazAmbiente;
            port pBomba : InterfazBomba;
            port pAgricultor : InterfazAgricultor;
            port pTecnico : InterfazTecnico;
            port pAdministrador : InterfazAdministrador;
            port pJunta : InterfazJunta;
            port pAutoridad : InterfazAutoridad;
            port pRed : InterfazRed;
            port pMeteorologia : InterfazMeteorologia;
            port pEquipo : InterfazEquipoDesarrollo;
        }

        // Entorno físico
        part parcela : ParcelaCultivo {
            port pSoI : ~InterfazParcela;
        }
        part ambiente : AmbienteAtmosferico {
            port pSoI : ~InterfazAmbiente;
        }
        // Sistemas externos
        part bomba : FuenteAguaBomba {
            port pSoI : ~InterfazBomba;
        }
        part red : RedConectividad {
            port pSoI : ~InterfazRed;
        }
        part meteorologia : ServicioMeteorologico {
            port pSoI : ~InterfazMeteorologia;
        }
        // Actores humanos u organizacionales
        part agricultor : AgricultorFamiliar {
            port pSoI : ~InterfazAgricultor;
        }
        part tecnico : TecnicoCampo {
            port pSoI : ~InterfazTecnico;
        }
        part administrador : AdministradorPlataforma {
            port pSoI : ~InterfazAdministrador;
        }
        part junta : JuntaUsuariosRiego {
            port pSoI : ~InterfazJunta;
        }
        part autoridad : AutoridadLocalAgua {
            port pSoI : ~InterfazAutoridad;
        }
        part equipo : EquipoDesarrollo {
            port pSoI : ~InterfazEquipoDesarrollo;
        }

        flow <'FL-01'> fl01 of HumedadSuelo
            from parcela.pSoI.humedad to ecoRiego.pParcela.humedad;
        flow <'FL-02'> fl02 of CondicionesAtmosfericas
            from ambiente.pSoI.condiciones to ecoRiego.pAmbiente.condiciones;
        flow <'FL-03'> fl03 of EnergiaSolar
            from ambiente.pSoI.energia to ecoRiego.pAmbiente.energia;
        flow <'FL-04'> fl04 of CaudalRiego
            from bomba.pSoI.caudal to ecoRiego.pBomba.caudal;
        flow <'FL-05'> fl05 of OrdenBomba
            from ecoRiego.pBomba.orden to bomba.pSoI.orden;
        flow <'FL-06'> fl06 of EstadoParcela
            from ecoRiego.pAgricultor.estado to agricultor.pSoI.estado;
        flow <'FL-07'> fl07 of AlertaLocal
            from ecoRiego.pAgricultor.alerta to agricultor.pSoI.alerta;
        flow <'FL-08'> fl08 of ConsultaAgricultor
            from agricultor.pSoI.consulta to ecoRiego.pAgricultor.consulta;
        flow <'FL-09'> fl09 of EstadoOperativo
            from ecoRiego.pTecnico.estado to tecnico.pSoI.estado;
        flow <'FL-10'> fl10 of AccionMantenimiento
            from tecnico.pSoI.accion to ecoRiego.pTecnico.accion;
        flow <'FL-11'> fl11 of ParametrosOperacion
            from administrador.pSoI.parametros to ecoRiego.pAdministrador.parametros;
        flow <'FL-12'> fl12 of RegistroConfiguracion
            from ecoRiego.pAdministrador.registro to administrador.pSoI.registro;
        flow <'FL-13'> fl13 of SolicitudConsumo
            from junta.pSoI.solicitud to ecoRiego.pJunta.solicitud;
        flow <'FL-14'> fl14 of ReporteConsumo
            from ecoRiego.pJunta.reporte to junta.pSoI.reporte;
        flow <'FL-15'> fl15 of RegistroVolumenVerificable
            from ecoRiego.pAutoridad.registro to autoridad.pSoI.registro;
        flow <'FL-16'> fl16 of RegistrosSincronizar
            from ecoRiego.pRed.registros to red.pSoI.registros;
        flow <'FL-17'> fl17 of EstadoConexion
            from red.pSoI.estadoConexion to ecoRiego.pRed.estadoConexion;
        flow <'FL-18'> fl18 of AvisoMeteorologico
            from meteorologia.pSoI.aviso to ecoRiego.pMeteorologia.aviso {
            doc /* Por validar (AV-03): uso de avisos oficiales de helada. */
        }
        flow <'FL-19'> fl19 of HistoricosLimpios
            from ecoRiego.pEquipo.historicos to equipo.pSoI.historicos {
            doc /* Fase futura. */
        }
        flow <'FL-20'> fl20 of CriterioDecisionActualizado
            from equipo.pSoI.modelo to ecoRiego.pEquipo.modelo {
            doc /* Fase futura. */
        }
    }

    // =========================================================================
    // Vista C3
    // =========================================================================
    view <'VW-C3'> vistaContexto {
        doc /* C3: el SoI como una unidad, sus entidades externas y los flujos FL-01 a FL-20. */
        expose contextoEcoRiego::**;
        render Views::asInterconnectionDiagram;
    }
}
