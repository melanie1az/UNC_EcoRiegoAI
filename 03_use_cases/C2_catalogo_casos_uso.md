# C2 – Use Cases: catálogo de casos de uso

Responsable: Gavidia Vargas, Islany Aracely. Revisión: Llanos Cerquin, Melanie Brizeth.
Modelo SysML: `07_sysml/03_CasosDeUso.sysml` (vista `VW-C2`). Escenarios: `C2_especificaciones_casos_uso.md`.

## 1. Actores y sus objetivos

| Actor | Tipo | Objetivo frente al sistema |
|---|---|---|
| Agricultor familiar (ST-01) | Humano, principal | Tener la parcela bien regada y protegida, y saber qué pasa en ella. |
| Técnico de campo (ST-02) | Humano, principal | Mantener el sistema funcionando y sus mediciones confiables. |
| Administrador de la plataforma (ST-03) | Humano, principal | Configurar cada parcela de forma controlada. |
| Junta de usuarios de riego (ST-04) | Organización, principal | Planificar los turnos con el consumo real de cada parcela. |
| Autoridad Local del Agua (ST-05) | Organización, secundario | Recibir registros verificables del volumen usado. |
| Equipo de desarrollo (ST-06) | Humano, principal (fase futura) | Mejorar el criterio de decisión con datos de campo. |
| Fuente de agua y bomba (EX-03) | Sistema externo, secundario | Recibe las órdenes de marcha y parada; su caudal es observado. |
| Red de conectividad (EX-04) | Sistema externo, secundario | Transporta los registros del SoI cuando hay conexión. |
| Servicio meteorológico (EX-05) | Sistema externo, secundario (por validar) | Entrega avisos oficiales de helada. |

## 2. Catálogo

| ID | Caso de uso | Actor principal | Actores secundarios | Resultado esperado | Necesidad | Estado |
|---|---|---|---|---|---|---|
| UC-01 | Mantener la parcela regada según su necesidad | Agricultor familiar | Fuente de agua y bomba | La parcela recibe el agua que necesita, sin horario fijo. | NE-01 | Primera fase |
| UC-02 | Detener el riego ante una condición de riesgo | Agricultor familiar | Fuente de agua y bomba | La bomba se detiene a tiempo y el agricultor sabe por qué. | NE-02 | Primera fase |
| UC-03 | Recibir alerta de helada | Agricultor familiar | Servicio meteorológico | El agricultor es avisado a tiempo para proteger el cultivo. | NE-03 | Primera fase; entrada del servicio meteorológico por validar |
| UC-04 | Consultar el estado de la parcela | Agricultor familiar | — | El agricultor conoce el estado, la última decisión y las alertas. | NE-04 | Primera fase |
| UC-05 | Mantener la continuidad de los registros sin conexión | Técnico de campo | Red de conectividad | El técnico confirma que la parcela siguió protegida y que los registros quedaron completos. | NE-05 | Primera fase |
| UC-06 | Supervisar el funcionamiento y la calidad de las mediciones | Técnico de campo | — | Las fallas de medición se detectan y la corrección queda registrada. | NE-07 | Primera fase |
| UC-07 | Configurar los parámetros de operación | Administrador | — | La parcela opera con parámetros autorizados y cada cambio queda registrado. | NE-08 | Primera fase |
| UC-08 | Consultar el consumo de agua por parcela | Junta de usuarios de riego | Autoridad Local del Agua | La junta obtiene el consumo por parcela y periodo; la autoridad, registros verificables. | NE-09, NE-10 | Primera fase; acceso a datos por validar (AV-04) |
| UC-09 | Obtener históricos para mejorar el criterio de decisión | Equipo de desarrollo | — | El equipo obtiene históricos limpios y entrega un criterio actualizado. | NE-11 | Fase futura |

NE-06 (costo asequible) no tiene caso de uso porque no es un objetivo que un actor persiga al interactuar con el sistema, sino una condición sobre todo el sistema. Se evalúa con MOE-12 (ver `06_trazabilidad/`).

## 3. Correspondencia con el modelo SysML

Cada caso de uso es un `use case def` con su identificador corto (`<'UC-01'>` … `<'UC-09'>`), el SoI `EcoRiegoAI` como `subject`, sus actores (`actor`) tipados por los stakeholders de C1 o por los sistemas externos, y su `objective`. En el `doc` de cada caso se indican la necesidad, los flujos de contexto y las MoE relacionadas.
