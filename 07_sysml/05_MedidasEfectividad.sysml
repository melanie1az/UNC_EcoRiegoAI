package EcoRiego_MedidasEfectividad {
    doc /* C4 - Measures of Effectiveness (MoE). Cada MoE evalúa si EcoRiego AI
           logra el resultado que esperan sus stakeholders; no es una
           especificación de un componente interno. Se modela como un requirement
           def con su unidad, su meta y una restricción que expresa el criterio de
           aceptación. Definición operacional, método de medición y justificación
           de cada meta: 05_moe/C4_medidas_efectividad.md. */

    private import ScalarValues::*;
    private import EcoRiego_SistemaDeInteres::*;

    abstract requirement def MedidaEfectividad {
        doc /* valorMedido se obtiene en el piloto; meta es el criterio objetivo. */
        subject sistema : EcoRiegoAI;
        attribute unidad : String;
        attribute valorMedido : Real;
        attribute meta : Real;
    }

    requirement def <'MOE-01'> MOE01_AhorroAgua :> MedidaEfectividad {
        doc /* Reducción del volumen de agua aplicado por campaña frente a una
               parcela testigo regada por horario fijo. NE-01. */
        attribute :>> unidad = "%";
        attribute :>> meta = 20.0;
        require constraint { valorMedido >= meta }
    }
    requirement def <'MOE-02'> MOE02_HumedadEnRango :> MedidaEfectividad {
        doc /* Porcentaje del tiempo de la campaña en que la humedad del suelo se
               mantiene entre 40 % y 80 % (cultivo de referencia: papa). NE-01. */
        attribute :>> unidad = "%";
        attribute :>> meta = 90.0;
        require constraint { valorMedido >= meta }
    }
    requirement def <'MOE-03'> MOE03_TiempoDetencionRiesgo :> MedidaEfectividad {
        doc /* Tiempo entre la aparición de una condición de riesgo en la parcela
               (saturación o falta de caudal) y la detención de la bomba, medido
               desde fuera del SoI. NE-02. */
        attribute :>> unidad = "ms";
        attribute :>> meta = 500.0;
        require constraint { valorMedido <= meta }
    }
    requirement def <'MOE-04'> MOE04_HeladasAvisadas :> MedidaEfectividad {
        doc /* Porcentaje de eventos de helada (temperatura menor de 2 °C en la
               parcela) avisados al agricultor en 60 s o menos. NE-03. */
        attribute :>> unidad = "%";
        attribute :>> meta = 100.0;
        require constraint { valorMedido >= meta }
    }
    requirement def <'MOE-05'> MOE05_ComprensionInformacion :> MedidaEfectividad {
        doc /* Porcentaje de agricultores que interpretan bien el estado de su
               parcela y las alertas en una prueba de uso. NE-04. */
        attribute :>> unidad = "%";
        attribute :>> meta = 80.0;
        require constraint { valorMedido >= meta }
    }
    requirement def <'MOE-06'> MOE06_ContinuidadRegistros :> MedidaEfectividad {
        doc /* Porcentaje de registros generados durante una desconexión de hasta
               24 h que llegan al histórico sin pérdidas ni duplicados. NE-05. */
        attribute :>> unidad = "%";
        attribute :>> meta = 100.0;
        require constraint { valorMedido >= meta }
    }
    requirement def <'MOE-07'> MOE07_DisponibilidadOperacion :> MedidaEfectividad {
        doc /* Porcentaje del tiempo mensual en que el SoI decide y protege la
               parcela, haya o no conexión. NE-05. */
        attribute :>> unidad = "%";
        attribute :>> meta = 99.0;
        require constraint { valorMedido >= meta }
    }
    requirement def <'MOE-08'> MOE08_TiempoAvisoFalla :> MedidaEfectividad {
        doc /* Tiempo entre que una medición queda marcada como dudosa (o el SoI
               deja de reportar) y que el aviso está disponible para el técnico,
               con conexión disponible. NE-07. */
        attribute :>> unidad = "min";
        attribute :>> meta = 15.0;
        require constraint { valorMedido <= meta }
    }
    requirement def <'MOE-09'> MOE09_CambiosNoAutorizados :> MedidaEfectividad {
        doc /* Cambios de configuración aplicados sin autorización o sin registro,
               por mes. NE-08. */
        attribute :>> unidad = "cambios/mes";
        attribute :>> meta = 0.0;
        require constraint { valorMedido <= meta }
    }
    requirement def <'MOE-10'> MOE10_ExactitudConsumo :> MedidaEfectividad {
        doc /* Error del volumen reportado por parcela y periodo frente a una
               medición de referencia. NE-09, NE-10. */
        attribute :>> unidad = "%";
        attribute :>> meta = 10.0;
        require constraint { valorMedido <= meta }
    }
    requirement def <'MOE-11'> MOE11_CompletitudHistoricos :> MedidaEfectividad {
        doc /* Fase futura. Porcentaje de registros diarios esperados que están en
               el histórico, sin duplicados. NE-11. */
        attribute :>> unidad = "%";
        attribute :>> meta = 99.0;
        require constraint { valorMedido >= meta }
    }
    requirement def <'MOE-12'> MOE12_CostoPorParcela :> MedidaEfectividad {
        doc /* Costo inicial por parcela equipada, con pago mensual igual a cero.
               Meta preliminar por validar con cotización (AV-05). NE-06. */
        attribute :>> unidad = "S/";
        attribute :>> meta = 300.0;
        require constraint { valorMedido <= meta }
    }

    // =========================================================================
    // Vista C4
    // =========================================================================
    view <'VW-C4'> vistaMedidasEfectividad {
        doc /* C4: medidas de efectividad MOE-01 a MOE-12. */
        expose EcoRiego_MedidasEfectividad::*;
        render Views::asTreeDiagram;
    }
}
