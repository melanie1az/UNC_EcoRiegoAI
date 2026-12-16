package EcoRiego_Trazabilidad {
    doc /* Matriz de trazabilidad en el modelo. Relaciona los cuatro artefactos:
           - Stakeholder y necesidad: declarado en cada necesidad (stakeholder).
           - Caso de uso y necesidad: dependencias TR-UC (el caso de uso satisface la necesidad).
           - Flujo de contexto y caso de uso: dependencias TR-FL (la interacción externa participa en el caso de uso).
           - MoE y necesidad: dependencias TR-MOE (la MoE evalúa la necesidad).
           Elementos sin correspondencia y su explicación:
           06_trazabilidad/matriz_trazabilidad.md. */

    private import EcoRiego_StakeholdersNecesidades::*;
    private import EcoRiego_CasosDeUso::*;
    private import EcoRiego_ContextoSistema::*;
    private import EcoRiego_MedidasEfectividad::*;

    // =========================================================================
    // Caso de uso satisface necesidad
    // =========================================================================
    dependency <'TR-UC01'> from UC01_MantenerParcelaRegada to NE01_RegarSegunNecesidad;
    dependency <'TR-UC02'> from UC02_DetenerRiegoPorRiesgo to NE02_DetenerRiegoATiempo;
    dependency <'TR-UC03'> from UC03_RecibirAlertaHelada to NE03_AvisoHelada;
    dependency <'TR-UC04'> from UC04_ConsultarEstadoParcela to NE04_ConocerEstadoParcela;
    dependency <'TR-UC05'> from UC05_MantenerContinuidadRegistros to NE05_OperarSinConexion;
    dependency <'TR-UC06'> from UC06_SupervisarFuncionamiento to NE07_DetectarFallasMedicion;
    dependency <'TR-UC07'> from UC07_ConfigurarParametros to NE08_ConfigurarParametros;
    dependency <'TR-UC08'> from UC08_ConsultarConsumoAgua to NE09_ConocerConsumoAgua, NE10_RegistrosVerificables;
    dependency <'TR-UC09'> from UC09_ObtenerHistoricosMejora to NE11_HistoricosParaMejora;
    // NE-06 (costo asequible) no tiene caso de uso: es una condición de
    // calidad, no un objetivo de un actor. Se evalúa con MOE-12.

    // =========================================================================
    // Interacción externa (flujo de contexto) participa en caso de uso
    // =========================================================================
    dependency <'TR-FL01'> from contextoEcoRiego::fl01, contextoEcoRiego::fl02,
        contextoEcoRiego::fl04, contextoEcoRiego::fl05, contextoEcoRiego::fl06
        to UC01_MantenerParcelaRegada;
    dependency <'TR-FL02'> from contextoEcoRiego::fl01, contextoEcoRiego::fl04,
        contextoEcoRiego::fl05, contextoEcoRiego::fl07, contextoEcoRiego::fl08
        to UC02_DetenerRiegoPorRiesgo;
    dependency <'TR-FL03'> from contextoEcoRiego::fl02, contextoEcoRiego::fl07,
        contextoEcoRiego::fl08, contextoEcoRiego::fl18
        to UC03_RecibirAlertaHelada;
    dependency <'TR-FL04'> from contextoEcoRiego::fl06, contextoEcoRiego::fl08
        to UC04_ConsultarEstadoParcela;
    dependency <'TR-FL05'> from contextoEcoRiego::fl03, contextoEcoRiego::fl09,
        contextoEcoRiego::fl16, contextoEcoRiego::fl17
        to UC05_MantenerContinuidadRegistros;
    dependency <'TR-FL06'> from contextoEcoRiego::fl09, contextoEcoRiego::fl10
        to UC06_SupervisarFuncionamiento;
    dependency <'TR-FL07'> from contextoEcoRiego::fl11, contextoEcoRiego::fl12
        to UC07_ConfigurarParametros;
    dependency <'TR-FL08'> from contextoEcoRiego::fl04, contextoEcoRiego::fl13,
        contextoEcoRiego::fl14, contextoEcoRiego::fl15
        to UC08_ConsultarConsumoAgua;
    dependency <'TR-FL09'> from contextoEcoRiego::fl19, contextoEcoRiego::fl20
        to UC09_ObtenerHistoricosMejora;

    // =========================================================================
    // MoE evalúa necesidad
    // =========================================================================
    dependency <'TR-MOE01'> from MOE01_AhorroAgua to NE01_RegarSegunNecesidad;
    dependency <'TR-MOE02'> from MOE02_HumedadEnRango to NE01_RegarSegunNecesidad;
    dependency <'TR-MOE03'> from MOE03_TiempoDetencionRiesgo to NE02_DetenerRiegoATiempo;
    dependency <'TR-MOE04'> from MOE04_HeladasAvisadas to NE03_AvisoHelada;
    dependency <'TR-MOE05'> from MOE05_ComprensionInformacion to NE04_ConocerEstadoParcela;
    dependency <'TR-MOE06'> from MOE06_ContinuidadRegistros to NE05_OperarSinConexion;
    dependency <'TR-MOE07'> from MOE07_DisponibilidadOperacion to NE05_OperarSinConexion;
    dependency <'TR-MOE08'> from MOE08_TiempoAvisoFalla to NE07_DetectarFallasMedicion;
    dependency <'TR-MOE09'> from MOE09_CambiosNoAutorizados to NE08_ConfigurarParametros;
    dependency <'TR-MOE10'> from MOE10_ExactitudConsumo to NE09_ConocerConsumoAgua, NE10_RegistrosVerificables;
    dependency <'TR-MOE11'> from MOE11_CompletitudHistoricos to NE11_HistoricosParaMejora;
    dependency <'TR-MOE12'> from MOE12_CostoPorParcela to NE06_CostoAsequible;

    // =========================================================================
    // Vista de trazabilidad
    // =========================================================================
    view <'VW-TR'> vistaTrazabilidad {
        doc /* Trazabilidad: flujos de contexto a casos de uso (TR-FL), casos de
               uso a necesidades (TR-UC) y MoE a necesidades (TR-MOE). */
        expose EcoRiego_Trazabilidad::*;
        render Views::asTreeDiagram;
    }
}
