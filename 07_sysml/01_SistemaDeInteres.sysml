package EcoRiego_SistemaDeInteres {
    doc /* Hito 1 - Definición del sistema (MagicGrid, perspectiva de Caja Negra).
           Define el sistema de interés (SoI) como una sola unidad y las entidades
           del entorno y sistemas externos con los que interactúa. No se modelan
           componentes internos: sensores, microcontrolador, firmware, protocolos,
           servidores ni bases de datos quedan para la siguiente etapa (Caja Blanca).
           Los stakeholders (actores humanos u organizacionales) se definen en
           EcoRiego_StakeholdersNecesidades. */

    // =========================================================================
    // Sistema de interés (SoI)
    // =========================================================================
    part def <'SOI'> EcoRiegoAI {
        doc /* EcoRiego AI: sistema de riego inteligente para parcelas de agricultura
               familiar altoandina de Cajamarca. Observa el suelo, el clima y el
               caudal de riego, decide cuándo y cuánto regar, detiene el riego ante
               condiciones de riesgo, avisa de heladas y conserva un histórico
               verificable aunque no haya conexión a internet. En esta etapa se
               trata como una caja negra: solo se describe lo que recibe y entrega. */
    }

    // =========================================================================
    // Entidades del entorno físico (fuera de la frontera del SoI)
    // =========================================================================
    part def <'EX-01'> ParcelaCultivo {
        doc /* Suelo y cultivo de la parcela donde se aplica el riego (cultivo de
               referencia: papa). El SoI observa su humedad; no la controla. */
    }
    part def <'EX-02'> AmbienteAtmosferico {
        doc /* Condiciones del aire sobre la parcela (temperatura, humedad relativa
               y radiación solar) y fuente de la energía solar disponible en el sitio. */
    }

    // =========================================================================
    // Sistemas externos (fuera de la frontera del SoI)
    // =========================================================================
    part def <'EX-03'> FuenteAguaBomba {
        doc /* Reservorio o canal, bomba y línea de riego del agricultor. El SoI
               ordena la marcha o la parada de la bomba y observa el caudal, pero
               la infraestructura hidráulica no forma parte del SoI. */
    }
    part def <'EX-04'> RedConectividad {
        doc /* Servicio de conectividad provisto por terceros (punto de acceso o
               red móvil). Es intermitente en zona rural; el SoI no depende de él
               para decidir ni para proteger la parcela. */
    }
    part def <'EX-05'> ServicioMeteorologico {
        doc /* Servicio meteorológico nacional (SENAMHI) que emite avisos de heladas.
               Su uso como entrada del SoI está por validar (AV-03). */
    }
}
