package EcoRiego_StakeholdersNecesidades {
    doc /* C1 - Stakeholder Needs. Stakeholders de EcoRiego AI y sus necesidades.
           Cada necesidad se modela como un requirement def con su stakeholder y
           su prioridad. La justificación completa está en
           02_stakeholders_needs/C1_stakeholders_necesidades.md. */

    private import ScalarValues::*;
    private import EcoRiego_SistemaDeInteres::*;

    // =========================================================================
    // Stakeholders (tipo y relación con el sistema en la documentación)
    // =========================================================================
    part def <'ST-01'> AgricultorFamiliar {
        doc /* Primario, externo. Dueño de la parcela y usuario principal: recibe
               el riego, las alertas y la información del estado de su parcela. */
    }
    part def <'ST-02'> TecnicoCampo {
        doc /* Primario, interno. Instala, calibra y mantiene el sistema en campo. */
    }
    part def <'ST-03'> AdministradorPlataforma {
        doc /* Primario, interno. Configura parcelas, cultivos y parámetros de
               operación, y controla quién puede cambiarlos. */
    }
    part def <'ST-04'> JuntaUsuariosRiego {
        doc /* Secundario, externo. Organización de usuarios de agua de la
               microcuenca que asigna los turnos de riego. */
    }
    part def <'ST-05'> AutoridadLocalAgua {
        doc /* Secundario, externo. Autoridad Local del Agua (ALA, órgano de la ANA), que supervisa
               el uso del agua según la Ley N.° 29338. */
    }
    part def <'ST-06'> EquipoDesarrollo {
        doc /* Secundario, interno. Equipo que mejora el criterio de decisión de
               riego con datos de campo (fase futura). */
    }

    // =========================================================================
    // Necesidades
    // =========================================================================
    abstract requirement def NecesidadStakeholder {
        doc /* Necesidad expresada por uno o más stakeholders respecto del SoI. */
        subject sistema : EcoRiegoAI;
        attribute prioridad : String;
    }

    requirement def <'NE-01'> NE01_RegarSegunNecesidad :> NecesidadStakeholder {
        doc /* Regar la parcela según lo que el suelo y el cultivo necesitan, sin
               decidir a ojo ni por un horario fijo. */
        subject :>> sistema;
        stakeholder agricultor : AgricultorFamiliar;
        attribute :>> prioridad = "Alta";
    }
    requirement def <'NE-02'> NE02_DetenerRiegoATiempo :> NecesidadStakeholder {
        doc /* Que el riego se detenga a tiempo si el suelo ya está saturado o si
               deja de llegar agua por la línea de riego. */
        subject :>> sistema;
        stakeholder agricultor : AgricultorFamiliar;
        attribute :>> prioridad = "Alta";
    }
    requirement def <'NE-03'> NE03_AvisoHelada :> NecesidadStakeholder {
        doc /* Recibir un aviso oportuno de helada en la parcela, también de noche. */
        subject :>> sistema;
        stakeholder agricultor : AgricultorFamiliar;
        attribute :>> prioridad = "Alta";
    }
    requirement def <'NE-04'> NE04_ConocerEstadoParcela :> NecesidadStakeholder {
        doc /* Conocer el estado de la parcela y del riego (humedad del suelo,
               clima, última decisión y alertas) en la parcela y a distancia. */
        subject :>> sistema;
        stakeholder agricultor : AgricultorFamiliar;
        attribute :>> prioridad = "Media";
    }
    requirement def <'NE-05'> NE05_OperarSinConexion :> NecesidadStakeholder {
        doc /* Que el sistema siga decidiendo y no pierda registros aunque falle la
               conexión a internet o no haya red eléctrica en la parcela. */
        subject :>> sistema;
        stakeholder agricultor : AgricultorFamiliar;
        stakeholder tecnico : TecnicoCampo;
        attribute :>> prioridad = "Alta";
    }
    requirement def <'NE-06'> NE06_CostoAsequible :> NecesidadStakeholder {
        doc /* Que el sistema sea asequible para la agricultura familiar y no
               genere pagos mensuales. */
        subject :>> sistema;
        stakeholder agricultor : AgricultorFamiliar;
        attribute :>> prioridad = "Media";
    }
    requirement def <'NE-07'> NE07_DetectarFallasMedicion :> NecesidadStakeholder {
        doc /* Enterarse pronto cuando una medición es dudosa o el sistema deja de
               reportar, para corregirlo en campo. */
        subject :>> sistema;
        stakeholder tecnico : TecnicoCampo;
        attribute :>> prioridad = "Media";
    }
    requirement def <'NE-08'> NE08_ConfigurarParametros :> NecesidadStakeholder {
        doc /* Configurar los parámetros de operación de cada parcela (cultivo y
               umbrales) de forma controlada y con registro de cambios. */
        subject :>> sistema;
        stakeholder administrador : AdministradorPlataforma;
        attribute :>> prioridad = "Media";
    }
    requirement def <'NE-09'> NE09_ConocerConsumoAgua :> NecesidadStakeholder {
        doc /* Conocer el consumo de agua de cada parcela por periodo para
               planificar los turnos de riego. */
        subject :>> sistema;
        stakeholder junta : JuntaUsuariosRiego;
        attribute :>> prioridad = "Media";
    }
    requirement def <'NE-10'> NE10_RegistrosVerificables :> NecesidadStakeholder {
        doc /* Disponer, cuando lo solicite, de registros verificables del volumen
               de agua usado en el riego. */
        subject :>> sistema;
        stakeholder autoridad : AutoridadLocalAgua;
        attribute :>> prioridad = "Baja";
    }
    requirement def <'NE-11'> NE11_HistoricosParaMejora :> NecesidadStakeholder {
        doc /* Contar con históricos de campo completos y sin duplicados para
               mejorar el criterio de decisión de riego (fase futura). */
        subject :>> sistema;
        stakeholder equipo : EquipoDesarrollo;
        attribute :>> prioridad = "Baja";
    }

    // =========================================================================
    // Vista C1
    // =========================================================================
    view <'VW-C1'> vistaStakeholdersNecesidades {
        doc /* C1: stakeholders ST-01 a ST-06 y necesidades NE-01 a NE-11. */
        expose EcoRiego_StakeholdersNecesidades::*;
        render Views::asTreeDiagram;
    }
}
