package EcoRiego_CasosDeUso {
    doc /* C2 - Use Cases. Casos de uso de EcoRiego AI vistos desde fuera: cada
           uno representa un objetivo de un actor y tiene al SoI como sujeto.
           Los escenarios completos (precondiciones, flujo principal, flujos
           alternativos y postcondiciones) están en
           03_use_cases/C2_especificaciones_casos_uso.md. En cada doc se indican
           la necesidad que satisface, los flujos de contexto (C3) y las MoE (C4). */

    private import EcoRiego_SistemaDeInteres::*;
    private import EcoRiego_StakeholdersNecesidades::*;

    use case def <'UC-01'> UC01_MantenerParcelaRegada {
        doc /* Satisface NE-01 | Flujos FL-01, FL-02, FL-04, FL-05, FL-06 | MOE-01, MOE-02 */
        subject sistema : EcoRiegoAI;
        actor agricultor : AgricultorFamiliar;
        actor bomba : FuenteAguaBomba;
        objective {
            doc /* Mantener la parcela regada según lo que el suelo y el cultivo
                   necesitan, sin decidir a ojo ni por horario fijo. */
        }
    }

    use case def <'UC-02'> UC02_DetenerRiegoPorRiesgo {
        doc /* Satisface NE-02 | Flujos FL-01, FL-04, FL-05, FL-07, FL-08 | MOE-03 */
        subject sistema : EcoRiegoAI;
        actor agricultor : AgricultorFamiliar;
        actor bomba : FuenteAguaBomba;
        objective {
            doc /* Que el riego se detenga a tiempo cuando el suelo se satura o deja
                   de llegar agua por la línea, y que el agricultor se entere. */
        }
    }

    use case def <'UC-03'> UC03_RecibirAlertaHelada {
        doc /* Satisface NE-03 | Flujos FL-02, FL-07, FL-08, FL-18 | MOE-04 */
        subject sistema : EcoRiegoAI;
        actor agricultor : AgricultorFamiliar;
        actor servicioMeteorologico : ServicioMeteorologico;
        objective {
            doc /* Recibir un aviso oportuno, visual y sonoro, cuando hay condición
                   de helada en la parcela, para proteger el cultivo. */
        }
    }

    use case def <'UC-04'> UC04_ConsultarEstadoParcela {
        doc /* Satisface NE-04 | Flujos FL-06, FL-08 | MOE-05 */
        subject sistema : EcoRiegoAI;
        actor agricultor : AgricultorFamiliar;
        objective {
            doc /* Conocer el estado actual de la parcela, la última decisión de riego
                   y las alertas, en la parcela o a distancia. */
        }
    }

    use case def <'UC-05'> UC05_MantenerContinuidadRegistros {
        doc /* Satisface NE-05 | Flujos FL-03, FL-09, FL-16, FL-17 | MOE-06, MOE-07 */
        subject sistema : EcoRiegoAI;
        actor tecnico : TecnicoCampo;
        actor red : RedConectividad;
        objective {
            doc /* Verificar que, durante y después de una desconexión, la parcela
                   siguió protegida y los registros quedaron completos y sin duplicados. */
        }
    }

    use case def <'UC-06'> UC06_SupervisarFuncionamiento {
        doc /* Satisface NE-07 | Flujos FL-09, FL-10 | MOE-08 */
        subject sistema : EcoRiegoAI;
        actor tecnico : TecnicoCampo;
        objective {
            doc /* Detectar mediciones dudosas o ausencia de reportes y registrar la
                   acción de mantenimiento o calibración realizada. */
        }
    }

    use case def <'UC-07'> UC07_ConfigurarParametros {
        doc /* Satisface NE-08 | Flujos FL-11, FL-12 | MOE-09 */
        subject sistema : EcoRiegoAI;
        actor administrador : AdministradorPlataforma;
        objective {
            doc /* Configurar el cultivo y los umbrales de operación de una parcela
                   de forma autorizada y con registro de cada cambio. */
        }
    }

    use case def <'UC-08'> UC08_ConsultarConsumoAgua {
        doc /* Satisface NE-09, NE-10 | Flujos FL-04, FL-13, FL-14, FL-15 | MOE-10 */
        subject sistema : EcoRiegoAI;
        actor junta : JuntaUsuariosRiego;
        actor autoridad : AutoridadLocalAgua;
        objective {
            doc /* Obtener el consumo de agua por parcela y periodo para planificar
                   turnos y, cuando se solicite, entregarlo como registro verificable. */
        }
    }

    use case def <'UC-09'> UC09_ObtenerHistoricosMejora {
        doc /* Fase futura. Satisface NE-11 | Flujos FL-19, FL-20 | MOE-11 */
        subject sistema : EcoRiegoAI;
        actor equipo : EquipoDesarrollo;
        objective {
            doc /* Obtener históricos de campo limpios para mejorar el modelo de
                   decisión y entregar al SoI el criterio actualizado. */
        }
    }

    // =========================================================================
    // Vista C2
    // =========================================================================
    view <'VW-C2'> vistaCasosUso {
        doc /* C2: casos de uso UC-01 a UC-09 con su sujeto y sus actores. */
        expose UC01_MantenerParcelaRegada;
        expose UC02_DetenerRiegoPorRiesgo;
        expose UC03_RecibirAlertaHelada;
        expose UC04_ConsultarEstadoParcela;
        expose UC05_MantenerContinuidadRegistros;
        expose UC06_SupervisarFuncionamiento;
        expose UC07_ConfigurarParametros;
        expose UC08_ConsultarConsumoAgua;
        expose UC09_ObtenerHistoricosMejora;
        render Views::asTreeDiagram;
    }
}
